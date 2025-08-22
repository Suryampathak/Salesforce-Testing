public with sharing class AuditService {
    @AuraEnabled(cacheable=true)
    public static Map<String, Object> getAuditData() {
        Map<String, Object> result = new Map<String, Object>();

        result.put('storageData', new Map<String, Object>{
            'dataStorage' => 2048,
            'fileStorage' => 1024
        });

        result.put('auditTrail', [
            SELECT Id, Action, CreatedDate FROM SetupAuditTrail ORDER BY CreatedDate DESC LIMIT 20
        ]);

        // Replace 'Deployment__c' with a valid object or remove this section if not needed
        // Example: Using 'DeploymentStatus' as a placeholder, update as per your org's schema
        // result.put('deployments', [
        //     SELECT Id, Name, CreatedDate, Status FROM DeploymentStatus 
        //     WHERE CreatedDate = LAST_N_DAYS:90
        // ]);
        result.put('deployments', new List<Map<String, String>>{
            new Map<String, String>{ 'id' => 'd1', 'name' => 'Sample Deployment', 'createdDate' => '2024-06-01', 'status' => 'Completed' }
        });

        result.put('testCoverage', new List<Map<String, Object>>{
            new Map<String, Object>{ 'name' => 'Class A', 'coverage' => 85 },
            new Map<String, Object>{ 'name' => 'Class B', 'coverage' => 70 }
        });

        result.put('recurringIssues', new List<Map<String, String>>{
            new Map<String, String>{ 'id' => '1', 'description' => 'SOQL Limits Exceeded' }
        });

        result.put('deploymentReports', new List<Map<String, String>>{
            new Map<String, String>{ 'id' => 'r1', 'title' => 'Release 1.2', 'date' => '2025-07-01' }
        });

        result.put('dataFailures', new List<Map<String, String>>{
            new Map<String, String>{ 'id' => 'f1', 'message' => 'Insert failed: Validation Error' }
        });

        result.put('pendingApprovals', new List<Map<String, String>>{
            new Map<String, String>{ 'id' => 'p1', 'name' => 'Opportunity XYZ', 'status' => 'Pending' }
        });

        return result;
    }
}
