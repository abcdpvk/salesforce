public with sharing class ContactAccountController {
    
    @AuraEnabled(cacheable=true)
    public static Contact getContactDetails(Id contactId){
        
        return [
            SELECT Id, Name, Email, Phone, Account.Name, Region__c
            FROM Contact
            WHERE Id = :contactId
            LIMIT 1
        ];
    }
    
    @AuraEnabled(cacheable=true)
    public static List<Account> searchAccounts(String searchKey, String region){
        
        String key = '%' + searchKey + '%';
        
        return [
            SELECT Id, Name, Region__c
            FROM Account
            WHERE Name LIKE :key
            AND Region__c = :region
            LIMIT 20
        ];
    }
    
}