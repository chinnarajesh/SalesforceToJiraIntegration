trigger InterCummnicationTrigger on InterCummunicationRecord__c (after insert,after update) {
    
     //InterCummunicationRecordTriggerHandler Interhandler = new InterCummunicationRecordTriggerHandler();
    new InterCummunicationRecordTriggerHandler().run();
   


}