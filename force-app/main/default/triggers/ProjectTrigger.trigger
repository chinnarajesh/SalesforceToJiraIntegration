trigger ProjectTrigger on ITSM_Project__c (after insert) {
    
    set<id> ProjectId = new set<id>();
    Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];
    string projectTemplate;
    string prjectType ='software';
    for(ITSM_Project__c project: Trigger.new){

            ProjectId.add(project.id);
    }
    List<ITSM_Project__c> projectList =[select id,Name,Jira_Key__c,Jira_Project_Type__C,Externalid__c from ITSM_Project__c where Id IN:ProjectId];
    for(ITSM_Project__c pp: projectList){
                System.debug('syncproject');
                String endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/project/';
                if(pp.Jira_Project_Type__C =='Kanban'){
                    projectTemplate='com.pyxis.greenhopper.jira:gh-simplified-kanban-classic';
                }
                else{
                    projectTemplate='com.pyxis.greenhopper.jira:gh-simplified-scrum-classic';
                }
                String Setbody =  ('{"key":"'+pp.Jira_Key__c+'","name": "'+pp.Name+'","projectTypeKey": "'+prjectType+'","projectTemplateKey":"'+projectTemplate+'","description": "Example Project description","url": "https://rajeshjuturi.atlassian.net","leadAccountId": "61c18d5f7aa7ac00706cb391","assigneeType": "PROJECT_LEAD","avatarId": 10200}');               
                if(pp.Externalid__c==null){
                JiraRestApiCalloutBase.postCallOutMethod( 'Project','Create','POST', endpoint, Setbody,pp.id);
                }
                //JiraRestApiclass.Createprojects(ProjectId);
    }
   
}