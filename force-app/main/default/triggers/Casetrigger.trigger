trigger Casetrigger on Case (after insert,after update,after delete) {
    
   Id AccRecordTypeId = Schema.SObjectType.case.getRecordTypeInfosByName().get('Story').getRecordTypeId();
    Jira_Mapping__c maplist =[select id,SFDC_Type__c,Salesforce_Project__c,Jira_Project_Key__c from Jira_Mapping__c];
     set<id> caseId = new set<id>();
     Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];

      Map<string,string> recordTypeToNAme = new Map<string,string>();
      //for loop for all case record types
    for(RecordType record:[select Id,Name from RecordType where sObjectType='case']){
        recordTypeToNAme.put(record.Id,record.Name);
    }
    List<InterCummunicationRecord__c> Interlist = new List<InterCummunicationRecord__c>();
    List<casewrapper> wrapperlist = new List<casewrapper>();
    Set<string> caseIdset = new Set<string>();
    Set<string> issueKeySet = new Set<string>();
    //for(case obj:[select id,Externalid__c from case]){
    //    caseIdset.add(obj.id);
    //}
    if(CheckRecursive.firstRun ==true){
    if(!Trigger.IsDelete){
    for(case caseobj: Trigger.new){
        //if(recordTypeToNAme.containskey(caseobj.RecordtypeID) && recordTypeToNAme.get(caseobj.RecordtypeID)==maplist.SFDC_Type__c && maplist.Jira_Project_Key__c == caseobj.ProjectKey__c){
            caseId.add(caseobj.Id);
            issueKeySet.add(caseobj.Jira_Key__c);
        //}
    }
     Map<string,InterCummunicationRecord__c> intermap = new Map<String,InterCummunicationRecord__c>();
      for(InterCummunicationRecord__c interobj:[select id,IssueKey__c from InterCummunicationRecord__c where IssueKey__c IN: issueKeySet and IssueKey__c!=null and IssueKey__c!='']){
        intermap.put(interobj.IssueKey__c,interobj);
    }
        System.debug('intermap'+intermap);
        List<case> caserecordList =[SELECT id,Subject, Description,Project__r.name,Priority,Project__c,Project__r.Jira_Key__c,Jira_Key__c FROM Case where Id IN: caseId];
        for(case caserecord : caserecordList){
            casewrapper wrapper = new casewrapper();
            //wrapper.name=caserecord.Project__r.name;
            wrapper.Summery=caserecord.Subject;
            wrapper.Description=caserecord.Description;
            wrapper.key=caserecord.Project__r.Jira_Key__c;
            if(caserecord.Priority=='High'){
                wrapper.Priority='2';
            }
            else if(caserecord.Priority=='Medium'){
                wrapper.Priority='3';
            }
            else if(caserecord.Priority=='Low'){
                wrapper.Priority='4';
            }
            wrapperlist.add(wrapper);
        }
        System.debug('Wrapperlist'+wrapperlist);
         String jsonstr=JSON.serialize(wrapperlist); 

         for(case caseobj:caserecordList){
        InterCummunicationRecord__c inter =new InterCummunicationRecord__c();
        if(intermap.containsKey(caseobj.Jira_Key__c)){
            inter = new InterCummunicationRecord__c(
          id=intermap.get(caseobj.Jira_Key__c).id,
                Body__c=jsonstr,
                Name=caseobj.Jira_Key__c,
                Type__c='Outbound',
                InterRecordType__c='Case',
                Operation__c='Update');
                Interlist.add(inter);
            }
        else if(!intermap.containsKey(caseobj.Jira_Key__c)){
            
        inter = new InterCummunicationRecord__c(
        Name=caseobj.Jira_Key__c,
        Type__c='Outbound',
        InterRecordType__c='Case',
        Operation__c='Create',
        Externalid__c=caseobj.Id,
        Body__c=jsonstr);
        Interlist.add(inter);
        }   
    }
    	
}
    }
    if(Interlist.size()>0){
       upsert interlist;
    }
    System.debug('interdata'+interlist);
      string key;
            if(Trigger.IsDelete){
                
              for(case caseobj1:Trigger.old){
             List<case> caseList =[Select id,Jira_Key__c, isDeleted From case Where isDeleted = true and id =: caseobj1.id ALL ROWS];
                  for(case obj:caseList){
                      caseId.add(obj.id);
                      key=obj.Jira_Key__c;
                  }
             System.debug('caseId'+caseId);
                }
            
       String endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/issue/'+key;
    if(caseId.size()>0){
        //JiraRestApiclass.deleteIssue(caseId);
    JiraRestApiCalloutBase.postCallOutMethod('Case','caseDelete','DELETE', endpoint, 'Setbody','83474758');
    }
}
    public class casewrapper{
        //public string name{set;get;}
        public string Summery{set;get;}
        public string Description{set;get;}
        public string key{set;get;}
        public string Priority{set;get;}
    }
}