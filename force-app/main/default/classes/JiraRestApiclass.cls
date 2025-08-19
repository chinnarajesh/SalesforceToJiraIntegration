public with sharing class JiraRestApiclass {
  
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
         //public string accountId;
    }

    public class Attachwrapper{
      public String self;
      public String id;
      public String filename;
    }
    public class jsonParesr3{
      public string accountId;
    } 
    @AuraEnabled(cacheable=false)
       public static void syncprojects() {
          
        Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];
       
        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        Http http = new Http();

        Blob headerValue = Blob.valueOf(jiraCreds.Jira_UserName__c+':'+jiraCreds.Jira_API_Token__c);
        String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue);
           
        System.debug('authheader'+authorizationHeader);
        req.setHeader('Authorization', authorizationHeader);
        req.setHeader('Content-Type','application/json');
        
        String endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/project/';
        req.setMethod('GET');
        req.setEndpoint(endpoint);
           res = http.send(req);
           String str=res.getBody();
        System.debug('response body**'+str);
        String requestjson= '['+str+']';
         List<ITSM_Project__c> allprojects = new List<ITSM_Project__c>();
           
        List<jsonParser> listproject =(List<jsonParser>)JSON.deserialize(str,List<jsonParser>.class);
            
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
    
     @future(callout=true)
     public static void Createprojects(Set<id> ProjectId) {
         
         Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];
      
        ITSM_Project__c record =[select id,Name,Jira_Key__c,Jira_Project_Type__C from ITSM_Project__c where id IN:ProjectId];
           
        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        Http http = new Http();

        Blob headerValue = Blob.valueOf(jiraCreds.Jira_UserName__c+':'+jiraCreds.Jira_API_Token__c);
        String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue);
           
        System.debug('authheader'+authorizationHeader);
        req.setHeader('Authorization', authorizationHeader);
        req.setHeader('Content-Type','application/json');
        
        String endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/project/';
        req.setMethod('POST');
        req.setEndpoint(endpoint);
         //"projectTemplateKey": "com.atlassian.servicedesk:simplified-general-service-desk",
        req.setBody('{"key":"'+record.Jira_Key__c+'","name": "'+record.Name+'","projectTypeKey": "'+record.Jira_Project_Type__C+'","description": "Example Project description","url": "https://rajeshjuturi.atlassian.net","leadAccountId": "61c18d5f7aa7ac00706cb391","assigneeType": "PROJECT_LEAD","avatarId": 10200}');               
       //req.setBody('{ "key": "EX","name": "'+record.Name+'","projectTypeKey": "software","projectTemplateKey": "com.pyxis.greenhopper.jira:gh-scrum-template","description": "Example Project description","url": "https://rajeshjuturi.atlassian.net","leadAccountId": "61c18d5f7aa7ac00706cb391","assigneeType": "PROJECT_LEAD","avatarId": 10420}');               

         res = http.send(req);
         System.debug('Response--->>'+res.getstatusCode());
         System.debug('response body**'+res.getBody());
         
        }
    
       @future(callout=true)
       public static void syncIssues(set<id> interId) {
          List<jsonParser> listproject= new List<jsonParser>();
           
             Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];
            Set<String> interidset = new Set<String>();
           for(InterCummunicationRecord__c inter:[select id,name,Body__c,Externalid__c from InterCummunicationRecord__c where Id IN:interId]){
           listproject =(List<jsonParser>)System.JSON.deserialize(inter.Body__c,List<jsonParser>.class);
           interidset.add(inter.Externalid__c);
           for(jsonParser jp:listproject){
        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        Http http = new Http();

        Blob headerValue = Blob.valueOf(jiraCreds.Jira_UserName__c+':'+jiraCreds.Jira_API_Token__c);
        String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue);
           
        System.debug('authheader'+authorizationHeader);
        req.setHeader('Authorization', authorizationHeader);
        req.setHeader('Content-Type','application/json');
        
        String endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/issue/';
        req.setMethod('POST');
        req.setEndpoint(endpoint);
        req.setBody('{ "fields": { "project": { "key": "'+jp.key+'"},"issuetype": {"name": "Task"},"summary": "'+jp.Summery+'","description": "'+jp.Description+'","customfield_10058":"'+inter.Externalid__c+'","priority": { "id": "'+jp.Priority+'" } } }');               
        res = http.send(req);
        String str=res.getBody();
        System.debug('Response--->>'+res.getstatusCode());
        System.debug('response body**'+str);
               String requestjson= '['+str+']';
                 System.debug('response body**'+requestjson);
               
      /************* Updataing case record with issue Key Field*****/
             List<case> caselist = new List<case>();
            List<jsonParser> jsonlist= new List<jsonParser>();
            jsonlist =(List<jsonParser>)System.JSON.deserialize(requestjson,List<jsonParser>.class);
            System.debug('jsonlist'+jsonlist);
             
               for(jsonParser jw:jsonlist){
               List<case> caseobjlist=[select id,Externalid__c from case where id IN: interidset];
               for(case cs:caseobjlist){
               cs.Jira_Key__c=jw.key;
               caselist.add(cs);
               }
               }
               if(caselist.size()>0){
                   update caselist;
               }
      /*******************************/
           }
           }
        }
    
           @future(callout=true)
       public static void updateIssues(set<id> interSetid) {
            List<jsonParser> listproject= new List<jsonParser>();
      Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];

           for(InterCummunicationRecord__c interobj:[select id,name,Body__c,Externalid__c from InterCummunicationRecord__c where Id IN:interSetid]){
           listproject =(List<jsonParser>)System.JSON.deserialize(interobj.Body__c,List<jsonParser>.class);
           
           Set<string> interid = new Set<string>();
               for(InterCummunicationRecord__c inobj:[select id,Externalid__c from InterCummunicationRecord__c where Id IN:interSetid]){
                   interid.add(inobj.Externalid__c);
               }
               Set<string> issuekey = new Set<string>();
               for(case caseobj:[select id,Jira_Key__c from case where id IN:interid]){
                   issuekey.add(caseobj.Jira_Key__c);
               }
               String key =string.valueOf(issuekey);
               key=key.replace('{', '');
               key=key.replace('}', '');
               System.debug('Issuekey'+key);
           for(jsonParser jp:listproject){
        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        Http http = new Http();

        Blob headerValue = Blob.valueOf(jiraCreds.Jira_UserName__c+':'+jiraCreds.Jira_API_Token__c);
        String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue);
           
        System.debug('authheader'+authorizationHeader);
        req.setHeader('Authorization', authorizationHeader);
        req.setHeader('Content-Type','application/json');
        
        String endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/issue/'+key;
         req.setMethod('PUT');
         req.setEndpoint(endpoint);
               req.setBody('{"update": {"summary": [{"set": "'+jp.Summery+'"}],"description":[{"set":"'+jp.Description+'"}],"priority":[{"set":{ "id": "'+jp.Priority+'" }}]}}');               
           res = http.send(req);
            String jsonstr=res.getBody();
          System.debug('Response--->>'+res.getstatusCode());
        System.debug('response body**'+jsonstr);  
           }
       }
    System.debug('jsonlist'+listproject);
       }
     
    @future(callout=true)
       public static void addComments(set<id> interCommentId) {
            List<JsonParser2> listproject= new List<JsonParser2>();
         System.debug('interCommentId'+interCommentId);
       Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];
          
            Set<string> interid = new Set<string>();
            string body;
               for(InterCummunicationRecord__c inobj:[select id,Externalid__c,Case_Comment_PerentId__c,Body__c from InterCummunicationRecord__c where Id IN:interCommentId]){
                   interid.add(inobj.Case_Comment_PerentId__c);
                   body=inobj.Body__c;
           //listproject =(List<JsonParser2>)System.JSON.deserialize(inobj.Body__c,List<JsonParser2>.class);
               }
           System.debug('Jpdata'+listproject);
               Set<string> issuekey = new Set<string>();
               for(case caseobj:[select id,Jira_Key__c from case where id IN:interid]){
                   issuekey.add(caseobj.Jira_Key__c);
               }
           System.debug('jirakey'+issuekey);
           String key=string.valueOf(issuekey);
           key=key.replace('{', '');
           key=key.replace('}', '');
           System.debug('##'+key);
           //for(JsonParser2 jp:listproject){
        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        Http http = new Http();

        Blob headerValue = Blob.valueOf(jiraCreds.Jira_UserName__c+':'+jiraCreds.Jira_API_Token__c);
        String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue);
           
        System.debug('authheader'+authorizationHeader);
        req.setHeader('Authorization', authorizationHeader);
        req.setHeader('Content-Type','application/json');
        
           String endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/issue/'+key+'/comment';
         req.setMethod('POST');
         req.setEndpoint(endpoint);
           req.setBody('{"body":"'+body+'"}');
            res = http.send(req);
           String str=res.getBody();
          System.debug('Response--->>'+res.getstatusCode());
        System.debug('response body**'+str);
                String requestjson= '['+str+']';
                 System.debug('response body**'+requestjson);
               
            List<JsonParser2> jsonlist= new List<JsonParser2>();
     jsonlist =(List<JsonParser2>)System.JSON.deserialize(requestjson,List<JsonParser2>.class);
               List<InterCummunicationRecord__c> interlists = new List<InterCummunicationRecord__c>();
               for(JsonParser2 jw:jsonlist){
                   List<InterCummunicationRecord__c> internewlist=[select id,name,CommentId__c from InterCummunicationRecord__c where Id IN: interCommentId];
                   for(InterCummunicationRecord__c interobj:internewlist){
                       interobj.CommentId__c=jw.id;
                       interlists.add(interobj);
                   }
               }
               if(interlists.size()>0){
                   update interlists;
               }
               System.debug('interlists'+interlists);
           //}
       }
     @future(callout=true)
       public static void updateComments(set<id> interCommentIdSet) {
            List<JsonParser2> listproject= new List<JsonParser2>();
            Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];
           System.debug('interCommentIdSet##'+interCommentIdSet);
            Set<string> interid = new Set<string>();
            Set<String> IssueCommentId = new Set<String>();
            String body;
               for(InterCummunicationRecord__c inobj:[select id,Externalid__c,Case_Comment_PerentId__c,Body__c,CommentId__c from InterCummunicationRecord__c where Id IN:interCommentIdSet]){
                   interid.add(inobj.Case_Comment_PerentId__c);
                   IssueCommentId.add(inobj.CommentId__c);
                   body=inobj.Body__c;
           //listproject =(List<JsonParser2>)System.JSON.deserialize(inobj.Body__c,List<JsonParser2>.class);
               }
           System.debug('Jpdata'+listproject);
               Set<string> issuekey = new Set<string>();
               for(case caseobj:[select id,Jira_Key__c from case where id IN:interid]){
                   issuekey.add(caseobj.Jira_Key__c);
               }
           System.debug('jirakey'+issuekey);
           String key=string.valueOf(issuekey);
           key=key.replace('{', '');
           key=key.replace('}', '');
           System.debug('##'+key);
           
           String CommentId =string.valueOf(IssueCommentId);
           CommentId=CommentId.replace('{', '');
           CommentId=CommentId.replace('}', '');
           System.debug('$$'+CommentId);
           
           //for(JsonParser2 jp:listproject){
        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        Http http = new Http();

        Blob headerValue = Blob.valueOf(jiraCreds.Jira_UserName__c+':'+jiraCreds.Jira_API_Token__c);
        String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue);
           
        System.debug('authheader'+authorizationHeader);
        req.setHeader('Authorization', authorizationHeader);
        req.setHeader('Content-Type','application/json');
        
           String endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/issue/'+key+'/comment/'+CommentId;
         req.setMethod('PUT');
         req.setEndpoint(endpoint);
           req.setBody('{"body":"'+body+'"}');
            res = http.send(req);
           String str=res.getBody();
          System.debug('Response--->>'+res.getstatusCode());
        System.debug('response body**'+str);     
           //}
       }
     @future(callout=true)
       public static void addAttachments(set<id> interAttachmentId) {
           
          Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];
      set<id> caseid = new set<id>();
           set<id> ContentversionId = new set<id>();
            for(InterCummunicationRecord__c inobj:[select id,Externalid__c,ContentversionId__c,Case_Comment_PerentId__c,Body__c,CommentId__c from InterCummunicationRecord__c where Id IN:interAttachmentId]){
                   caseid.add(inobj.Case_Comment_PerentId__c);
                ContentversionId.add(inobj.ContentversionId__c);
               }
            Set<string> issuekey = new Set<string>();
               for(case caseobj:[select id,Jira_Key__c from case where id IN:caseid]){
                   issuekey.add(caseobj.Jira_Key__c);
               }
           System.debug('jirakey'+issuekey);
           String key=string.valueOf(issuekey);
           key=key.replace('{', '');
           key=key.replace('}', '');
           System.debug('##'+key);
   for(Contentversion versionObj:[SELECT Id, ContentDocumentId, VersionData, Title, FileExtension, FileType, VersionNumber from Contentversion where id IN:ContentversionId]){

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
           String endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/issue/'+key+'/attachments';
         req.setMethod('POST');
         req.setEndpoint(endpoint);
         req.setBodyAsBlob(bodyBlob);
         req.setTimeout(120000);
         res = http.send(req);
           String str=res.getBody();
          System.debug('Response--->>'+res.getstatusCode());
        System.debug('response body**'+str); 
        String requestjson= '['+str+']';
        System.debug('requestjson##'+requestjson);
               //List<Attachwrapper> listAttachment= new List<Attachwrapper>();
          List<JsonParser2> listAttachment =(List<JsonParser2>)System.JSON.deserialize(str,List<JsonParser2>.class);
            System.debug('listAttachment@@'+listAttachment);
       List<InterCummunicationRecord__c> newInterList = new List<InterCummunicationRecord__c>();
            for(JsonParser2 jw:listAttachment){
                List<InterCummunicationRecord__c> interList=[select id,AttachmentId__c from InterCummunicationRecord__c where Id IN: interAttachmentId];
                for(InterCummunicationRecord__c interobj:interList){
                    interobj.AttachmentId__c=jw.id;
                    interobj.IssueKey__c=key;
                    newInterList.add(interobj);
                }
              }
                  if(newInterList.size()>0){
                   update newInterList;
               }
               System.debug('interlists'+newInterList);
           }
       }
      @future(callout=true)
       public static void deleteIssue(set<id> caseId) {
           
       Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];
           Set<string> issuekey = new Set<string>();
        List<case> caseList =[Select id, isDeleted,Jira_Key__c From case Where isDeleted = true and id =: caseId ALL ROWS];

               for(case caseobj:caseList){
                   issuekey.add(caseobj.Jira_Key__c);
               }
           System.debug('jirakey'+issuekey);
           String key=string.valueOf(issuekey);
           key=key.replace('{', '');
           key=key.replace('}', '');
           System.debug('##'+key);
               
        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        Http http = new Http();

        Blob headerValue = Blob.valueOf(jiraCreds.Jira_UserName__c+':'+jiraCreds.Jira_API_Token__c);
        String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue);
           
        System.debug('authheader'+authorizationHeader);
        req.setHeader('Authorization', authorizationHeader);
        req.setHeader('Content-Type','application/json');
           String endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/issue/'+key;
         req.setMethod('DELETE');
         req.setEndpoint(endpoint);
         res = http.send(req);
           String str=res.getBody();
           system.debug('deletedata'+str);
       }

       @future(callout=true)
       public static void deleteCaseComment(set<id> CommentIdSet) {
        Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];
        
        Set<string> interid = new Set<string>();
        Set<String> IssueCommentId = new Set<String>();
        string issuekey ;
        String caseCommentPerentId ;
           for(InterCummunicationRecord__c inobj:[select id,Externalid__c,IssueKey__c,Case_Comment_PerentId__c,Body__c,CommentId__c from InterCummunicationRecord__c where CaseCommentId__c IN:CommentIdSet and CommentId__c !=null]){
               caseCommentPerentId=inobj.Case_Comment_PerentId__c;
               IssueCommentId.add(inobj.CommentId__c);
           }
        
        for(case obj:[select id,Jira_Key__c from Case where Id =: caseCommentPerentId]){
          issuekey=obj.Jira_Key__c;
        }
       /*System.debug('jirakey'+issuekey);
       String key=string.valueOf(issuekey);
       key=key.replace('{', '');
       key=key.replace('}', '');
       System.debug('##'+key);
       */
       String caseCommentId =string.valueOf(IssueCommentId);
       caseCommentId=caseCommentId.replace('{', '');
       caseCommentId=caseCommentId.replace('}', '');
       System.debug('$$'+caseCommentId);

        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        Http http = new Http();

        Blob headerValue = Blob.valueOf(jiraCreds.Jira_UserName__c+':'+jiraCreds.Jira_API_Token__c);
        String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue);
           
        System.debug('authheader'+authorizationHeader);
        req.setHeader('Authorization', authorizationHeader);
        req.setHeader('Content-Type','application/json');
        String endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/issue/'+issuekey+'/comment/'+caseCommentId;
        req.setMethod('DELETE');
         req.setEndpoint(endpoint);
         res = http.send(req);
           String str=res.getBody();
           system.debug('deletedata'+str);
       }

    @future(callout=true)
    public static void deleteAttachment(set<id> ContentVersionId) {
        Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];
        Set<string> attachmentid = new Set<string>();
       for(InterCummunicationRecord__c intObj:[select id,AttachmentId__c,ContentversionId__c from InterCummunicationRecord__c where ContentversionId__c =: ContentVersionId and AttachmentId__c !=null]){
        attachmentid.add(intObj.AttachmentId__c);
        }
        String AttachId =string.valueOf(attachmentid);
          AttachId=AttachId.replace('{', '');
          AttachId=AttachId.replace('}', '');
       System.debug('$$'+AttachId);
        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        Http http = new Http();

        Blob headerValue = Blob.valueOf(jiraCreds.Jira_UserName__c+':'+jiraCreds.Jira_API_Token__c);
        String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue);
           
        System.debug('authheader'+authorizationHeader);
        req.setHeader('Authorization', authorizationHeader);
        req.setHeader('Content-Type','application/json');
        //req.setHeader('Content-Type', 'multipart/form-data; boundary=' + boundary);
        //req.setHeader('X-Atlassian-Token', 'nocheck');
           String endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/attachment/'+AttachId;
         req.setMethod('DELETE');
         req.setEndpoint(endpoint);
         //req.setBodyAsBlob(bodyBlob);
         req.setTimeout(120000);
         res = http.send(req);
           String str=res.getBody();
          System.debug('Response--->>'+res.getstatusCode());
        System.debug('response body**'+str); 
       }

    @future(callout=true)
    public static void createUser(set<id> interuserId) {
        Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];
        Set<id> userId = new Set<id>();
        for(InterCummunicationRecord__c ne:[select id,name,Externalid__c from InterCummunicationRecord__c where id IN: interuserId]){
            userId.add(ne.Externalid__c);
        }
        System.debug('userId##'+userId);
        for(ITSM_User__c user:[select id,name,User_Name__c,User_Email__c from ITSM_User__c where id IN: userId]){
          System.debug('User_Email__c##'+user.User_Email__c);
        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        Http http = new Http();

        Blob headerValue = Blob.valueOf(jiraCreds.Jira_UserName__c+':'+jiraCreds.Jira_API_Token__c);
        String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue);
           
        System.debug('authheader'+authorizationHeader);
        req.setHeader('Authorization', authorizationHeader);
        req.setHeader('Content-Type','application/json');
        req.setHeader('Accept','application/json');
           String endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/user/';
         req.setMethod('POST');
         req.setEndpoint(endpoint);
         req.setBody('{"name":"'+user.User_Name__c+'","emailAddress":"'+user.User_Email__c+'"}');
         res = http.send(req);
           String str=res.getBody();
          System.debug('Response--->>'+res.getstatusCode());
        System.debug('response body**'+str); 
          String requestjson= '['+str+']';
           List<jsonParesr3> listUsers= new List<jsonParesr3>();
           listUsers =(List<jsonParesr3>)System.JSON.deserialize(requestjson,List<jsonParesr3>.class);
         List<ITSM_User__c> usernewList =[select id,name from ITSM_User__c where id IN: userId];
         List<InterCummunicationRecord__c> interList =[select id,name from InterCummunicationRecord__c where id IN: interuserId];
         string jiraAccountId ;
         List<ITSM_User__c> itsmUseList = new List<ITSM_User__c>();
         List<InterCummunicationRecord__c> newinterList = new List<InterCummunicationRecord__c>();
         for(jsonParesr3 ju:listUsers){
            jiraAccountId=ju.accountId;
         }
         for(ITSM_User__c userobj:usernewList){
            userobj.Jira_AccountId__c=jiraAccountId;
            itsmUseList.add(userobj);
         }
         for(InterCummunicationRecord__c inter:interList){
            inter.AccountId__c=jiraAccountId;
            newinterList.add(inter);
         }
         if(itsmUseList.size()>0){
           update itsmUseList;
         }
         if(newinterList.size()>0){
           update newinterList;
         }
        }
       }
   @future(callout=true)
   public static void deleteUser(string userdeleteId) {
      Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];
        
      for(InterCummunicationRecord__c dinter:[select id,name,AccountId__c from InterCummunicationRecord__c where AccountId__c =: userdeleteId and AccountId__c != null]){
       System.debug('Account##'+dinter.AccountId__c);
      HttpRequest req = new HttpRequest();
      HttpResponse res = new HttpResponse();
      Http http = new Http();

      Blob headerValue = Blob.valueOf(jiraCreds.Jira_UserName__c+':'+jiraCreds.Jira_API_Token__c);
      String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue);
         
      System.debug('authheader'+authorizationHeader);
      req.setHeader('Authorization', authorizationHeader);
      //req.setHeader('Content-Type','application/json');
         String endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/user?accountId='+dinter.AccountId__c;
       req.setMethod('DELETE');
       req.setEndpoint(endpoint);
       req.setTimeout(120000);
       res = http.send(req);
         String str=res.getBody();
        System.debug('Response--->>'+res.getstatusCode());
      System.debug('response body**'+str); 
      }
    }
    public class JsonAttachmentContent {

	public Integer id;
	public String self;
	public String filename;
	public String created;
	public Integer size;
	public String mimeType;
	public String content;
	public String thumbnail;
    }
   
 }