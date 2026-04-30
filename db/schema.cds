namespace pms;

using { cuid, managed } from '@sap/cds/common';

// --- Code Lists / Value Helps ---

entity ChapterAreas : cuid {
  name        : String(100) @mandatory;
  description : String(500);
}

// --- Main Entities ---

entity ExternalServiceProviders : cuid, managed {
  name            : String(200) @mandatory;
  supplierNumber  : String(20);
  country         : String(100);
  portfolioLevel  : String(100);
  resourcePool    : String(100);
  classification  : String(100);
  hcbLcb          : String(10);  // HCB or LCB
  criteria        : String(500);
  isOEM           : Boolean default false;
  isRateCard      : Boolean default false;
  initialBudget   : Decimal(15,2);
  currentBudget   : Decimal(15,2);
  pendingInvoices : Integer default 0;
  chapterArea     : Association to ChapterAreas;
  capabilities    : Composition of many ESP_Capabilities on capabilities.esp = $self;
}

entity Capabilities : cuid, managed {
  name : String(200) @mandatory;
  esps : Association to many ESP_Capabilities on esps.capability = $self;
}

// M:N junction
entity ESP_Capabilities : cuid {
  esp        : Association to ExternalServiceProviders;
  capability : Association to Capabilities;
}

entity PendingOrders : cuid, managed {
  invoiceValue  : Decimal(15,2);
  costCenter    : String(20);
  invoiceNumber : String(50);
  isExecuted    : Boolean default false;
  esp           : Association to ExternalServiceProviders;
  chapterArea   : Association to ChapterAreas;
}

entity BudgetPlanning : cuid {
  chapterArea     : Association to ChapterAreas;
  businessPlan    : Decimal(15,2);
  currentForecast : Decimal(15,2);
  orderedAmount   : Decimal(15,2);
  invoicedAmount  : Decimal(15,2);
}
