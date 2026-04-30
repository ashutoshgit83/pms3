using AdminService as admin from './service';

// --- Admin Capabilities List ---
annotate admin.Capabilities with @(
  UI: {
    HeaderInfo: {
      TypeName: 'Capability',
      TypeNamePlural: 'Capabilities',
      Title: { Value: name }
    },
    SelectionFields: [ name ],
    LineItem: [
      { Value: name, Label: 'Capability Name' },
      { Value: createdBy, Label: 'Created By' },
      { Value: createdAt, Label: 'Created At' }
    ],
    Facets: [
      { $Type: 'UI.ReferenceFacet', Target: '@UI.FieldGroup#CapDetails', Label: 'Details' },
      { $Type: 'UI.ReferenceFacet', Target: 'esps/@UI.LineItem', Label: 'Assigned ESPs' }
    ],
    FieldGroup#CapDetails: {
      Data: [
        { Value: name, Label: 'Name' },
        { Value: createdBy, Label: 'Created By' },
        { Value: createdAt, Label: 'Created At' }
      ]
    }
  }
);

annotate admin.ESP_Capabilities with @(
  UI: {
    LineItem: [
      { Value: esp.name, Label: 'ESP Name' },
      { Value: esp.supplierNumber, Label: 'Supplier Number' }
    ]
  }
);

// --- Admin ESP annotations (enhanced for create) ---
annotate admin.ExternalServiceProviders with @(
  UI: {
    HeaderInfo: {
      TypeName: 'External Service Provider',
      TypeNamePlural: 'External Service Providers',
      Title: { Value: name },
      Description: { Value: supplierNumber }
    },
    SelectionFields: [ name, supplierNumber, chapterArea_ID ],
    LineItem: [
      { Value: name, Label: 'ESP Name' },
      { Value: supplierNumber, Label: 'Supplier Number' },
      { Value: chapterArea.name, Label: 'Chapter Area' },
      { Value: initialBudget, Label: 'Initial Budget' },
      { Value: currentBudget, Label: 'Current Budget' }
    ],
    Facets: [
      { $Type: 'UI.ReferenceFacet', Target: '@UI.FieldGroup#AdminGeneral', Label: 'General' },
      { $Type: 'UI.ReferenceFacet', Target: '@UI.FieldGroup#AdminFinancial', Label: 'Financial' },
      { $Type: 'UI.ReferenceFacet', Target: 'capabilities/@UI.LineItem', Label: 'Capabilities' }
    ],
    FieldGroup#AdminGeneral: {
      Data: [
        { Value: name, Label: 'Name' },
        { Value: supplierNumber, Label: 'Supplier Number' },
        { Value: chapterArea_ID, Label: 'Chapter Area' },
        { Value: country, Label: 'Country' },
        { Value: portfolioLevel, Label: 'Portfolio Level' },
        { Value: resourcePool, Label: 'Resource Pool' },
        { Value: classification, Label: 'Classification' },
        { Value: hcbLcb, Label: 'HCB / LCB' },
        { Value: criteria, Label: 'Criteria' },
        { Value: isOEM, Label: 'OEM' },
        { Value: isRateCard, Label: 'Rate Card' }
      ]
    },
    FieldGroup#AdminFinancial: {
      Data: [
        { Value: initialBudget, Label: 'Initial Budget' },
        { Value: currentBudget, Label: 'Current Budget' },
        { Value: pendingInvoices, Label: 'Pending Invoices' }
      ]
    }
  }
);
