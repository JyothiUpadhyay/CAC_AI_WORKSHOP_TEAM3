sap.ui.define([
    "sap/ui/test/opaQunit",
    "./pages/MainPage"
], function (opaTest) {
    "use strict";

    QUnit.module("Open Orders – Navigation and Filtering");

    opaTest("The main page shows a list of open orders", function (Given, When, Then) {
        Given.iStartMyApp();

        Then.onTheMainPage.iShouldSeeOrderCount(5);

        Then.iTeardownMyApp();
    });

    opaTest("Searching by Order ID filters the table", function (Given, When, Then) {
        Given.iStartMyApp();

        When.onTheMainPage.iSearchFor("0000012345");

        Then.onTheMainPage.iShouldSeeOrderCount(1);

        Then.iTeardownMyApp();
    });

    opaTest("Searching with no results shows no data", function (Given, When, Then) {
        Given.iStartMyApp();

        When.onTheMainPage.iSearchFor("XXXXXXXXXXX");

        Then.onTheMainPage.iShouldSeeNoOrders();

        Then.iTeardownMyApp();
    });

    opaTest("Pressing refresh reloads the list", function (Given, When, Then) {
        Given.iStartMyApp();

        When.onTheMainPage.iPressRefresh();

        Then.onTheMainPage.iShouldSeeOrderCount(5);

        Then.iTeardownMyApp();
    });
});
