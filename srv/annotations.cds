using PartnerManagementService as service from './service';

// --- ESP List Report Annotations ---
annotate service.ExternalServiceProviders with @(
  UI: {
    HeaderInfo: {
      TypeName: 'External Service Provider',
      TypeNamePlural: 'External Service Providers',
      Title: { Value: name },
      Description: { Value: supplierNumber }
    },
    SelectionFields: [ name, supplierNumber, chapterArea_ID, isOEM, isRateCard ],
    LineItem: [
      { Value: name, Label: 'ESP Name' },
      { Value: supplierNumber, Label: 'Supplier Number' },
      { Value: chapterArea.name, Label: 'Chapter Area' },
      { Value: initialBudget, Label: 'Initial Budget' },
      { Value: currentBudget, Label: 'Current Budget' },
      { Value: pendingInvoices, Label: 'Pending Invoices' },
      { Value: isOEM, Label: 'OEM' },
      { Value: isRateCard, Label: 'Rate Card' }
    ],
    Facets: [
      { $Type: 'UI.ReferenceFacet', Target: '@UI.FieldGroup#General', Label: 'General Information' },
      { $Type: 'UI.ReferenceFacet', Target: '@UI.FieldGroup#Financial', Label: 'Financial' },
      { $Type: 'UI.ReferenceFacet', Target: '@UI.FieldGroup#Classification', Label: 'Classification' },
      { $Type: 'UI.ReferenceFacet', Target: 'capabilities/@UI.LineItem', Label: 'Capabilities' }
    ],
    FieldGroup#General: {
      Data: [
        { Value: name, Label: 'Name' },
        { Value: supplierNumber, Label: 'Supplier Number' },
        { Value: chapterArea_ID, Label: 'Chapter Area' },
        { Value: country, Label: 'Country' },
        { Value: portfolioLevel, Label: 'Portfolio Level' },
        { Value: resourcePool, Label: 'Resource Pool' }
      ]
    },
    FieldGroup#Financial: {
      Data: [
        { Value: initialBudget, Label: 'Initial Budget' },
        { Value: currentBudget, Label: 'Current Budget' },
        { Value: pendingInvoices, Label: 'Pending Invoices' }
      ]
    },
    FieldGroup#Classification: {
      Data: [
        { Value: classification, Label: 'Classification' },
        { Value: hcbLcb, Label: 'HCB / LCB' },
        { Value: criteria, Label: 'Criteria' },
        { Value: isOEM, Label: 'OEM' },
        { Value: isRateCard, Label: 'Rate Card' }
      ]
    }
  }
);

annotate service.ESP_Capabilities with @(
  UI: {
    LineItem: [
      { Value: capability.name, Label: 'Capability' }
    ]
  }
);

// --- Pending Orders List Report Annotations ---
annotate service.PendingOrders with @(
  UI: {
    HeaderInfo: {
      TypeName: 'Pending Order',
      TypeNamePlural: 'Pending Orders',
      Title: { Value: invoiceNumber },
      Description: { Value: costCenter }
    },
    SelectionFields: [ invoiceNumber, costCenter, chapterArea_ID, isExecuted ],
    LineItem: [
      { Value: invoiceNumber, Label: 'Invoice Number' },
      { Value: invoiceValue, Label: 'Invoice Value' },
      { Value: costCenter, Label: 'Cost Center' },
      { Value: chapterArea.name, Label: 'Chapter Area' },
      { Value: esp.name, Label: 'ESP' },
      { Value: isExecuted, Label: 'Is Executed' },
      { Value: createdBy, Label: 'Created By' }
    ],
    Facets: [
      { $Type: 'UI.ReferenceFacet', Target: '@UI.FieldGroup#OrderDetails', Label: 'Order Details' }
    ],
    FieldGroup#OrderDetails: {
      Data: [
        { Value: invoiceNumber, Label: 'Invoice Number' },
        { Value: invoiceValue, Label: 'Invoice Value' },
        { Value: costCenter, Label: 'Cost Center' },
        { Value: chapterArea_ID, Label: 'Chapter Area' },
        { Value: esp_ID, Label: 'ESP' },
        { Value: isExecuted, Label: 'Is Executed' }
      ]
    }
  }
);

// --- Budget Planning Annotations ---
annotate service.BudgetPlanning with @(
  UI: {
    LineItem: [
      { Value: chapterArea.name, Label: 'Chapter Area' },
      { Value: businessPlan, Label: 'Business Plan' },
      { Value: currentForecast, Label: 'Current Forecast' },
      { Value: orderedAmount, Label: 'Ordered' },
      { Value: invoicedAmount, Label: 'Invoiced' }
    ]
  }
);
