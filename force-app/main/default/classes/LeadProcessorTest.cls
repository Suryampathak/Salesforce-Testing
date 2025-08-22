@isTest
public class LeadProcessorTest {
    @testSetup
    static void setup(){
        List<Lead>leads = new List<Lead>();
        for(Integer i=0; i<200; i++){
            Lead l = new Lead();
            l.FirstName = 'Test ';
            l.LastName = 'Lead' + i;
            l.Company = 'Erpulse Advisory Services';
            
            leads.add(l);
        }
        
        insert leads;
    }
    
    @isTest
    static void test(){
        Test.startTest();
        LeadProcessor lp = new LeadProcessor();
        Id batchId = Database.executeBatch(lp, 200);
        Test.stopTest();
        
        System.assertEquals(200, [select count() from Lead where FirstName = 'Test']);
    }

}