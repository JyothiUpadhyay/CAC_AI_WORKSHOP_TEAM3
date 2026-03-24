sap.ui.define([
    "sap/ui/core/mvc/Controller",
    "sap/ui/model/json/JSONModel",
    "sap/ui/model/Filter",
    "sap/ui/model/FilterOperator",
    "sap/m/MessageToast"
], function (Controller, JSONModel, Filter, FilterOperator, MessageToast) {
    "use strict";

    return Controller.extend("com.workshop.team3.openorders.controller.Main", {

        onInit: function () {
            // View model for UI state
            var oViewModel = new JSONModel({
                orderCount: 0,
                busy: false
            });
            this.getView().setModel(oViewModel, "view");
        },

        /**
         * Handles the search field input.
         * Filters the orders table by Order ID or Customer Name.
         *
         * @param {sap.ui.base.Event} oEvent - Search event
         */
        onSearch: function (oEvent) {
            var sQuery = oEvent.getParameter("query");
            var oTable = this.byId("ordersTable");
            var oBinding = oTable.getBinding("items");

            if (!sQuery) {
                oBinding.filter([]);
                return;
            }

            var aFilters = [
                new Filter("OrderId", FilterOperator.Contains, sQuery),
                new Filter("CustomerName", FilterOperator.Contains, sQuery)
            ];

            oBinding.filter(new Filter({
                filters: aFilters,
                and: false
            }));
        },

        /**
         * Handles age-bucket dropdown changes.
         *
         * @param {sap.ui.base.Event} oEvent - Selection change event
         */
        onFilterByAgeBucket: function (oEvent) {
            var sKey = oEvent.getParameter("selectedItem").getKey();
            var oTable = this.byId("ordersTable");
            var oBinding = oTable.getBinding("items");

            if (sKey === "ALL") {
                oBinding.filter([]);
            } else {
                oBinding.filter(new Filter("AgeBucket", FilterOperator.EQ, sKey));
            }
        },

        /**
         * Navigates to the order detail page.
         *
         * @param {sap.ui.base.Event} oEvent - Press / selectionChange event
         */
        onOrderSelect: function (oEvent) {
            var oItem = oEvent.getParameter("listItem") || oEvent.getSource();
            var sOrderId = oItem.getBindingContext().getProperty("OrderId");

            this.getOwnerComponent().getRouter().navTo("detail", {
                orderId: sOrderId
            });
        },

        /**
         * Refreshes the OData binding.
         */
        onRefresh: function () {
            this.byId("ordersTable").getBinding("items").refresh();
            MessageToast.show(this.getView().getModel("i18n")
                .getResourceBundle().getText("refreshMessage"));
        },

        /**
         * Formats the number of orders for the table title badge.
         *
         * @param {number} iCount - Order count
         * @returns {string} Formatted text
         */
        formatOrderCount: function (iCount) {
            var oBundle = this.getView().getModel("i18n").getResourceBundle();
            return oBundle.getText("orderCountText", [iCount || 0]);
        },

        /**
         * Returns a semantic state based on the age in days.
         *
         * @param {number} iAgeDays - Age in days
         * @returns {string} sap.ui.core.ValueState key
         */
        formatAgeDaysState: function (iAgeDays) {
            if (iAgeDays > 90) {
                return "Error";
            } else if (iAgeDays > 60) {
                return "Warning";
            } else if (iAgeDays > 30) {
                return "None";
            }
            return "Success";
        }
    });
});
