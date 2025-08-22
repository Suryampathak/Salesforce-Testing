@isTest
private class DailyLeadProcessorTest {

    @isTest
    static void testDailyLeadProcessor() {
        // Step 1: Create and insert 200 test Leads with blank LeadSource
        List<Lead> testLeads = new List<Lead>();
        for (Integer i = 1; i <= 200; i++) {
            testLeads.add(new Lead(
                FirstName = 'TestFirst' + i,
                LastName = 'TestLast' + i,
                Company = 'TestCompany' + i,
                LeadSource = null // explicitly setting to null
            ));
        }
        insert testLeads;

        // Step 2: Schedule the DailyLeadProcessor class to run
        String cronExp = '0 0 1 ? * MON-FRI'; // runs at 1 AM on weekdays
        Test.startTest();
        String jobId = System.schedule('Test DailyLeadProcessor Job', cronExp, new DailyLeadProcessor());
        Test.stopTest(); // Ensures scheduled job runs during the test context

        // Step 3: Verify all 200 leads were updated with LeadSource = 'Dreamforce'
        List<Lead> updatedLeads = [
            SELECT Id, LeadSource 
            FROM Lead 
            WHERE Id IN :testLeads
        ];

        for (Lead l : updatedLeads) {
            System.assertEquals('Dreamforce', l.LeadSource, 'LeadSource should be updated to Dreamforce');
        }
    }
}