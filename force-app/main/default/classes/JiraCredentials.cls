public with sharing class JiraCredentials {
    @AuraEnabled
    public static Jira_Object__c submitScoreAction(String UserName,String JiraUrl,String JiraApiToken){
     
       Jira_Object__c customObject =Jira_Object__c.getOrgDefaults();
        if(customObject.Jira_UserName__c!=null){
        customObject.Jira_UserName__c=UserName;
        customObject.Jira_URL__c=JiraUrl;
        customObject.Jira_API_Token__c=JiraApiToken;
        update customObject;
        system.debug('update'+customObject);
        }
        else {
         customObject =new Jira_Object__c();
            customObject.Jira_UserName__c=UserName;
            customObject.Jira_URL__c=JiraUrl;
            customObject.Jira_API_Token__c=JiraApiToken;
            insert customObject;
            system.debug('insert'+customObject);
        }
        return customObject;
    }
       
    @AuraEnabled
   Public static Jira_Mapping__c submitmapping(String jiratype,String SfdcType,String JiraProjectkey,String SalesforceProject){
    Jira_Mapping__c jira =Jira_Mapping__c.getOrgDefaults();
    if(jira.Jira_Type__c!=null){
    jira.Jira_Type__c=jiratype;
    jira.SFDC_Type__c=SfdcType;
    jira.Jira_Project_Key__c=JiraProjectkey;
    jira.Salesforce_Project__c=SalesforceProject;
    update jira;
    }
    else{
        jira = new Jira_Mapping__c();
        jira.Jira_Type__c=jiratype;
        jira.SFDC_Type__c=SfdcType;
        jira.Jira_Project_Key__c=JiraProjectkey;
        jira.Salesforce_Project__c=SalesforceProject;
        insert jira;
    }
    return jira;
   }
   @AuraEnabled(cacheable=true)
   public static List<Jira_Mapping__c> getjiramapping(){

       List<Jira_Mapping__c> mappinglist =[select id,Jira_Project_Key__c,Jira_Type__c,Salesforce_Project__c,SFDC_Type__c from Jira_Mapping__c];
       return mappinglist;
   }
   @AuraEnabled(cacheable=true) 
   public static Jira_Object__c getCustomSettings(){
       return Jira_Object__c.getOrgDefaults();
   }
   @AuraEnabled(cacheable=true) 
  public static Jira_Mapping__c getcustommapping(){
      return Jira_Mapping__c.getOrgDefaults();
  }
  @AuraEnabled(cacheable=true) 
  public static List<ITSM_Project__c> getProjects(){

    List<ITSM_Project__c> projectlist =[select id,Name from ITSM_Project__c];

     return projectlist;
  }
}