trigger ContentDocument on ContentDocument  (before delete) {

    map<id,ContentDocument> documentMap = new map<id,ContentDocument>([SELECT id,(SELECT Id,AttachmentId__c,FileType from ContentVersions) from ContentDocument where id IN :trigger.old]);
    Set<id> ContentVersionId = new Set<id>();
    Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];
    List<InterCummunicationRecord__c> interDeleteList = new List<InterCummunicationRecord__c>();
    for(ContentDocument con : Trigger.old){
        System.debug('trigger is deleted');
        List<ContentVersion> versionList = documentMap.get(con.Id).ContentVersions;
        String AttachId;
         if (versionList.size() > 0) {
             for (contentVersion cv : versionList) {
                  ContentVersionId.add(cv.id);
              for(InterCummunicationRecord__c intObj:[select id,AttachmentId__c,ContentversionId__c from InterCummunicationRecord__c where ContentversionId__c =: ContentVersionId and AttachmentId__c !=null]){
              AttachId=intObj.AttachmentId__c;
              interDeleteList.add(intObj);
               }
                String endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/attachment/'+AttachId;
                System.debug('endpoint##'+endpoint);
                if(ContentVersionId.size()>0){
                  //JiraRestApiclass.deleteAttachment(ContentVersionId);
                  JiraRestApiCalloutBase.postCallOutMethod('AddAttachment','Outbound','DELETE', endpoint,'key','48574');
                }
              }
              System.debug('ContentVersionId'+ContentVersionId);
         }
     }
    // if(interDeleteList.size()>0){
     //    delete interDeleteList;
     //}
}