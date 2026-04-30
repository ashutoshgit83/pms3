const cds = require('@sap/cds');

class PartnerManagementService extends cds.ApplicationService {
  init() {
    this.on('getTotalSuppliers', this.handleGetTotalSuppliers);
    this.on('getPendingOrderCount', this.handleGetPendingOrderCount);
    this.on('getSuppliersWithPendingOrders', this.handleGetSuppliersWithPendingOrders);
    this.on('getSuppliersWithBP26Budget', this.handleGetSuppliersWithBP26Budget);
    this.on('getTotalBudget', this.handleGetTotalBudget);
    this.on('getCurrentBudget', this.handleGetCurrentBudget);
    return super.init();
  }

  async handleGetTotalSuppliers() {
    const { ExternalServiceProviders } = this.entities;
    const result = await SELECT.from(ExternalServiceProviders).columns('count(*) as count');
    return result[0]?.count || 0;
  }

  async handleGetPendingOrderCount() {
    const { PendingOrders } = this.entities;
    const result = await SELECT.from(PendingOrders)
      .where({ isExecuted: false })
      .columns('count(*) as count');
    return result[0]?.count || 0;
  }

  async handleGetSuppliersWithPendingOrders() {
    const { PendingOrders } = this.entities;
    const result = await SELECT.from(PendingOrders)
      .where({ isExecuted: false })
      .columns('count(distinct esp_ID) as count');
    return result[0]?.count || 0;
  }

  async handleGetSuppliersWithBP26Budget() {
    const { ExternalServiceProviders } = this.entities;
    const result = await SELECT.from(ExternalServiceProviders)
      .where('initialBudget > 0')
      .columns('count(*) as count');
    return result[0]?.count || 0;
  }

  async handleGetTotalBudget() {
    const { ExternalServiceProviders } = this.entities;
    const result = await SELECT.from(ExternalServiceProviders)
      .columns('sum(initialBudget) as total');
    return result[0]?.total || 0;
  }

  async handleGetCurrentBudget() {
    const { ExternalServiceProviders } = this.entities;
    const result = await SELECT.from(ExternalServiceProviders)
      .columns('sum(currentBudget) as total');
    return result[0]?.total || 0;
  }
}

module.exports = PartnerManagementService;
