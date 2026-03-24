sap.ui.define([
    "sap/ui/test/Opa5",
    "sap/ui/test/actions/Press",
    "sap/ui/test/actions/EnterText",
    "sap/ui/test/matchers/AggregationLengthEquals",
    "sap/ui/test/matchers/PropertyStrictEquals"
], function (Opa5, Press, EnterText, AggregationLengthEquals, PropertyStrictEquals) {
    "use strict";

    Opa5.createPageObjects({
        onTheMainPage: {
            viewName: "Main",

            actions: {
                /**
                 * Enters a search term in the Search Field.
                 * @param {string} sQuery - text to search for
                 */
                iSearchFor: function (sQuery) {
                    return this.waitFor({
                        id: "orderSearch",
                        actions: [
                            new EnterText({ text: sQuery }),
                            new Press()
                        ],
                        errorMessage: "Could not find the Search Field"
                    });
                },

                /**
                 * Selects an order row by Order ID.
                 * @param {string} sOrderId - Order ID to click
                 */
                iSelectOrder: function (sOrderId) {
                    return this.waitFor({
                        controlType: "sap.m.ColumnListItem",
                        matchers: new PropertyStrictEquals({
                            name: "cells/0/title",
                            value: sOrderId
                        }),
                        actions: new Press(),
                        errorMessage: "Could not find order " + sOrderId
                    });
                },

                /**
                 * Presses the Refresh button.
                 */
                iPressRefresh: function () {
                    return this.waitFor({
                        id: "refreshButton",
                        actions: new Press(),
                        errorMessage: "Could not find the Refresh button"
                    });
                }
            },

            assertions: {
                /**
                 * Checks that the table has the expected number of rows.
                 * @param {number} iCount - expected row count
                 */
                iShouldSeeOrderCount: function (iCount) {
                    return this.waitFor({
                        id: "ordersTable",
                        matchers: new AggregationLengthEquals({
                            name: "items",
                            length: iCount
                        }),
                        success: function () {
                            Opa5.assert.ok(true, "Table has " + iCount + " rows");
                        },
                        errorMessage: "Table does not have " + iCount + " rows"
                    });
                },

                /**
                 * Checks that the table is empty (no data text visible).
                 */
                iShouldSeeNoOrders: function () {
                    return this.waitFor({
                        id: "ordersTable",
                        matchers: new AggregationLengthEquals({ name: "items", length: 0 }),
                        success: function () {
                            Opa5.assert.ok(true, "Table shows no data");
                        },
                        errorMessage: "Table is not empty"
                    });
                }
            }
        }
    });
});
