public class AccountRecords {
    @AuraEnabled(cacheable=true)
    public static List<Account>fetchAccounts(){
        List<Account>accList = [Select Id, Name from Account];
        
        return accList;
    }
    
    @AuraEnabled(cacheable=true)
    public static Account fetchAccountDetails(Id accountId){
        return [Select Id, Name, Industry, Phone from Account Where Id =: accountId limit 1];
    }

}