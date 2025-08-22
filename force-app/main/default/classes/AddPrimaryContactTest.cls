@isTest
private class AddPrimaryContactTest {

    @isTest
    static void testAddPrimaryContactForCA() {
        // Step 1: Insert 50 Accounts with BillingState = 'California'
        List<Account> caAccounts = new List<Account>();
        for (Integer i = 1; i <= 50; i++) {
            Account acc = new Account();
            acc.Name = 'NY Account ' + i;
            acc.BillingCountry = 'United States';
            acc.BillingState = 'California'; // Must match picklist value (not 'NY')
            caAccounts.add(acc);

        }

        // Step 2: Insert 50 Accounts with BillingState = 'New York'
        List<Account> nyAccounts = new List<Account>();
        for (Integer i = 1; i <= 50; i++) {
            Account acc = new Account();
            acc.Name = 'NY Account ' + i;
            acc.BillingCountry = 'United States';
            acc.BillingState = 'New York'; // Must match picklist value (not 'NY')
            nyAccounts.add(acc);
        }

        // Insert all 100 Accounts
        insert caAccounts;
        insert nyAccounts;

        // Step 3: Create a Contact template
        Contact template = new Contact(FirstName = 'Test', LastName = 'User', Email = 'test@example.com');

        // Step 4: Create and enqueue the job
        Test.startTest();
        AddPrimaryContact job = new AddPrimaryContact(template, 'California');
        System.enqueueJob(job);
        Test.stopTest(); // Executes the Queueable job

        // Step 5: Verify that 50 Contacts were inserted, each linked to a CA Account
        List<Contact> insertedContacts = [SELECT Id, AccountId FROM Contact WHERE FirstName = 'Test' AND LastName = 'User'];
        System.assertEquals(50, insertedContacts.size(), 'Exactly 50 contacts should be inserted');

        // Step 6: Validate each Contact is associated with a California Account
        Set<Id> caAccountIds = new Set<Id>();
        for (Account acc : caAccounts) {
            caAccountIds.add(acc.Id);
        }

        for (Contact con : insertedContacts) {
            System.assert(caAccountIds.contains(con.AccountId), 'Contact should be linked to a California Account');
        }
    }
}