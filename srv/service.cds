using { pms as db } from '../db/schema';
using from './annotations';
using from './admin-annotations';

service PartnerManagementService @(path: '/odata/v4/partner-mgmt') {

  // --- ESP Management ---
  @odata.draft.enabled
  entity ExternalServiceProviders as projection on db.ExternalServiceProviders;

  @readonly
  entity Capabilities as projection on db.Capabilities;

  entity ESP_Capabilities as projection on db.ESP_Capabilities;

  // --- Orders ---
  @odata.draft.enabled
  entity PendingOrders as projection on db.PendingOrders;

  // --- Reference Data ---
  @readonly
  entity ChapterAreas as projection on db.ChapterAreas;

  // --- Budget / Analytics ---
  @readonly
  entity BudgetPlanning as projection on db.BudgetPlanning;

  // --- KPI Functions ---
  function getTotalSuppliers()              returns Integer;
  function getPendingOrderCount()           returns Integer;
  function getSuppliersWithPendingOrders()  returns Integer;
  function getSuppliersWithBP26Budget()     returns Integer;
  function getTotalBudget()                 returns Decimal(15,2);
  function getCurrentBudget()               returns Decimal(15,2);
}

// Admin service with full CRUD on capabilities
service AdminService @(path: '/odata/v4/admin') {

  @odata.draft.enabled
  entity ExternalServiceProviders as projection on db.ExternalServiceProviders;

  @odata.draft.enabled
  entity Capabilities as projection on db.Capabilities;

  entity ESP_Capabilities as projection on db.ESP_Capabilities;

  @readonly
  entity ChapterAreas as projection on db.ChapterAreas;
}
