sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/template/builder/nats/templateui/test/integration/pages/ApplicationsList",
	"com/template/builder/nats/templateui/test/integration/pages/ApplicationsObjectPage",
	"com/template/builder/nats/templateui/test/integration/pages/TemplatesObjectPage"
], function (JourneyRunner, ApplicationsList, ApplicationsObjectPage, TemplatesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/template/builder/nats/templateui') + '/test/flp.html#app-preview',
        pages: {
			onTheApplicationsList: ApplicationsList,
			onTheApplicationsObjectPage: ApplicationsObjectPage,
			onTheTemplatesObjectPage: TemplatesObjectPage
        },
        async: true
    });

    return runner;
});

