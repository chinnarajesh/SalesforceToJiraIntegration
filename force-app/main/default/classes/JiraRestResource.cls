@RestResource(urlMapping='/restresourcecreateIssue/*')
 global with sharing class JiraRestResource {
 
    @HttpPost
  global  Static string createIssue()
 {
    RestRequest req = RestContext.request;
    RestResponse res = RestContext.response; 
    String requestBody = req.requestBody.toString();
      requestBody= requestBody.replace('\r\n','' );
    String requestjson= '['+requestBody+']';
     System.debug('jiradata'+requestjson);
     
              List<JsonWrapper> newlist = new List<JsonWrapper>();
              newlist=(List<JsonWrapper>)System.JSON.deserialize(requestjson,List<JsonWrapper>.class);
              System.debug('##'+newlist);
              System.debug('@@'+req.requestBody);
     
          List<InterCummunicationRecord__c> interlist = new List<InterCummunicationRecord__c>();
    Set<String> issueKeySet = new Set<String>();
    for(JsonWrapper jr: newlist){
      issueKeySet.add(jr.Issue.key);
    }
    System.debug('issueKeySet@@'+issueKeySet);
    Map<string,InterCummunicationRecord__c> interMap = new Map<string,InterCummunicationRecord__c>();
    for(InterCummunicationRecord__c interRecord : [select id,name,IssueKey__c,CommentId__c from InterCummunicationRecord__c where IssueKey__c =: issueKeySet]){
      interMap.put(interRecord.IssueKey__c,interRecord);
    }
    Map<string,string> paramsmap =req.params;
                System.debug('params'+paramsmap);
                String commentId = req.params.get('CommentId');
                String IssueKey = req.params.get('IssueKey');
                String DeleteIssue = req.params.get('IssueKey');
                System.debug('##'+commentId);
    System.debug('interMap##'+commentId);
    System.debug('IssueKey!!!'+IssueKey);
    System.debug('deleteissue***'+DeleteIssue);
    for(JsonWrapper jw:newlist){
        //System.debug('event##'+jw.Issue.Fields.customfield_10058);

         //////////////    added new logics ////////////////
         if(IssueKey !='IssueDelete'){
              InterCummunicationRecord__c interobj = new InterCummunicationRecord__c();
              if(interMap.containsKey(jw.Issue.key)){
                system.debug('update');
                interobj = new InterCummunicationRecord__c( 
                  Type__c='Inbound',
                  Operation__c='Update',
                  InterRecordType__c='Case',
                  IssueKey__c=jw.Issue.key,
                  Body__c=string.valueOf(requestjson));
                  interlist.add (interobj);
              }
              else{
                System.debug('Insert');
                interobj = new InterCummunicationRecord__c( 
                  Type__c='Inbound',
                  Operation__c='Create',
                  InterRecordType__c='Case',
                  IssueKey__c=jw.Issue.key,
                  Body__c=string.valueOf(requestjson));
                  interlist.add (interobj);
              }
          }
          if(IssueKey =='IssueDelete'){
            InterCummunicationRecord__c interobj =new InterCummunicationRecord__c(
                     Type__c='Inbound',
                     Operation__c='Delete',
                     InterRecordType__c='Case',
                     Body__c=string.valueOf(requestjson));
                     interlist.add(interobj);
          }
          if(commentId != null){
            InterCummunicationRecord__c interobj2 = new InterCummunicationRecord__c();
            if(interMap.containsKey(commentId)){
              interobj2 = new InterCummunicationRecord__c(
              Type__c='Inbound',
              Operation__c='Create',
              InterRecordType__c='CaseComment',
              IssueKey__c=jw.Issue.key,
              //CommentId__c=jw.Comment.id,
              Body__c=string.valueOf(requestjson));
              interlist.add (interobj2);
            }
            else {
              interobj2 = new InterCummunicationRecord__c(
              Type__c='Inbound',
              Operation__c='Create',
              InterRecordType__c='CaseComment',
              IssueKey__c=jw.Issue.key,
              //CommentId__c=jw.Comment.id,
              Body__c=string.valueOf(requestjson));
              interlist.add (interobj2);
            }
          }
             

        //////////////////////////////////
    // if(jw.webhookEvent=='user_created'){
      // List<JsonWrapper> userList = new List<JsonWrapper>();
      // userList =(List<JsonWrapper>)System.JSON.deserialize(requestjson,List<JsonWrapper>.class);
    //   for(JsonWrapper ju:userList){
    //       System.debug('Accountid##'+ju.User.accountId);
    //       if(ju.user.active==true){
          //  InterCummunicationRecord__c interobj = new InterCummunicationRecord__c( 
          //  Type__c='Inbound',
          //  Operation__c='Create',
          //  InterRecordType__c='User',
          //  //AccountId__c=ju.User.accountId,
          //  Body__c=string.valueOf(requestjson));
          //  interlist.add (interobj);
    //       }
    //     }
    //    }
    //   if(jw.webhookEvent==null){
    //       //System.debug('Accountid##'+jw.user.accountId);
    //       List<jsonparse> deletenewlist = new List<jsonparse>();
    //       deletenewlist=(List<jsonparse>)System.JSON.deserialize(requestjson,List<jsonparse>.class);
    //       for(jsonparse de:deletenewlist){
    //       InterCummunicationRecord__c interobj = new InterCummunicationRecord__c( 
    //       Type__c='Inbound',
    //       Operation__c='Delete',
    //       InterRecordType__c='User',
    //       AccountId__c=de.accountId,
    //       Body__c=string.valueOf(requestjson));
    //       interlist.add (interobj);
    //       }
    //    }
    //    if(jw.webhookEvent=='user_updated'){
    //     List<JsonWrapper> userList = new List<JsonWrapper>();
    //     userList =(List<JsonWrapper>)System.JSON.deserialize(requestjson,List<JsonWrapper>.class);
    //     for(JsonWrapper ju:userList){
    //      InterCummunicationRecord__c interobj = new InterCummunicationRecord__c( 
    //       Type__c='Inbound',
    //       Operation__c='Update',
    //       InterRecordType__c='User',
    //       AccountId__c=ju.User.accountId,
    //       Body__c=string.valueOf(requestjson));
    //       interlist.add (interobj);
    //     }
    //   }
    //  if(jw.Issue.Fields.customfield_10058==null){
    //    for(case inttlist :[select id,Jira_Key__c from Case where Jira_Key__c =: jw.Issue.key]){
    //     jiraKey.add(inttlist.Jira_Key__c);
    //    }
    //    System.debug('jiraKey***'+jiraKey);
    //        InterCummunicationRecord__c interobj = new InterCummunicationRecord__c( 
    //         Type__c='Inbound',
    //         Operation__c='Create',
    //         InterRecordType__c='Case',
    //         Body__c=string.valueOf(requestjson));
    //         interlist.add (interobj);
    //       }
    // if(jw.webhookEvent=='jira:issue_updated'){
      
    //        InterCummunicationRecord__c interobj =new InterCummunicationRecord__c(
    //        Type__c='Inbound',
    //        Operation__c='Update',
    //        InterRecordType__c='Case',
    //        Body__c=string.valueOf(requestjson));
    //        interlist.add(interobj);
    //        }
    //  /*if(jw.webhookEvent=='jira:issue_deleted'){
    //        InterCummunicationRecord__c interobj =new InterCummunicationRecord__c(
    //        Type__c='Inbound',
    //        Operation__c='Delete',
    //        InterRecordType__c='Case',
    //        Body__c=string.valueOf(requestjson));
    //        interlist.add(interobj);
    //     }*/
    // if(jw.webhookEvent=='comment_created'){
    //        InterCummunicationRecord__c interobj = new InterCummunicationRecord__c(
    //        Type__c='Inbound',
    //        Operation__c='Create',
    //        InterRecordType__c='CaseComment',
    //        Body__c=string.valueOf(requestjson));
    //        interlist.add (interobj);
    //      }
    // if(jw.webhookEvent=='comment_updated' ){
    //        InterCummunicationRecord__c interobj = new InterCummunicationRecord__c(
    //        Type__c='Inbound',
    //        Operation__c='Create',
    //        InterRecordType__c='CaseComment',
    //        Body__c=string.valueOf(requestjson));
    //        interlist.add (interobj);
    //      }
        
    // if(jw.webhookEvent=='comment_deleted'){
    //      InterCummunicationRecord__c interobj = new InterCummunicationRecord__c(
    //       Type__c='Inbound',
    //       Operation__c='Delete',
    //       InterRecordType__c='CaseComment',
    //       Body__c=string.valueOf(requestjson));
    //       interlist.add (interobj);
    //   }
    // if(jw.webhookEvent=='attachment_created'){
    //            Map<string,string> paramsmap =req.params;
    //            System.debug('params'+paramsmap);
    //            String issuekey = req.params.get('issuekey');
    //            System.debug('##'+issuekey);
    //      List<JsonWrapper> jsonAttachList = new List<JsonWrapper>();
    //      jsonAttachList =(List<JsonWrapper>)System.JSON.deserialize(requestjson,List<JsonWrapper>.class);
     
    //        System.debug('jasonformat'+jsonAttachList);
             
    //  for(JsonWrapper js:jsonAttachList){
         
    //      Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];
    //        System.debug('jiradata'+jiraCreds);
    //     HttpRequest request = new HttpRequest();
    //     HttpResponse response = new HttpResponse();
    //     Http http = new Http();
    //     request.setMethod('GET');
    //     Blob headerValue = Blob.valueOf(jiraCreds.Jira_UserName__c+':'+jiraCreds.Jira_API_Token__c);
    //     String authorizationHeader = 'Basic '+EncodingUtil.base64Encode(headerValue);
           
    //     System.debug('authheader'+authorizationHeader);
    //     request.setHeader('Authorization', authorizationHeader);
    //     //request.setHeader('Content-Type','application/json');
    //     request.setHeader('Accept','application/json');
    //     //String endpointUrl = jiraCreds.Jira_URL__c+'/rest/api/2/attachment/'+js.Attachment.id+js.Attachment.filename;
    //     request.setCompressed(true);

    //     String endpointUrl = js.Attachment.content;
    //     System.debug('@@'+js.Attachment.content);
  
    //     request.setEndpoint(endpointUrl);
    //     response = http.send(request);
        
    //    System.debug('Response--->>'+response.getstatusCode());
    //    System.debug('response##'+response.getBody());
    //    System.debug('blobdata'+response.getBodyAsBlob());
         
    //      string blobData =string.valueOf(response.getBodyAsBlob());
    //      System.debug('blobData1'+blobData);
    //        InterCummunicationRecord__c interobj = new InterCummunicationRecord__c(
    //        IssueKey__c=issuekey,
    //        Type__c='Inbound',
    //        Operation__c='Create',
    //        InterRecordType__c='AddAttachment',
    //        Body__c=requestjson,
    //        Blob_data__c=blobData);
    //        interlist.add (interobj);
    //       }
    //   }
    // if(jw.webhookEvent =='attachment_deleted'){
    //           Map<string,string> paramsmap =req.params;
    //           System.debug('params'+paramsmap);
    //           String issuekey = req.params.get('issuekey');
    //           System.debug('##'+issuekey);
    //           InterCummunicationRecord__c interobj = new InterCummunicationRecord__c(
    //             IssueKey__c=issuekey,
    //             Type__c='Inbound',
    //             Operation__c='Delete',
    //             InterRecordType__c='AddAttachment',
    //             Body__c=requestjson);
    //             interlist.add(interobj);    
    //       }
    
      }
      if(interlist.size()>0){
         upsert interlist;
     }
      System.debug('interlist'+interlist);
      return 'success';    
    }
     Public class jsonparse{
         public string webhookEvent{set;get;}
         public string customfield_10058{set;get;}
         public string accountId{set;get;}
     }
}