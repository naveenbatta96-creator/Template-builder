// using { sap.template.builder as my } from './schema';

// // ============================================
// // APPLICATIONS
// // ============================================

// annotate my.Applications with @(
//     UI: {

//         LineItem: [
//             {
//                 Value: name,
//                 Label: 'Application Name',
//                 Importance: #High
//             },
//             {
//                 Value: description,
//                 Label: 'Description'
//             }
//         ],

//         HeaderInfo: {
//             TypeName: 'Application',
//             TypeNamePlural: 'Applications',
//             Title: {
//                 Value: name
//             }
//         },

//         FieldGroup #Details: {
//             Data: [
//                 {
//                     Value: name,
//                     Label: 'Application Name'
//                 },
//                 {
//                     Value: description,
//                     Label: 'Description'
//                 }
//             ]
//         }
//     },

//     Common: {
//         Label: 'Application',
//         SemanticKey: [name]
//     }
// ) {
//     name @Common.Label: 'Application Name';

//     description @Common.Label: 'Description';
// };

// // ============================================
// // TEMPLATES
// // ============================================

// annotate sap.template.builder.Templates with @(
//     UI: {

//         LineItem: [

//             {
//                 Value: templateName,
//                 Label: 'Template Name',
//                 Importance: #High
//             },

//             {
//                 Value: application.name,
//                 Label: 'Application',
//                 Importance: #High
//             },

//             {
//                 Value: templateType,
//                 Label: 'Template Type'
//             },

//             {
//                 Value: isActive,
//                 Label: 'Active'
//             },

//             {
//                 Value: createdAt,
//                 Label: 'Created At'
//             },

//             {
//                 Value: createdBy,
//                 Label: 'Created By'
//             }
//         ],

//         SelectionFields: [
//             templateName,
//             templateType,
//             application_ID,
//             isActive
//         ],

//         HeaderInfo: {
//             TypeName: 'Template',
//             TypeNamePlural: 'Templates',

//             Title: {
//                 Value: templateName
//             },

//             Description: {
//                 Value: description
//             }
//         },

//         HeaderFacets: [
//             {
//                 $Type: 'UI.ReferenceFacet',
//                 Target: '@UI.FieldGroup#Details',
//                 Label: 'Overview'
//             }
//         ],

//         Facets: [

//             {
//                 $Type: 'UI.CollectionFacet',
//                 Label: 'Template Information',

//                 Facets: [
//                     {
//                         $Type: 'UI.ReferenceFacet',
//                         Target: '@UI.FieldGroup#Details',
//                         Label: 'Details'
//                     }
//                 ]
//             },

//             {
//                 $Type: 'UI.ReferenceFacet',
//                 Label: 'Field Mappings',
//                 Target: 'fieldMappings/@UI.LineItem'
//             },

//             {
//                 $Type: 'UI.ReferenceFacet',
//                 Label: 'Version History',
//                 Target: 'versions/@UI.LineItem'
//             }
//         ],

//         FieldGroup #Details: {
//             Data: [

//                 {
//                     Value: templateName,
//                     Label: 'Template Name'
//                 },

//                 {
//                     Value: application.name,
//                     Label: 'Application'
//                 },

//                 {
//                     Value: templateType,
//                     Label: 'Template Type'
//                 },

//                 {
//                     Value: isActive,
//                     Label: 'Active'
//                 },

//                 {
//                     Value: description,
//                     Label: 'Description'
//                 },

//                 {
//                     Value: createdAt,
//                     Label: 'Created At'
//                 },

//                 {
//                     Value: createdBy,
//                     Label: 'Created By'
//                 },

//                 {
//                     Value: modifiedAt,
//                     Label: 'Last Modified'
//                 }
//             ]
//         }
//     },

//     Common: {
//         Label: 'Template',
//         SemanticKey: [
//             templateName,
//             application_ID
//         ]
//     },

//     Capabilities: {
//         Insertable: true,
//         Updatable: true,
//         Deletable: true
//     },

//     SearchRestrictions: {
//         Searchable: true
//     }
// ) {

//     templateName @(
//         Common.Label: 'Template Name',
//         Common.Placeholder: 'Enter template name'
//     );

//     application @(
//         Common.Label: 'Application',
//         Common.Text: application.name
//     );

//     templateType @(
//         Common.Label: 'Template Type'
//     );

//     isActive @Common.Label: 'Active';

//     description @(
//         Common.Label: 'Description',
//         UI.MultiLineText: true
//     );

//     createdAt @UI.HiddenFilter: true;

//     createdBy @UI.HiddenFilter: true;

//     modifiedAt @UI.HiddenFilter: true;
// };

// // ============================================
// // FIELD MAPPINGS
// // ============================================

// annotate sap.template.builder.FieldMappings with @(
//     UI: {

//         LineItem: [

//             {
//                 Value: fieldLevel.levelName,
//                 Label: 'Level',
//                 Importance: #High
//             },

//             {
//                 Value: sourceFieldName,
//                 Label: 'Source Field',
//                 Importance: #High
//             },

//             {
//                 Value: sourceFieldType,
//                 Label: 'Source Type'
//             },

//             {
//                 Value: sapApiField.fieldName,
//                 Label: 'SAP API Field',
//                 Importance: #High
//             },

//             {
//                 Value: isRequired,
//                 Label: 'Required'
//             }
//         ],

//         HeaderInfo: {
//             TypeName: 'Field Mapping',
//             TypeNamePlural: 'Field Mappings',

//             Title: {
//                 Value: sourceFieldName
//             }
//         },

//         Facets: [

//             {
//                 $Type: 'UI.ReferenceFacet',
//                 Target: '@UI.FieldGroup#Details',
//                 Label: 'Mapping Details'
//             },

//             {
//                 $Type: 'UI.ReferenceFacet',
//                 Label: 'Value Mappings',
//                 Target: 'valueMappings/@UI.LineItem'
//             }
//         ],

//         FieldGroup #Details: {

//             Data: [

//                 {
//                     Value: template.templateName,
//                     Label: 'Template'
//                 },

//                 {
//                     Value: fieldLevel.levelName,
//                     Label: 'Level'
//                 },

//                 {
//                     Value: sourceFieldName,
//                     Label: 'Source Field'
//                 },

//                 {
//                     Value: sourceFieldType,
//                     Label: 'Source Field Type'
//                 },

//                 {
//                     Value: sourceFieldLength,
//                     Label: 'Source Length'
//                 },

//                 {
//                     Value: sapApiField.fieldName,
//                     Label: 'SAP API Field'
//                 },

//                 {
//                     Value: isRequired,
//                     Label: 'Required'
//                 },

//                 {
//                     Value: derivationLogic,
//                     Label: 'Derivation Logic'
//                 },

//                 {
//                     Value: notes,
//                     Label: 'Notes'
//                 }
//             ]
//         }
//     },

//     Common: {
//         Label: 'Field Mapping'
//     }
// ) {

//     fieldLevel @(
//         Common.Label: 'Field Level',

//         Common.ValueListWithFixedValues: true,

//         Common.ValueList: {

//             Label: 'Field Levels',

//             CollectionPath: 'FieldLevels',

//             Parameters: [
//                 {
//                     $Type: 'Common.ValueListParameterInOut',
//                     LocalDataProperty: fieldLevel_ID,
//                     ValueListProperty: 'ID'
//                 },

//                 {
//                     $Type: 'Common.ValueListParameterDisplayOnly',
//                     ValueListProperty: 'levelName'
//                 }
//             ]
//         }
//     );

//     sourceFieldName @(
//         Common.Label: 'Source Field Name',
//         Common.Placeholder: 'e.g. COMPANY_CODE'
//     );

//     sourceFieldType @(
//         Common.Label: 'Source Field Type'
//     );

//     sapApiField @(
//         Common.Label: 'SAP API Field',

//         Common.Text: sapApiField.fieldLabel,

//         Common.ValueListWithFixedValues: true,

//         Common.ValueList: {

//             Label: 'SAP API Fields',

//             CollectionPath: 'SAPAPIFields',

//             Parameters: [

//                 {
//                     $Type: 'Common.ValueListParameterInOut',
//                     LocalDataProperty: sapApiField_ID,
//                     ValueListProperty: 'ID'
//                 },

//                 {
//                     $Type: 'Common.ValueListParameterDisplayOnly',
//                     ValueListProperty: 'fieldName'
//                 },

//                 {
//                     $Type: 'Common.ValueListParameterDisplayOnly',
//                     ValueListProperty: 'fieldLabel'
//                 },

//                 {
//                     $Type: 'Common.ValueListParameterDisplayOnly',
//                     ValueListProperty: 'dataType'
//                 },

//                 {
//                     $Type: 'Common.ValueListParameterDisplayOnly',
//                     ValueListProperty: 'description'
//                 }
//             ]
//         }
//     );

//     derivationLogic @(
//         Common.Label: 'Derivation Logic',
//         UI.MultiLineText: true
//     );

//     notes @(
//         Common.Label: 'Notes',
//         UI.MultiLineText: true
//     );
// };

// // ============================================
// // VALUE MAPPINGS
// // ============================================

// annotate sap.template.builder.ValueMappings with @(
//     UI: {

//         LineItem: [

//             {
//                 Value: sourceValue,
//                 Label: 'Source Value',
//                 Importance: #High
//             },

//             {
//                 Value: targetValue,
//                 Label: 'Target Value',
//                 Importance: #High
//             },

//             {
//                 Value: description,
//                 Label: 'Description'
//             }
//         ],

//         FieldGroup #Details: {

//             Data: [

//                 {
//                     Value: sourceValue,
//                     Label: 'Source Value'
//                 },

//                 {
//                     Value: targetValue,
//                     Label: 'Target Value'
//                 },

//                 {
//                     Value: description,
//                     Label: 'Description'
//                 }
//             ]
//         }
//     },

//     Common: {
//         Label: 'Value Mapping'
//     }
// ) {

//     sourceValue @(
//         Common.Label: 'Source Value',
//         Common.Placeholder: 'e.g. 1000'
//     );

//     targetValue @(
//         Common.Label: 'Target Value',
//         Common.Placeholder: 'e.g. USC001'
//     );

//     description @(
//         Common.Label: 'Description'
//     );
// };

// // ============================================
// // SAP API FIELDS
// // ============================================

// annotate sap.template.builder.SAPAPIFields with @(
//     UI: {

//         LineItem: [

//             {
//                 Value: fieldName,
//                 Label: 'Field Name',
//                 Importance: #High
//             },

//             {
//                 Value: fieldLabel,
//                 Label: 'Field Label'
//             },

//             {
//                 Value: dataType,
//                 Label: 'Data Type'
//             },

//             {
//                 Value: isRequired,
//                 Label: 'Required'
//             }
//         ],

//         FieldGroup #Details: {

//             Data: [

//                 {
//                     Value: fieldName,
//                     Label: 'Field Name'
//                 },

//                 {
//                     Value: fieldLabel,
//                     Label: 'Field Label'
//                 },

//                 {
//                     Value: dataType,
//                     Label: 'Data Type'
//                 },

//                 {
//                     Value: maxLength,
//                     Label: 'Max Length'
//                 },

//                 {
//                     Value: isRequired,
//                     Label: 'Required'
//                 },

//                 {
//                     Value: description,
//                     Label: 'Description'
//                 }
//             ]
//         }
//     },

//     Common: {
//         Label: 'SAP API Field',
//         Text: fieldLabel
//     },

//     Capabilities: {
//         Insertable: false,
//         Updatable: false,
//         Deletable: false
//     }
// );

// // ============================================
// // TEMPLATE VERSIONS
// // ============================================

// annotate sap.template.builder.TemplateVersions with @(
//     UI: {

//         LineItem: [

//             {
//                 Value: versionNumber,
//                 Label: 'Version',
//                 Importance: #High
//             },

//             {
//                 Value: changeDescription,
//                 Label: 'Change Description'
//             },

//             {
//                 Value: changedBy,
//                 Label: 'Changed By'
//             },

//             {
//                 Value: createdAt,
//                 Label: 'Changed At'
//             }
//         ]
//     },

//     Common: {
//         Label: 'Template Version'
//     }
// );

// // ============================================
// // FIELD LEVELS
// // ============================================

// annotate sap.template.builder.FieldLevels with @(
//     UI: {

//         LineItem: [

//             {
//                 Value: levelName,
//                 Label: 'Level Name'
//             },

//             {
//                 Value: description,
//                 Label: 'Description'
//             }
//         ]
//     },

//     Common: {
//         Label: 'Field Level',
//         Text: levelName
//     },

//     Capabilities: {
//         Insertable: false,
//         Updatable: false,
//         Deletable: false
//     }
// );
// using from './templates-ui';
using { sap.template.builder as my } from './schema';

// ============================================
// 1. APPLICATIONS
// ============================================
annotate my.Applications with @(
    Common.Label: 'Application',
    Common.SemanticKey: [name],
    UI.HeaderInfo: { 
        TypeName: 'Application', TypeNamePlural: 'Applications', 
        Title.Value: name 
    },
    UI.LineItem: [
        { Value: name, Label: 'Application Name', Importance: #High },
        { Value: description }
    ],
    UI.FieldGroup #Details: {
        Data: [
            { Value: name, Label: 'Application Name' },
            { Value: description }
        ]
    }
);

// ============================================
// 2. TEMPLATES
// ============================================
annotate my.Templates with @(
    Common.Label: 'Template',
    Common.SemanticKey: [templateName, application_ID],
    SearchRestrictions.Searchable: true,
    Capabilities: { Insertable: true, Updatable: true, Deletable: true },
    
    UI.SelectionFields: [ templateName, templateType, application_ID, isActive ],
    UI.HeaderInfo: { 
        TypeName: 'Template', TypeNamePlural: 'Templates', 
        Title.Value: templateName, Description.Value: description 
    },
    UI.HeaderFacets: [
        { $Type: 'UI.ReferenceFacet', Target: '@UI.FieldGroup#Details', Label: 'Overview' }
    ],
    UI.Facets: [
        {
            $Type: 'UI.CollectionFacet', Label: 'Template Information',
            Facets: [ { $Type: 'UI.ReferenceFacet', Target: '@UI.FieldGroup#Details', Label: 'Details' } ]
        },
        { $Type: 'UI.ReferenceFacet', Target: 'fieldMappings/@UI.LineItem', Label: 'Field Mappings' },
        { $Type: 'UI.ReferenceFacet', Target: 'versions/@UI.LineItem', Label: 'Version History' }
    ],
    UI.LineItem: [
        { Value: templateName, Label: 'Template Name', Importance: #High },
        { Value: application.name, Label: 'Application', Importance: #High },
        { Value: templateType },
        { Value: isActive },
        { Value: createdAt },
        { Value: createdBy }
    ],
    UI.FieldGroup #Details: {
        Data: [
            { Value: templateName, Label: 'Template Name' },
            { Value: application.name, Label: 'Application' },
            { Value: templateType },
            { Value: isActive },
            { Value: description },
            { Value: createdAt },
            { Value: createdBy },
            { Value: modifiedAt }
        ]
    }
) {
    templateName @(Common.Label: 'Template Name', Common.Placeholder: 'Enter template name');
    application  @(Common.Label: 'Application', Common.Text: application.name);
    description  @UI.MultiLineText: true;
    createdAt    @UI.HiddenFilter: true;
    createdBy    @UI.HiddenFilter: true;
    modifiedAt   @UI.HiddenFilter: true;
};

// ============================================
// 3. FIELD MAPPINGS
// ============================================
annotate my.FieldMappings with @(
    Common.Label: 'Field Mapping',
    UI.HeaderInfo: { TypeName: 'Field Mapping', TypeNamePlural: 'Field Mappings', Title.Value: sourceFieldName },
    UI.Facets: [
        { $Type: 'UI.ReferenceFacet', Target: '@UI.FieldGroup#Details', Label: 'Mapping Details' },
        { $Type: 'UI.ReferenceFacet', Target: 'valueMappings/@UI.LineItem', Label: 'Value Mappings' }
    ],
    UI.LineItem: [
        { Value: fieldLevel.levelName, Label: 'Level', Importance: #High },
        { Value: sourceFieldName, Label: 'Source Field', Importance: #High },
        { Value: sourceFieldType },
        { Value: sapApiField.fieldName, Label: 'SAP API Field', Importance: #High },
        { Value: isRequired }
    ],
    UI.FieldGroup #Details: {
        Data: [
            { Value: template.templateName, Label: 'Template' },
            { Value: fieldLevel.levelName, Label: 'Level' },
            { Value: sourceFieldName },
            { Value: sourceFieldType },
            { Value: sourceFieldLength },
            { Value: sapApiField.fieldName, Label: 'SAP API Field' },
            { Value: isRequired },
            { Value: derivationLogic },
            { Value: notes }
        ]
    }
) {
    sourceFieldName @Common.Placeholder: 'e.g. COMPANY_CODE';
    derivationLogic @UI.MultiLineText: true;
    notes           @UI.MultiLineText: true;

    fieldLevel @(
        Common.Label: 'Field Level',
        Common.ValueListWithFixedValues: true,
        Common.ValueList: {
            Label: 'Field Levels', CollectionPath: 'FieldLevels',
            Parameters: [
                { $Type: 'Common.ValueListParameterInOut', LocalDataProperty: fieldLevel_ID, ValueListProperty: 'ID' },
                { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'levelName' }
            ]
        }
    );

    sapApiField @(
        Common.Label: 'SAP API Field', Common.Text: sapApiField.fieldLabel,
        Common.ValueListWithFixedValues: true,
        Common.ValueList: {
            Label: 'SAP API Fields', CollectionPath: 'SAPAPIFields',
            Parameters: [
                { $Type: 'Common.ValueListParameterInOut', LocalDataProperty: sapApiField_ID, ValueListProperty: 'ID' },
                { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'fieldName' },
                { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'fieldLabel' },
                { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'dataType' },
                { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'description' }
            ]
        }
    );
};

// ============================================
// 4. VALUE MAPPINGS
// ============================================
annotate my.ValueMappings with @(
    Common.Label: 'Value Mapping',
    UI.LineItem: [
        { Value: sourceValue, Label: 'Source Value', Importance: #High },
        { Value: targetValue, Label: 'Target Value', Importance: #High },
        { Value: description }
    ],
    UI.FieldGroup #Details: {
        Data: [
            { Value: sourceValue },
            { Value: targetValue },
            { Value: description }
        ]
    }
) {
    sourceValue @Common.Placeholder: 'e.g. 1000';
    targetValue @Common.Placeholder: 'e.g. USC001';
};

// ============================================
// 5. REFERENCE DATA & AUDITS (READ-ONLY TABLES)
// ============================================
annotate my.SAPAPIFields with @(
    Common.Label: 'SAP API Field', Common.Text: fieldLabel,
    Capabilities: { Insertable: false, Updatable: false, Deletable: false },
    UI.LineItem: [
        { Value: fieldName, Label: 'Field Name', Importance: #High },
        { Value: fieldLabel }, { Value: dataType }, { Value: isRequired }
    ],
    UI.FieldGroup #Details: {
        Data: [
            { Value: fieldName }, { Value: fieldLabel }, { Value: dataType },
            { Value: maxLength }, { Value: isRequired }, { Value: description }
        ]
    }
);

annotate my.FieldLevels with @(
    Common.Label: 'Field Level', Common.Text: levelName,
    Capabilities: { Insertable: false, Updatable: false, Deletable: false },
    UI.LineItem: [
        { Value: levelName }, { Value: description }
    ]
);

annotate my.TemplateVersions with @(
    Common.Label: 'Template Version',
    UI.LineItem: [
        { Value: versionNumber, Label: 'Version', Importance: #High },
        { Value: changeDescription }, { Value: changedBy }, { Value: createdAt }
    ]
);