@isTest
private class StudentControllerTest {

    @TestSetup
    static void setup() {
        List<Student__c> students = new List<Student__c>{
            new Student__c(Name='Alice', Score__c=95),
            new Student__c(Name='Bob', Score__c=70),
            new Student__c(Name='Charlie', Score__c=60),
            new Student__c(Name='Kirill', Score__c=85)
        };
        insert students;
    }

    @IsTest
    static void testGetStudents(){
        Test.startTest();

        List<Student__c> students = StudentController.getStudents();

        Test.stopTest();

        System.assertEquals(4, students.size());

        System.assertEquals(95, students[0].Score__c);
        System.assertEquals(85, students[1].Score__c);
        System.assertEquals(70, students[2].Score__c);
        System.assertEquals(60, students[3].Score__c);

    }

    @IsTest
    static void testGetTopStudents(){
        Test.startTest();

        List<Student__c> students = StudentController.getTopStudents(2);

        Test.stopTest();

        System.assertEquals(2, students.size());

        System.assertEquals(95, students[0].Score__c);
        System.assertEquals(85, students[1].Score__c);


    }
}