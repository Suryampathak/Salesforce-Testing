public class DailyLeadProcessor implements Schedulable {

    // This method runs when the scheduled job is triggered
    public void execute(SchedulableContext sc) {
        // Query first 200 Leads where LeadSource is blank (null or empty)
        List<Lead> leadsToUpdate = [
            SELECT Id, LeadSource 
            FROM Lead 
            WHERE LeadSource = NULL 
            LIMIT 200
        ];

        // Update LeadSource to 'Dreamforce'
        for (Lead l : leadsToUpdate) {
            l.LeadSource = 'Dreamforce';
        }

        // Perform update if records found
        if (!leadsToUpdate.isEmpty()) {
            update leadsToUpdate;
        }
    }
}