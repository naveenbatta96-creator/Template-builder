using { sap.template.builder as my } from '../db/schema';

service TemplateService @(path: '/v1/template-builder') {

    // ============================================
    // PRIMARY ENTITIES
    // ============================================

    entity Applications as projection on my.Applications;

    @cds.redirection.target
    entity Templates as projection on my.Templates;

    entity FieldMappings as projection on my.FieldMappings;

    entity ValueMappings as projection on my.ValueMappings;

    // ============================================
    // READ ONLY REFERENCE DATA
    // ============================================

    @readonly
    entity FieldLevels as projection on my.FieldLevels;

    @readonly
    entity SAPAPIFields as projection on my.SAPAPIFields;

    // ============================================
    // SUMMARY VIEW
    // ============================================

    @readonly
    @cds.redirection.target: false
    entity TemplatesSummary as projection on my.TemplatesSummary;

    // ============================================
    // FUNCTIONS
    // ============================================

    function downloadTemplate(templateId : UUID) returns {
        success  : Boolean;
        data     : LargeString;
        filename : String;
    };

    function exportTemplateCSV(templateId : UUID) returns {
        success  : Boolean;
        data     : LargeString;
        filename : String;
    };
}