@RestResource(urlMapping='/AccountManager/*')
global with sharing class AccountManager {

    @HttpGet
    global static Account getAccount() {
        // Get the account ID from the URL
        RestRequest req = RestContext.request;
        String accountId = req.requestURI.substring(req.requestURI.lastIndexOf('/') + 1);

        // Query the account and related contacts
        Account acc = [
            SELECT Id, Name,
                (SELECT Id, Name FROM Contacts)
            FROM Account
            WHERE Id = :accountId
            LIMIT 1
        ];

        return acc;
    }
}