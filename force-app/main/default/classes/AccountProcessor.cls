public class AccountProcessor {
    @future
    public static void countContacts(List<Id>accIds){
        Map<Id, Integer>conMap = new Map<Id, Integer>();
        
        for(AggregateResult res : [Select AccountId, count(Id) contactCount from Contact Where accountId In :accIds
                                  Group By AccountId]){
            conMap.put((Id)res.get('AccountId'), (Integer)res.get('contactCount'));
        }
        
        List<Account>accountToUpdate = new List<Account>();
        
        for(Id accId : accIds){
            Integer count = conMap.containsKey(accId) ? conMap.get(accId) : 0;
            accountToUpdate.add(new Account(Id = accId, Number_Of_Contacts__c = count));
        }
        
        if(!accountToUpdate.isEmpty()){
            update accountToUpdate;
        }
    }

}