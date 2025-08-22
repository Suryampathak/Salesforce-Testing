@isTest
private class AccountManagerTest {

    @isTest
    static void testGetAccount() {
        // Create a test account
        Account testAcc = new Account(Name = 'Test Account');
        insert testAcc;

        // Create test contacts
        Contact con1 = new Contact(FirstName = 'John', LastName = 'Doe', AccountId = testAcc.Id);
        Contact con2 = new Contact(FirstName = 'Jane', LastName = 'Smith', AccountId = testAcc.Id);
        insert new List<Contact>{ con1, con2 };

        // Set up the REST request context
        RestRequest req = new RestRequest();
        req.requestUri = '/services/apexrest/AccountManager/' + testAcc.Id;
        req.httpMethod = 'GET';
        RestContext.request = req;

        // Set up the REST response (not used here but required for test context)
        RestResponse res = new RestResponse();
        RestContext.response = res;

        // Call the method
        Account result = AccountManager.getAccount();

        // Assertions
        System.assertEquals(testAcc.Id, result.Id);
        System.assertEquals(testAcc.Name, result.Name);
        System.assertEquals(2, result.Contacts.size());
        List<Id> contactIds = new List<Id>{ con1.Id, con2.Id };
        for (Contact c : result.Contacts) {
            System.assert(contactIds.contains(c.Id));
        }
    }
}