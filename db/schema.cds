// // ============================================
// // TEMPLATE BUILDER - DATA MODEL
// // db/schema.cds
// // FIXED: Proper CDS naming conventions
// // ============================================

// namespace sap.template.builder;

// using { cuid, managed } from '@sap/cds/common';

// // ============================================
// // 1. APPLICATIONS
// // ============================================
// entity Applications : cuid, managed {
//     name : String;
//     description : String;
//     templates : Composition of many Templates on templates.application;
// }

// // ============================================
// // 2. TEMPLATES
// // ============================================
// entity Templates : cuid, managed {
//     application : Association to Applications;
//     templateName : String;
//     templateType : String enum {
//         SingleSheet;
//         MultipleSheets;
//     };
//     description : String;
//     isActive : Boolean default true;
//     createdBy : String;
//     fieldMappings : Composition of many FieldMappings on fieldMappings.template;
    
// }

// // ============================================
// // 3. FIELD LEVELS (Reference Data)
// // ============================================
// entity FieldLevels : cuid, managed {
//     levelName : String;
//     description : String;
//     fieldMappings : Composition of many FieldMappings on fieldMappings.fieldLevel;
// }

// // ============================================
// // 4. SAP API FIELDS (Reference Data - Pre-defined)
// // ============================================
// entity SAPAPIFields : cuid, managed {
//     fieldName : String;
//     fieldLabel : String;
//     dataType : String enum {
//         string;
//         integer;
//         decimal;
//         boolean;
//         date;
//         timestamp;
//     };
//     maxLength : Integer;
//     isRequired : Boolean;
//     description : String;
//     fieldMappings : Composition of many FieldMappings on fieldMappings.sapApiField;
// }

// // ============================================
// // 5. FIELD MAPPINGS
// // ============================================
// entity FieldMappings : cuid, managed {
//     template : Association to Templates;
//     fieldLevel : Association to FieldLevels;
//     sourceFieldName : String;
//     sourceFieldType : String;
//     sourceFieldLength : Integer;
//     sapApiField : Association to SAPAPIFields;
//     isRequired : Boolean default false;
//     derivationLogic : String;
//     notes : String;
//     valueMappings : Composition of many ValueMappings on valueMappings.fieldMapping;
// }

// // ============================================
// // 6. VALUE MAPPINGS (Lookup Tables)
// // ============================================
// entity ValueMappings : cuid, managed {
//     fieldMapping : Association to FieldMappings;
//     sourceValue : String;
//     targetValue : String;
//     description : String;
// }

// // ============================================
// // VIEWS
// // ============================================

// // View: Templates with field count
// // View: Templates with field count
// view TemplatesSummary as
//     select from Templates {
//         ID,
//         templateName,
//         application.name as applicationName,
//         templateType,
//         count(fieldMappings.ID) as fieldCount : Integer, // Evaluates association natively
//         isActive,
//         createdAt,
//         modifiedAt
//     } group by Templates.ID; // Grouping by just the primary key is enough here

namespace sap.template.builder;

using { cuid, managed } from '@sap/cds/common';

// ============================================
// APPLICATIONS
// ============================================

entity Applications : cuid, managed {

    name : String(100);

    description : String(500);

    templates : Composition of many Templates
        on templates.application = $self;
}

// ============================================
// TEMPLATES
// ============================================
@odata.draft.enabled
entity Templates : cuid, managed {

    application : Association to Applications;

    templateName : String(100);

    templateType : String enum {
        SingleSheet;
        MultipleSheets;
    };

    description : String(1000);

    isActive : Boolean default true;

    fieldMappings : Composition of many FieldMappings
        on fieldMappings.template = $self;

    versions : Composition of many TemplateVersions
        on versions.template = $self;
}

// ============================================
// FIELD LEVELS
// ============================================

entity FieldLevels : cuid, managed {

    levelName : String(100);

    description : String(500);

    fieldMappings : Composition of many FieldMappings
        on fieldMappings.fieldLevel = $self;
}

// ============================================
// SAP API FIELDS
// ============================================

entity SAPAPIFields : cuid, managed {

    fieldName : String(100);

    fieldLabel : String(150);

    dataType : String enum {
        string;
        integer;
        decimal;
        boolean;
        date;
        timestamp;
    };

    maxLength : Integer;

    isRequired : Boolean default false;

    description : String(500);

    fieldMappings : Composition of many FieldMappings
        on fieldMappings.sapApiField = $self;
}

// ============================================
// FIELD MAPPINGS
// ============================================

entity FieldMappings : cuid, managed {

    template : Association to Templates;

    fieldLevel : Association to FieldLevels;

    sapApiField : Association to SAPAPIFields;

    sourceFieldName : String(100);

    sourceFieldType : String(50);

    sourceFieldLength : Integer;

    isRequired : Boolean default false;

    derivationLogic : String(2000);

    notes : String(1000);

    valueMappings : Composition of many ValueMappings
        on valueMappings.fieldMapping = $self;
}

// ============================================
// VALUE MAPPINGS
// ============================================

entity ValueMappings : cuid, managed {

    fieldMapping : Association to FieldMappings;

    sourceValue : String(200);

    targetValue : String(200);

    description : String(500);
}

// ============================================
// TEMPLATE VERSIONS
// ============================================

entity TemplateVersions : cuid, managed {

    template : Association to Templates;

    versionNumber : Integer;

    changedBy : String(100);

    changeDescription : String(1000);
}

// ============================================
// SUMMARY VIEW
// ============================================

@readonly
view TemplatesSummary as
    select from Templates {
        ID,
        templateName,
        application.name as applicationName,
        templateType,
        isActive,
        createdAt,
        modifiedAt
    };