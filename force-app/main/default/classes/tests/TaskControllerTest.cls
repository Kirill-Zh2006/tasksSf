@isTest
private class TaskControllerTest {

    @TestSetup
    static void setup() {
        insert new List<Task__c>{
            new Task__c(Subject__c = 'Write report', Done__c = false, DueDate__c = Date.today().addDays(1)),
            new Task__c(Subject__c = 'Call client', Done__c = false, DueDate__c = Date.today().addDays(2))
        };
    }

    @isTest
    static void testGetTasksReturnsAll() {
        Test.startTest();
        List<Task__c> result = TaskController.getTasks();
        Test.stopTest();

        System.assertEquals(2, result.size(), 'Expected both seeded tasks to be returned.');
    }

    @isTest
    static void testMarkDoneSetsFlag() {
        Task__c t = [SELECT Id, Done__c FROM Task__c WHERE Subject__c = 'Write report' LIMIT 1];
        System.assertEquals(false, t.Done__c, 'Task should start as not done.');

        Test.startTest();
        TaskController.markDone(t.Id);
        Test.stopTest();

        Task__c updated = [SELECT Done__c FROM Task__c WHERE Id = :t.Id];
        System.assertEquals(true, updated.Done__c, 'Task should be marked done.');
    }

    @isTest
    static void testMarkDoneNullIdThrows() {
        Boolean threw = false;
        try {
            TaskController.markDone(null);
        } catch (AuraHandledException e) {
            threw = true;
        }
        System.assertEquals(true, threw, 'Expected an exception for a null taskId.');
    }

    @isTest
    static void testMarkDoneUnknownIdThrows() {
        // Valid-format but non-existent Id
        Id fakeId = TaskController.getTasks()[0].Id;
        delete [SELECT Id FROM Task__c WHERE Id = :fakeId];

        Boolean threw = false;
        try {
            TaskController.markDone(fakeId);
        } catch (AuraHandledException e) {
            threw = true;
        }
        System.assertEquals(true, threw, 'Expected an exception for a task that no longer exists.');
    }
}