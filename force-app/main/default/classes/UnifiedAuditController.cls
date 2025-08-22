public with sharing class UnifiedAuditController {
    @AuraEnabled(cacheable=true)
    public static Map<String, Object> getStorageUsage() {
        Map<String, Object> result = new Map<String, Object>();

        // Get org limits
        Map<String, System.OrgLimit> limits = Limits.getLimits();

        Map<String, Object> dataStorage = new Map<String, Object>();
        dataStorage.put('used', Limits.getDataStorageUsed());
        dataStorage.put('max', Limits.getDataStorageLimit());
        
        Map<String, Object> fileStorage = new Map<String, Object>();
        fileStorage.put('used', Limits.getFileStorageUsed());
        fileStorage.put('max', Limits.getFileStorageLimit());

        result.put('dataStorage', dataStorage);
        result.put('fileStorage', fileStorage);

        return result;
    }
}
