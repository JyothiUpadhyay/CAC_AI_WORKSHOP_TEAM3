/*global QUnit*/
sap.ui.define([
    "com/workshop/team3/openorders/controller/Main.controller",
    "sap/ui/thirdparty/sinon",
    "sap/ui/thirdparty/sinon-qunit"
], function (MainController) {
    "use strict";

    QUnit.module("Main Controller – formatAgeDaysState", {
        beforeEach: function () {
            this.oController = new MainController();
        },
        afterEach: function () {
            this.oController.destroy();
        }
    });

    QUnit.test("returns 'Success' for orders aged 0–30 days", function (assert) {
        assert.strictEqual(this.oController.formatAgeDaysState(0),  "Success");
        assert.strictEqual(this.oController.formatAgeDaysState(15), "Success");
        assert.strictEqual(this.oController.formatAgeDaysState(30), "Success");
    });

    QUnit.test("returns 'None' for orders aged 31–60 days", function (assert) {
        assert.strictEqual(this.oController.formatAgeDaysState(31), "None");
        assert.strictEqual(this.oController.formatAgeDaysState(45), "None");
        assert.strictEqual(this.oController.formatAgeDaysState(60), "None");
    });

    QUnit.test("returns 'Warning' for orders aged 61–90 days", function (assert) {
        assert.strictEqual(this.oController.formatAgeDaysState(61), "Warning");
        assert.strictEqual(this.oController.formatAgeDaysState(75), "Warning");
        assert.strictEqual(this.oController.formatAgeDaysState(90), "Warning");
    });

    QUnit.test("returns 'Error' for orders older than 90 days", function (assert) {
        assert.strictEqual(this.oController.formatAgeDaysState(91),  "Error");
        assert.strictEqual(this.oController.formatAgeDaysState(120), "Error");
    });

    QUnit.module("Main Controller – onSearch", {
        beforeEach: function () {
            // Create a minimal stub environment
            this.oController = new MainController();
            this.oFilterStub = sinon.stub();

            var oBindingStub = { filter: this.oFilterStub };
            var oTableStub = { getBinding: sinon.stub().returns(oBindingStub) };

            this.oController.byId = sinon.stub().returns(oTableStub);
        },
        afterEach: function () {
            this.oController.destroy();
        }
    });

    QUnit.test("clears filter when query is empty", function (assert) {
        var oEvent = { getParameter: sinon.stub().returns("") };
        this.oController.onSearch(oEvent);
        assert.ok(this.oFilterStub.calledWith([]), "filter should be called with empty array");
    });

    QUnit.test("applies filter when query is provided", function (assert) {
        var oEvent = { getParameter: sinon.stub().returns("1000") };
        this.oController.onSearch(oEvent);
        assert.ok(this.oFilterStub.calledOnce, "filter should be called once");
        var oFilter = this.oFilterStub.getCall(0).args[0];
        assert.ok(oFilter, "a filter object should be passed");
    });
});
