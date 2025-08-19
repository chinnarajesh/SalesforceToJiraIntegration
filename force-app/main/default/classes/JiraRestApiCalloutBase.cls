public with sharing class JiraRestApiCalloutBase {
  public static Boolean testveriable=false;
    public class jsonParser{
        public  String id;
        public  String name;
        public  String key;
        public String Summery;
        public  String Description;
        public string Priority;
    }
    public class JsonParser2{
        public string casecomment;
        public string Id;
        public string body;
        public string filename;
        public string accountId;
    }
    
    @future(callout=true)
    @AuraEnabled(cacheable=false)

    public static void postCallOutMethod(String interRecordType,String interOperation,String method,String endpointUrl,String setbody,String interId){

        Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];
         System.debug('method##'+method);
         System.debug('endpointUrl##'+endpointUrl);
        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        Http http = new Http();

        Blob headerValue = Blob.valueOf(jiraCreds.Jira_UserName__c+':'+jiraCreds.Jira_API_Token__c);
        String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue);
           
        System.debug('authheader'+authorizationHeader);
        req.setHeader('Authorization', authorizationHeader);
        req.setHeader('Content-Type','application/json');
        req.setHeader('Accept','application/json');
        //String endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/issue/';
        req.setMethod(method);
        req.setEndpoint(endpointUrl);
        if(interRecordType !='getproject'){
          req.setBody(setbody);
         }               
        res = http.send(req);
        String str=res.getBody();

        System.debug('Response--->>'+res.getstatusCode());
        System.debug('response body**'+str);

        List<ITSM_Project__c> allprojects = new List<ITSM_Project__c>();
        List<InterCummunicationRecord__c> interlists = new List<InterCummunicationRecord__c>();

      /********************** Update the project **************************/
      if(interRecordType=='Project' && interOperation=='Create'){
                 String requestjson= '['+str+']';
          List<jsonParser> listproject =(List<jsonParser>)System.JSON.deserialize(requestjson,List<jsonParser>.class);
           for(jsonParser jp:listproject){
               
              List<ITSM_Project__c> projectList =[select id,name,Externalid__c from ITSM_Project__c where id =: interId and Externalid__c =null];
                   
                 for(ITSM_Project__c project: projectList){
                     project.Externalid__c=jp.id;
                     allprojects.add(project);
                 }
              }
              if(allprojects.size()>0){
                update allprojects;
              }
              System.debug('allprojects'+allprojects);
        }
        /********************Sync the All Project ************************/
     if(interRecordType =='getproject' && interOperation =='insertprojects'){
                  String requestjson= '['+str+']';
           List<jsonParser> listproject =(List<jsonParser>)System.JSON.deserialize(str,List<jsonParser>.class);
           //List<ITSM_Project__c> newallprojects = new List<ITSM_Project__c>();
                set<String> jiraid = new set<String>();
            for(jsonParser js:listproject){
                       jiraid.add(js.id);
                }
             Map<String,ITSM_Project__c> projectmap = new Map<String,ITSM_Project__c>();
            for(ITSM_Project__c projectObj:[select id,Externalid__c,name,Jira_Key__c from ITSM_Project__c where Externalid__c IN:jiraid and Externalid__c!=null and Externalid__c!='']){
                   projectmap.put(projectObj.Externalid__c,projectObj);
                }
             System.debug('###'+projectmap);
        
                for(jsonParser obj:listproject){
            ITSM_Project__c project = new ITSM_Project__c();
              if(projectmap.containskey(obj.id)){
                  project=projectmap.get(obj.id);
                
                }else {
                 project=new ITSM_Project__c();
                  }
                project.Externalid__c=obj.id;
                project.Name=obj.name;
                project.Jira_Key__c=obj.key;
                allprojects.add(project);
                } 
              if(allprojects.size()>0){
                  upsert allprojects;
                }
          System.debug('projectdata'+allprojects);
        }
        /***************** Update the Case Record   **************/
     If(interRecordType =='Case' && interOperation =='Create' ){
      System.debug('update case');
            List<case> caselist = new List<case>();
            String requestjson= '['+str+']';
            List<jsonParser> jsonlist =(List<jsonParser>)System.JSON.deserialize(requestjson,List<jsonParser>.class);
            String jiraKey;
            System.debug('jsonlist***'+jsonlist);
            for(jsonParser jw:jsonlist){
                jiraKey =jw.key;
                }
          List<case> caseobjlist=[select id,Externalid__c,Jira_Key__c from case where id =: interId];
          System.debug('caseobjlist***'+caseobjlist);
                for(case cs:caseobjlist){
                  CheckRecursive.firstRun=false;
                cs.Jira_Key__c=jiraKey;
                caselist.add(cs);
                }
                System.debug('new listUpdate'+caselist);
                if(caselist.size()>0){
                    update caselist;
                }
                System.debug('caselist##'+caselist);
                List<InterCummunicationRecord__c> newList = [select id,name,IssueKey__c from InterCummunicationRecord__c where Externalid__c =:interId];
                for(InterCummunicationRecord__c inteObj :newList ){
                  inteObj.IssueKey__c=jiraKey;
                  interlists.add(inteObj);
                }
                if(interlists.size()>0){
                   update interlists;
                }
                System.debug('interlists@@'+interlists);
         }
         /************** Update the InterCummnication record with CommentId ***********/
      If(interRecordType =='CaseComment' && interOperation =='Create'){
            String requestjson= '['+str+']';
            List<JsonParser2> jsonlist =(List<JsonParser2>)System.JSON.deserialize(requestjson,List<JsonParser2>.class);
             String CommentId ;
             for(JsonParser2 jw:jsonlist){
                   CommentId=jw.Id;
                 }
           List<InterCummunicationRecord__c> internewlist=[select id,name,CommentId__c from InterCummunicationRecord__c where Id =: interId];
           for(InterCummunicationRecord__c interobj:internewlist){
                   interobj.CommentId__c=CommentId;
                   interlists.add(interobj);
                 }
            if(interlists.size()>0){
                update interlists;
             }
            System.debug('interlists'+interlists);
         }
         /************* Update the User with Jira AccountId *************/
       If(interRecordType =='User' && interOperation =='Create'){
                     String requestjson= '['+str+']';
              List<JsonParser2> listUsers =(List<JsonParser2>)System.JSON.deserialize(requestjson,List<JsonParser2>.class);
              List<ITSM_User__c> usernewList =[select id,name from ITSM_User__c where id =: interId];
              List<InterCummunicationRecord__c> newinterList =[select id,name from InterCummunicationRecord__c where Externalid__c =: interId];
             String jiraAccountId ;
                 List<ITSM_User__c> itsmUseList = new List<ITSM_User__c>();
                 //List<InterCummunicationRecord__c> newinterList = new List<InterCummunicationRecord__c>();
             for(JsonParser2 ju:listUsers){
              jiraAccountId=ju.accountId;
              }
             for(ITSM_User__c userobj:usernewList){
               userobj.Jira_AccountId__c=jiraAccountId;
               itsmUseList.add(userobj);
              }
             for(InterCummunicationRecord__c inter:newinterList){
                inter.AccountId__c=jiraAccountId;
                interlists.add(inter);
              }
             if(itsmUseList.size()>0){
               update itsmUseList;
              }
             if(interlists.size()>0){
                 update interlists;
              }
              System.debug('itsmUseList##'+itsmUseList);
           }
         }
  @future(callout=true)
  public static void addAttachment(String interRecordType,String contentverionId,String interOperation,String method,String endpointUrl,String issuekey,String interId) {
    
        Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];
        System.debug('contentverionId##'+contentverionId);
      for(Contentversion versionObj:[SELECT Id, ContentDocumentId, VersionData, Title, FileExtension, FileType, VersionNumber from Contentversion where id =:contentverionId]){
           System.debug('versionObj##'+versionObj.id);
              Blob file_body =versionObj.VersionData;
              String file_name = versionObj.Title;
                 String boundary = '----------------------------741e90d31eff';
           String header = '--' + boundary + '\n' +
             'Content-Disposition: form-data; name="file"; filename="' + file_name + '";\n' +
             'Content-Type: application/octet-stream';
  
           String footer = '--' + boundary + '--';
           String headerEncoded = EncodingUtil.base64Encode(Blob.valueOf(header + '\r\n\r\n'));
      while (headerEncoded.endsWith('=')) {
              header += ' ';
              headerEncoded = EncodingUtil.base64Encode(Blob.valueOf(header+'\r\n\r\n'));
             }
  
        String bodyEncoded = EncodingUtil.base64Encode(file_body);
  
        Blob bodyBlob = null;
        String last4Bytes = bodyEncoded.substring(bodyEncoded.length()-4,bodyEncoded.length());
  
     if (last4Bytes.endsWith('==')) {
           last4Bytes = last4Bytes.substring(0, 2) + '0K';
           bodyEncoded = bodyEncoded.substring(0, bodyEncoded.length() - 4) + last4Bytes;
  
           String footerEncoded = EncodingUtil.base64Encode(Blob.valueOf(footer));
           bodyBlob = EncodingUtil.base64Decode(headerEncoded + bodyEncoded + footerEncoded);
    } else if (last4Bytes.endsWith('=')) {
           last4Bytes = last4Bytes.substring(0, 3) + 'N';
           bodyEncoded = bodyEncoded.substring(0, bodyEncoded.length() - 4) + last4Bytes;
           footer = '\n' + footer;
           String footerEncoded = EncodingUtil.base64Encode(Blob.valueOf(footer));
           bodyBlob = EncodingUtil.base64Decode(headerEncoded + bodyEncoded + footerEncoded);
     } else {
           footer = '\r\n' + footer;
           String footerEncoded = EncodingUtil.base64Encode(Blob.valueOf(footer));
           bodyBlob = EncodingUtil.base64Decode(headerEncoded + bodyEncoded + footerEncoded);
     }
             
          HttpRequest req = new HttpRequest();
          HttpResponse res = new HttpResponse();
          Http http = new Http();
  
          Blob headerValue = Blob.valueOf(jiraCreds.Jira_UserName__c+':'+jiraCreds.Jira_API_Token__c);
          String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue);
             
          System.debug('authheader'+authorizationHeader);
          req.setHeader('Authorization', authorizationHeader);
          req.setHeader('Content-Type','application/json');
          req.setHeader('Content-Type', 'multipart/form-data; boundary=' + boundary);
          req.setHeader('X-Atlassian-Token', 'nocheck');
             //String endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/issue/'+key+'/attachments';
           req.setMethod(method);
           req.setEndpoint(endpointUrl);
           req.setBodyAsBlob(bodyBlob);
           req.setTimeout(120000);
           res = http.send(req);
             String str=res.getBody();
             System.debug('Response--->>'+res.getstatusCode());
             System.debug('response body**'+str); 

        if(interRecordType =='AddAttachment' && interOperation =='Create'){
             String requestjson= '['+str+']';
             System.debug('requestjson##'+requestjson);
                //List<Attachwrapper> listAttachment= new List<Attachwrapper>();
              List<JsonParser2> listAttachment = new List<JsonParser2>();
             if(testveriable == true){
              listAttachment =(List<JsonParser2>)System.JSON.deserialize(requestjson,List<JsonParser2>.class);
             }
            if(testveriable == false){
               listAttachment =(List<JsonParser2>)System.JSON.deserialize(str,List<JsonParser2>.class);
             }
            //List<JsonParser2> listAttachment =(List<JsonParser2>)System.JSON.deserialize(str,List<JsonParser2>.class);
                 System.debug('listAttachment@@'+listAttachment);
            List<InterCummunicationRecord__c> newInterList = new List<InterCummunicationRecord__c>();
              for(JsonParser2 jw:listAttachment){
                /*List<Contentversion> contentList =[select id, ContentDocumentId, VersionData from Contentversion where id =:contentverionId and AttachmentId__c =null];
                for(Contentversion content :contentList){
                  content.AttachmentId__c=jw.id;
                  content.IssueKey__c=issuekey;
                  newContentList.add(content);
                  }*/
                List<InterCummunicationRecord__c> interList=[select id,AttachmentId__c from InterCummunicationRecord__c where Id =: interId];
              for(InterCummunicationRecord__c interobj:interList){
                      interobj.AttachmentId__c=jw.id;
                      interobj.IssueKey__c=issuekey;
                      newInterList.add(interobj);
                    }
                 }
                 //if(newContentList.size()>0){
                 // Update newContentList;
                 // }
                 if(newInterList.size()>0){
                      update newInterList;
                  }
                 System.debug('interlists'+newInterList);
              }
          }
            
       }
      
}