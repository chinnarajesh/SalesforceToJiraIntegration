trigger ITSMUserTrigger on ITSM_User__c (after insert,after delete) {
 
    Set<id> userId =new Set<id>();
    String newUserAccountId ;
    id userIdset ;
    List<InterCummunicationRecord__c> Interlist = new List<InterCummunicationRecord__c>();

    if(!Trigger.isDelete){
    for(ITSM_User__c user:Trigger.new){
        userId.add(user.id);
        newUserAccountId=user.Jira_AccountId__c;
        userIdset=user.id;
     }
    System.debug('newUserAccountId'+newUserAccountId);
    List<Userwrapper> wrapperList = new List<Userwrapper>();

    for(ITSM_User__c newuser:[select id,name,User_Name__c,User_Email__c from ITSM_User__c where id IN:userId]){
        Userwrapper wrapper = new Userwrapper();
        wrapper.username=newuser.User_Name__c;
        wrapper.emailAddress=newuser.User_Email__c;
        wrapperList.add(wrapper);
    }
    System.debug('Wrapperlist'+wrapperlist);
     String jsonstr=JSON.serialize(wrapperlist); 
    Map<string,InterCummunicationRecord__c> interMap = new Map<string,InterCummunicationRecord__c>();
    for(InterCummunicationRecord__c inter:[select id,name,AccountId__c from InterCummunicationRecord__c ]){
        interMap.put(inter.AccountId__c,inter);
    }
    System.debug('interMap'+interMap);
     InterCummunicationRecord__c inter = new InterCummunicationRecord__c();
       if(newUserAccountId==null){
           inter.Type__c='Outbound';
           inter.InterRecordType__c='User';
           inter.Operation__c='Create';
           inter.Externalid__c=userIdset;
           inter.Body__c=jsonstr;
           Interlist.add(inter);
           System.debug('Interlist##'+Interlist);
         }
     }
        String userdeleteId ;
       if(Trigger.isDelete){
        Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];

        for(ITSM_User__c itsmUser :Trigger.old){
           List<ITSM_User__c> userList =[select id,name,Jira_AccountId__c from ITSM_User__c where isDeleted = true and id =: itsmUser.id ALL ROWS];
           for(ITSM_User__c deuser :userList){
            userdeleteId=deuser.Jira_AccountId__c;
             System.debug('userdeleteId##'+userdeleteId);
             String endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/user?accountId='+deuser.Jira_AccountId__c;

             if(userdeleteId != null){
                //JiraRestApiclass.deleteUser(userdeleteId);
                  JiraRestApiCalloutBase.postCallOutMethod('User','delete','DELETE', endpoint,'key','894578');
               }
           }
        }
       }
       if(Interlist.size()>0){
        insert interlist;
       }
       System.debug('interlist##'+interlist);
      
    public class Userwrapper{
        public string emailAddress {set;get;}
        public string username {set;get;}
    }
}