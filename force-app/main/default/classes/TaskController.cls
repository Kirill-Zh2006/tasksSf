public with sharing class TaskController {
    @AuraEnabled(cacheable=true)
    public static List<Task__c> getTasks() {
        try {
            return [
            SELECT Id, Subject__c, Done__c, DueDate__c 
            FROM Task__c 
        ];
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    @AuraEnabled
    public static void markDone(Id taskId){
        try{
            Task__c task = [
            SELECT Id, Done__c 
            FROM Task__c 
            WHERE Id = :taskId 
            ];
            task.Done__c = true;
            update task;
        } catch (Exception e){
            throw new AuraHandledException(e.getMessage());
        }
    }
}