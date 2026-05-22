const cds = require('@sap/cds');

module.exports = cds.service.impl(async function() {
    // Destructure entities straight from the service definition (no more hardcoded strings)
    const { 
        Applications, Templates, FieldMappings, ValueMappings, 
        SAPAPIFields, FieldLevels, TemplatesSummary 
    } = this.entities;

    // ============================================
    // 1. APPLICATION MANAGEMENT
    // ============================================
    this.before('CREATE', Applications, async (req) => {
        const { name } = req.data;
        if (!name?.trim()) return req.error(400, 'Application name is required');

        const existing = await SELECT.one.from(Applications).where({ name });
        if (existing) return req.error(409, `Application "${name}" already exists`);
    });

    // ============================================
    // 2. TEMPLATE MANAGEMENT
    // ============================================
    this.before('CREATE', Templates, async (req) => {
        const { application_ID, templateName, templateType } = req.data;

        if (!templateName || !application_ID || !templateType) {
            return req.error(400, 'Template name, application, and type are required');
        }
        if (!['SingleSheet', 'MultipleSheets'].includes(templateType)) {
            return req.error(400, 'Invalid template type');
        }

        const app = await SELECT.one.from(Applications).where({ ID: application_ID });
        if (!app) return req.error(404, 'Application not found');

        const existing = await SELECT.one.from(Templates).where({ application_ID, templateName });
        if (existing) return req.error(409, 'Template name already exists for this application');
        
        // Populate tracking field (cuid auto-generates ID; managed handles timelines)
        req.data.createdBy = req.user.id;
    });

    // Automatically trigger version tracking logic alongside primary handlers
    this.after('CREATE', Templates, async (template, req) => {
        await INSERT.into('sap.template.builder.TemplateVersions').entries({
            template_ID: template.ID,
            versionNumber: 1,
            changedBy: req.user.id,
            changeDescription: 'Template created'
        });
    });

    this.before('UPDATE', Templates, async (req) => {
        const { ID } = req.data;
        const current = await SELECT.one.from(Templates).where({ ID });
        if (!current) return req.error(404, 'Template not found');

        const latestVersion = await SELECT.one.from('sap.template.builder.TemplateVersions')
            .where({ template_ID: ID }).orderBy('versionNumber desc');

        await INSERT.into('sap.template.builder.TemplateVersions').entries({
            template_ID: ID,
            versionNumber: (latestVersion?.versionNumber || 0) + 1,
            changedBy: req.user.id,
            changeDescription: 'Template updated'
        });
    });

    // Use the optimized Summary View cleanly whenever a user queries Templates
    this.on('READ', Templates, async (req, next) => {
        if (!req.target.name.endsWith('Summary') && !req.query.SELECT.from.ref?.[0]?.id?.includes('ID')) {
            return SELECT.from(TemplatesSummary);
        }
        return next(); 
    });

    // ============================================
    // 3. FIELD & VALUE MAPPINGS
    // ============================================
    this.before('CREATE', FieldMappings, async (req) => {
        const { template_ID, fieldLevel_ID, sourceFieldName, sapApiField_ID } = req.data;
        if (!template_ID || !fieldLevel_ID || !sourceFieldName || !sapApiField_ID) {
            return req.error(400, 'Missing required fields');
        }

        const existing = await SELECT.one.from(FieldMappings).where({ template_ID, sourceFieldName });
        if (existing) return req.error(409, 'This source field is already mapped in this template');
    });

    this.before('CREATE', ValueMappings, async (req) => {
        const { fieldMapping_ID, sourceValue, targetValue } = req.data;
        if (!fieldMapping_ID || !sourceValue || !targetValue) {
            return req.error(400, 'Field mapping ID, source value, and target value are required');
        }

        const existing = await SELECT.one.from(ValueMappings).where({ fieldMapping_ID, sourceValue });
        if (existing) return req.error(409, 'This source value is already mapped');
    });

    // ============================================
    // 4. CUSTOM ACTIONS & OPERATIONS
    // ============================================
    this.on('downloadTemplate', async (req) => {
        const { templateId } = req.data;

        // Leverages CAP CDL path routing to query deep objects cleanly in one call
        const config = await SELECT.one.from(Templates).where({ ID: templateId }).columns(t => {
            t.ID.as('id'), t.templateName.as('name'), t.templateType.as('type'), t.application_ID, t.createdAt.as('created_at'), t.createdBy.as('created_by'),
            t.fieldMappings(m => {
                m.ID.as('id'), m.sourceFieldName.as('source_field'), m.sourceFieldType.as('source_type'), m.isRequired.as('is_required'), m.derivationLogic.as('derivation_logic'),
                m.fieldLevel(fl => fl.levelName.as('level')),
                m.sapApiField(s => s.fieldName.as('sap_api_field')),
                m.valueMappings(v => {
                    v.sourceValue.as('source'), v.targetValue.as('target'), v.description;
                });
            });
        });

        if (!config) return req.error(404, 'Template not found');

        return { 
            success: true, 
            data: config, 
            filename: `${config.name}-${new Date().toISOString().split('T')[0]}.json` 
        };
    });

    this.on('exportTemplateCSV', async (req) => {
        const { templateId } = req.data;
        const template = await SELECT.one.from(Templates).where({ ID: templateId }).columns(t => {
            t.templateName, t.fieldMappings(m => {
                m.isRequired, m.sourceFieldName, m.sourceFieldType,
                m.fieldLevel(l => l.levelName), m.sapApiField(s => s.fieldName),
                m.valueMappings(v => { v.sourceValue, v.targetValue })
            })
        });

        if (!template) return req.error(404, 'Template not found');

        let csv = 'Level,Source Field,Source Type,SAP API Field,Required,Value Mapping\n';
        for (const m of template.fieldMappings || []) {
            const rowBase = `"${m.fieldLevel?.levelName || ''}","${m.sourceFieldName || ''}","${m.sourceFieldType || ''}","${m.sapApiField?.fieldName || ''}",${m.isRequired ? 'Yes' : 'No'}`;
            if (m.valueMappings?.length > 0) {
                m.valueMappings.forEach(v => csv += `${rowBase},"${v.sourceValue}→${v.targetValue}"\n`);
            } else {
                csv += `${rowBase},""\n`;
            }
        }

        return { success: true, data: csv, filename: `${template.templateName}-${new Date().toISOString().split('T')[0]}.csv` };
    });

    // Replaced manual getTemplateDetails function completely! 
    // Handled using OData parameters: /Templates(ID)?$expand=fieldMappings($expand=sapApiField,fieldLevel,valueMappings),versions
    
    // Replaced manual reference data READ implementations! CAP handles sorting cleanly natively via index configurations or OData ordering parameters.
});