public class AddPrimaryContact implements Queueable {
    private Contact con;
    private String state;
    
    public AddPrimaryContact(Contact con, String state){
        this.con = con;
        this.state = state;
    }
    
    public void execute(QueueableContext context){
        List<Account>accList = [Select Id, Name From Account
                               Where BillingState =: state Limit 200];
        
        List<Contact>contactsToInsert = new List<Contact>();
        
        for(Account acc : accList){
            Contact cloneContact = con.clone(false, true, false, false);
            cloneContact.AccountId = acc.Id;
            contactsToInsert.add(cloneContact);
        }
        
        if(!contactsToInsert.isEmpty()){
            insert contactsToInsert;
        }
    }

}