sap.ui.define([
    "sap/ui/core/mvc/Controller",
    "sap/ui/model/json/JSONModel"
], function(Controller, JSONModel) {
    "use strict";

    return Controller.extend("pms.dashboard.controller.Dashboard", {

        onInit: function() {
            var oDashboardModel = new JSONModel({
                totalSuppliers: 0,
                pendingOrderCount: 0,
                suppliersWithPendingOrders: 0,
                suppliersWithBP26Budget: 0,
                totalBudget: 0,
                currentBudget: 0,
                budgetData: []
            });
            this.getView().setModel(oDashboardModel, "dashboard");
            this._loadDashboardData();
        },

        _getServiceBaseUrl: function() {
            // Build OData URL relative to current page location
            var sPath = window.location.pathname;
            var sBase = sPath.substring(0, sPath.indexOf("/dashboard/"));
            return sBase + "/odata/v4/partner-mgmt/";
        },

        _loadDashboardData: function() {
            var that = this;
            var sServiceUrl = this._getServiceBaseUrl();

            // Load KPIs via function imports
            this._callFunction(sServiceUrl, "getTotalSuppliers", function(value) {
                that.getView().getModel("dashboard").setProperty("/totalSuppliers", value);
            });
            this._callFunction(sServiceUrl, "getPendingOrderCount", function(value) {
                that.getView().getModel("dashboard").setProperty("/pendingOrderCount", value);
            });
            this._callFunction(sServiceUrl, "getSuppliersWithPendingOrders", function(value) {
                that.getView().getModel("dashboard").setProperty("/suppliersWithPendingOrders", value);
            });
            this._callFunction(sServiceUrl, "getSuppliersWithBP26Budget", function(value) {
                that.getView().getModel("dashboard").setProperty("/suppliersWithBP26Budget", value);
            });
            this._callFunction(sServiceUrl, "getTotalBudget", function(value) {
                that.getView().getModel("dashboard").setProperty("/totalBudget", that._formatCurrency(value));
            });
            this._callFunction(sServiceUrl, "getCurrentBudget", function(value) {
                that.getView().getModel("dashboard").setProperty("/currentBudget", that._formatCurrency(value));
            });

            // Load budget planning data for charts
            this._loadBudgetData(sServiceUrl);
        },

        _callFunction: function(sBaseUrl, sFunctionName, fnCallback) {
            var sUrl = sBaseUrl + sFunctionName + "()";
            fetch(sUrl, { headers: { "Accept": "application/json" } })
                .then(function(response) { return response.json(); })
                .then(function(data) {
                    fnCallback(data.value);
                })
                .catch(function(err) {
                    console.error("Error calling " + sFunctionName + ":", err);
                });
        },

        _loadBudgetData: function(sBaseUrl) {
            var that = this;
            var sUrl = sBaseUrl + "BudgetPlanning?$expand=chapterArea";
            fetch(sUrl, { headers: { "Accept": "application/json" } })
                .then(function(response) { return response.json(); })
                .then(function(data) {
                    var aBudgetData = data.value.map(function(item) {
                        return {
                            chapterArea: item.chapterArea ? item.chapterArea.name : "Unknown",
                            businessPlan: item.businessPlan,
                            currentForecast: item.currentForecast,
                            orderedAmount: item.orderedAmount,
                            invoicedAmount: item.invoicedAmount
                        };
                    });
                    that.getView().getModel("dashboard").setProperty("/budgetData", aBudgetData);
                })
                .catch(function(err) {
                    console.error("Error loading budget data:", err);
                });
        },

        _formatCurrency: function(value) {
            if (!value) return "0";
            return Number(value).toLocaleString("de-DE", { maximumFractionDigits: 0 });
        }
    });
});
