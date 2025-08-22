public class LeadProcessor implements Database.Batchable<sObject> {
    
    public Database.QueryLocator start(Database.BatchableContext bc){
        return Database.getQueryLocator('Select Id, LeadSource from Lead');
    }
    
    public void execute(Database.BatchableContext bc, List<Lead>leads){
        List<Lead>leadsUpdate = new List<Lead>();
        
        for(Lead led : leads){
            led.LeadSource = 'Dreamforce';
            leadsUpdate.add(led);
        }
        
        update leadsUpdate;
    }
    
    public void finish(Database.BatchableContext bc){
        System.debug('Lead update batch process completed.');
    }

}