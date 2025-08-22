@isTest
private class AccountProcessorTest {

    @isTest
    static void testCountContacts() {
        // Step 1: Create test Accounts
        Account acc1 = new Account(Name = 'Test Account 1');
        Account acc2 = new Account(Name = 'Test Account 2');
        insert new List<Account>{ acc1, acc2 };

        // Step 2: Create Contacts for acc1 (2 contacts), none for acc2
        Contact con1 = new Contact(FirstName = 'John', LastName = 'Doe', AccountId = acc1.Id);
        Contact con2 = new Contact(FirstName = 'Jane', LastName = 'Smith', AccountId = acc1.Id);
        insert new List<Contact>{ con1, con2 };

        // Step 3: Call the future method
        Test.startTest();
        AccountProcessor.countContacts(new List<Id>{ acc1.Id, acc2.Id });
        Test.stopTest(); // Ensures future method is executed

        // Step 4: Re-query Accounts and verify custom field values
        Account updatedAcc1 = [SELECT Id, Number_Of_Contacts__c FROM Account WHERE Id = :acc1.Id];
        Account updatedAcc2 = [SELECT Id, Number_Of_Contacts__c FROM Account WHERE Id = :acc2.Id];

        System.assertEquals(2, updatedAcc1.Number_Of_Contacts__c, 'Account 1 should have 2 contacts');
        System.assertEquals(0, updatedAcc2.Number_Of_Contacts__c, 'Account 2 should have 0 contacts');
    }
}