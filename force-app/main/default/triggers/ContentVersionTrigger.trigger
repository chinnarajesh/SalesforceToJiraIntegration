trigger ContentVersionTrigger on ContentVersion (after insert,after update) {
    Set<id> contentId = new Set<id>();
   
    for(ContentVersion content:Trigger.new){
        contentId.add(content.id);
    }
    string attachmentParentId;
         set<id> contentDocumentid = new set<id>();
         set<id> parentid = new set<id>();
         for(Contentversion versionObj:[SELECT Id, ContentDocumentId, VersionData, Title, FileExtension, FileType, VersionNumber from Contentversion where id =: contentId]){
            contentDocumentid.add(versionObj.ContentDocumentId);
            // Blob body=versionObj.VersionData;
            // string filebody=string.valueOf(versionObj.VersionData);
            // system.debug('@@@'+body);
             system.debug('###'+versionObj.VersionData);
             set<id> caseid = new set<id>();
         for(case cc:[select id from case]){
            caseid.add(cc.id);
             }
         for(ContentDocumentLink link:[SELECT ContentDocumentId,LinkedEntityId  FROM ContentDocumentLink WHERE LinkedEntityId =: caseid and ContentDocumentId =: contentDocumentid]){
             attachmentParentId=link.LinkedEntityId;
             }
            } 
        List<InterCummunicationRecord__c> interList = new List<InterCummunicationRecord__c>();
       
        Map<string,InterCummunicationRecord__c> internewMap = new Map<string,InterCummunicationRecord__c>();
       for(InterCummunicationRecord__c intobj:[select id,AttachmentId__c,ContentversionId__c from InterCummunicationRecord__c where ContentversionId__c =: contentId]){
           internewMap.put(intobj.ContentversionId__c,intobj);
          }
             System.debug('internewMap'+internewMap);
       for(Contentversion versionObj:[SELECT Id, ContentDocumentId, VersionData, Title, FileExtension, FileType, VersionNumber from Contentversion where id =: contentId]){
            
         InterCummunicationRecord__c inter =new InterCummunicationRecord__c();
         if(internewMap.containsKey(versionObj.id)){
              InterCummunicationRecord__c intobj = new InterCummunicationRecord__c(
              id=internewMap.get(versionObj.id).id,
              Operation__c='Update');
              interList.add(intobj);
             System.debug('interList'+interList);
         }else{
             InterCummunicationRecord__c intobj1 = new InterCummunicationRecord__c(
                InterRecordType__c='AddAttachment',
                Type__c='Outbound',
                Operation__c='Create',
                name=versionObj.Title,
                Case_Comment_PerentId__c=attachmentParentId,
                Body__c=string.valueOf(versionObj.VersionData),
                ContentversionId__c=versionObj.id);
             interList.add(intobj1);
              }
         System.debug('interList'+interList);
              }
        if(interList.size()>0){
            upsert interList;
        }
        System.debug('interList'+interList);
    }