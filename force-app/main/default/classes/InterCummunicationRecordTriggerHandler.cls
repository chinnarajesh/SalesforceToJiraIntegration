public class InterCummunicationRecordTriggerHandler extends TriggerHandler  {
    
    public InterCummunicationRecordTriggerHandler(){
        
    }

    public override void afterInsert(){

        Map<ID,InterCummunicationRecord__c> newMap=(Map<ID,InterCummunicationRecord__c>)Trigger.newMap;
        list<InterCummunicationRecord__c> newRecords=(List<InterCummunicationRecord__c>)Trigger.New;
                   List<jsonParser> listproject= new List<jsonParser>();
                
          List<case> caselist = new List<case>();
       List<case> deletecaseList = new List<case>();
       List<CaseComment> newListcaseComment = new List<CaseComment>();
       List<ContentDocumentLink> deleteContentList = new List<ContentDocumentLink>();
       List<ITSM_User__c> deleteUserList = new List<ITSM_User__c>();
       List<ITSM_User__c> itsmUserList = new List<ITSM_User__c>();
        Set<id> interId = new Set<id>();
        set<id> interCommentId = new Set<id>();
        set<id> interAttachmentId = new set<id>();
        Set<id> AttachmentsetId = new Set<id>();
        Set<id> interuserId = new Set<id>();
        for(InterCummunicationRecord__c ic:newRecords){
            Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];
            user userobj =[select id,name from user where name='jaxitsm Site Guest User'];

                String key;
                String endpoint;
                String Setbody;
             for(case caseRecord :[select id,Subject,Description,ProjectKey__c,Priority,Jira_Key__c  from case where id =: ic.Case_Comment_PerentId__c]){
                  key=caseRecord.Jira_Key__c;
                }
            if(ic.Type__c=='Outbound' && ic.Operation__c=='Create' && ic.InterRecordType__c=='AddAttachment'){

                    //interAttachmentId.add(ic.id);
                    //key=caseRecord.Jira_Key__c;
                    endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/issue/'+key+'/attachments';

                JiraRestApiCalloutBase.addAttachment(ic.InterRecordType__c,ic.ContentversionId__c,ic.Operation__c,'POST', endpoint,key,ic.Id);
                }

            if(ic.InterRecordType__c=='CaseComment' && ic.Type__c=='Outbound' && ic.Operation__c=='Create' && ic.LastModifiedById != userobj.id){
                      System.debug('caseComment post');
                     //case caseRecord =[select id,Subject,Description,ProjectKey__c,Priority,Jira_Key__c  from case where id =: ic.Case_Comment_PerentId__c];
                       //key =caseRecord.Jira_Key__c;
                       endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/issue/'+key+'/comment';
                       Setbody ='{"body":"'+ic.Body__c+'"}';
                if(System.isFuture()==false){ 
                JiraRestApiCalloutBase.postCallOutMethod(ic.InterRecordType__c,ic.Operation__c,'POST', endpoint, Setbody,ic.Id);
                }
                     //interCommentId.add(ic.id);
                }
            if(ic.Type__c=='Outbound' && ic.InterRecordType__c=='Case' && ic.Operation__c=='Create' && ic.LastModifiedById != userobj.id){

                case caseRecord1 =[select id,Subject,Description,ProjectKey__c,Priority  from case where id =: ic.Externalid__c];

                 String Priorityvalue ;
                if(caseRecord1.Priority=='High'){
                    Priorityvalue='2';
                }
                else if(caseRecord1.Priority=='Medium'){
                    Priorityvalue='3';
                }
                else if(caseRecord1.Priority=='Low'){
                    Priorityvalue='4';
                 }
                 endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/issue/';
                 Setbody = ('{ "fields": { "project": { "key": "'+caseRecord1.ProjectKey__c+'"},"issuetype": {"name": "Task"},"summary": "'+caseRecord1.Subject+'","description": "'+caseRecord1.Description+'","priority": { "id": "'+Priorityvalue+'" } } }');               
                JiraRestApiCalloutBase.postCallOutMethod( ic.InterRecordType__c,ic.Operation__c,'POST', endpoint, Setbody,ic.Externalid__c);
                  //interId.add(ic.Id);
            }
            if(ic.Type__c=='Outbound' && ic.InterRecordType__c=='User' && ic.Operation__c=='Create'){

                 System.debug('userSync'+ic.InterRecordType__c);
                ITSM_User__c user=[select id,name,User_Name__c,User_Email__c from ITSM_User__c where id =: ic.Externalid__c];
                 endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/user/';
                 Setbody ='{"emailAddress":"'+user.User_Email__c+'"}';
                 JiraRestApiCalloutBase.postCallOutMethod( ic.InterRecordType__c,ic.Operation__c,'POST', endpoint, Setbody,ic.Externalid__c);
                  //interuserId.add(ic.id);
               }
        /******************* Creating  Users Jira to salesforce *******************/
            List<JsonWrapper> userList = new List<JsonWrapper>();
            if(ic.InterRecordType__c =='User'  && ic.Type__c =='Inbound' && ic.Operation__c =='Create'){
                userList =(List<JsonWrapper>)System.JSON.deserialize(ic.Body__c,List<JsonWrapper>.class);
            
            Set<id> itsmUserId = new Set<id>();            
            Map<string,InterCummunicationRecord__c> interMap = new Map<string,InterCummunicationRecord__c>();
            for(InterCummunicationRecord__c newInter :[select id,name,AccountId__c from InterCummunicationRecord__c where id !=: ic.id and AccountId__c !=null]){
                interMap.put(newInter.AccountId__c,newInter);
            }
            Map<string,ITSM_User__c> itsmUserMap = new Map<string,ITSM_User__c>();
            for(ITSM_User__c user:[select id,name,Jira_AccountId__c from ITSM_User__c where Jira_AccountId__c != null]){
                  itsmUserMap.put(user.Jira_AccountId__c,user);
               }
            System.debug('interMap##'+interMap);
            for(JsonWrapper ju:userList){
            
                ITSM_User__c newUser = new ITSM_User__c();
            if(ju.user.active==true){
             if(!itsmUserMap.containsKey(ju.user.accountId) || !interMap.containsKey(ju.user.accountId)){
                System.debug('newUser'+ju.user.displayName);
                newuser.User_Name__c=ju.user.displayName;
                newUser.Jira_AccountId__c=ju.user.accountId;
                if(ju.user.active==true){
                    newUser.Active__c ='yes';
                }
                if(ju.user.active==false){
                    newUser.Active__c ='No';
                }
              }
            }
                itsmUserList.add(newUser);
                System.debug('itsmUserList'+itsmUserList);
            }
          }
          /********************** Update User Jira to Salesforce **************************/
            List<JsonWrapper> userUpdateList = new List<JsonWrapper>();
            if(ic.InterRecordType__c =='User'  && ic.Type__c =='Inbound' && ic.Operation__c =='Update'){
                userUpdateList =(List<JsonWrapper>)System.JSON.deserialize(ic.Body__c,List<JsonWrapper>.class);
               
                Map<string,ITSM_User__c> itsmUserMap = new Map<string,ITSM_User__c>();
                for(ITSM_User__c user:[select id,name,Jira_AccountId__c from ITSM_User__c where Jira_AccountId__c != null]){
                      itsmUserMap.put(user.Jira_AccountId__c,user);
                   }
           for(JsonWrapper juu:userUpdateList){
                 ITSM_User__c newUser = itsmUserMap.containsKey(juu.user.accountId)?itsmUserMap.get(juu.user.accountId): new ITSM_User__c();
                 if(newUser.Jira_AccountId__c == null){
                 newuser.User_Name__c=juu.user.displayName;
                 }
                 newUser.Jira_AccountId__c=juu.user.accountId;  
                 if(juu.user.active==true){
                  newUser.Active__c ='yes';
                  }
                if(juu.user.active==false){
                 newUser.Active__c ='No';
                  }
                 itsmUserList.add(newUser);
                 System.debug('itsmUserList'+itsmUserList);
               }
            }
           /******************* Delete the User jira to salesforce *****************/
           if(ic.InterRecordType__c =='User'  && ic.Type__c =='Inbound' && ic.Operation__c =='Delete'){
              
           List<ITSM_User__c> itsmdeleteList = [select id,name from ITSM_User__c where Jira_AccountId__c =: ic.AccountId__c and Jira_AccountId__c !=null];
            for(ITSM_User__c it :itsmdeleteList){
                deleteUserList.add(it);
            }
            System.debug('deleteUserList'+deleteUserList);
           }
          /************************ Creating Attachments *****************************/
    //                List<JsonWrapper> jsonAttachlists = new List<JsonWrapper>();
    //          if(ic.Type__c=='Inbound' && ic.InterRecordType__c=='AddAttachment' && ic.Operation__c=='Create'){
    //        jsonAttachlists =(List<JsonWrapper>)System.JSON.deserialize(ic.Body__c,List<JsonWrapper>.class);
                 
    //    List<ContentDocumentLink> ContentDocumentLinklist = new List<ContentDocumentLink>();
    //    List<InterCummunicationRecord__c> interLists = new List<InterCummunicationRecord__c>();
    //     InterCummunicationRecord__c inteobj=[select id,IssueKey__c,Body__c,Blob_data__c from InterCummunicationRecord__c where Id =: ic.id];
    //     Blob blobData =blob.valueOf(inteobj.Blob_data__c);
    //       List<ContentVersion> contList =[select id,AttachmentId__c from ContentVersion];
    //       System.debug('contList##'+contList);
    //     for(JsonWrapper jw:jsonAttachlists){
    //         System.debug('Attachmentid##'+jw.Attachment.id);
    //         Map<String,InterCummunicationRecord__c> newInterMap = new Map<String,InterCummunicationRecord__c>();
    //              for(InterCummunicationRecord__c intobj:[select id,AttachmentId__c from  InterCummunicationRecord__c where AttachmentId__c =: jw.Attachment.id and Type__c='Outbound' and Operation__c='Create' and InterRecordType__c='AddAttachment']){
    //                  newInterMap.put(intobj.AttachmentId__c,intobj);
    //              }
    //              System.debug('newInterMap'+newInterMap);
    //      if(!newInterMap.containsKey(jw.Attachment.id)){
    //     ContentVersion cntVerson = new ContentVersion(
    //              VersionData =blobData,
    //              Title =jw.Attachment.filename,
    //              PathOnClient=jw.Attachment.filename,
    //              IsMajorVersion=true 
    //               );  
    //             insert cntVerson;
    //     system.debug('cntVerson### ' + cntVerson);
    //       //List<case> caselists=[select id,Jira_Key__c from case where Jira_Key__c =: inteobj.IssueKey__c];
            
    //     for(case caseobj:[select id,Jira_Key__c from case where Jira_Key__c =: inteobj.IssueKey__c]){
    //     ContentDocumentLink contDocmnt = new ContentDocumentLink();
    //     contDocmnt.ContentDocumentId = [SELECT Id, ContentDocumentId FROM ContentVersion WHERE Id =: cntVerson.Id].ContentDocumentId;
    //     contDocmnt.LinkedEntityId = caseobj.id;
    //     contDocmnt.ShareType='V';
    //     contDocmnt.Visibility='AllUsers';
    //     ContentDocumentLinklist.add(contDocmnt);  
    //      }
    //       //List<InterCummunicationRecord__c> inteobjList=[select id,IssueKey__c,Body__c,Blob_data__c from InterCummunicationRecord__c where Id =: ic.id];
    //         for(InterCummunicationRecord__c inter:[select id,IssueKey__c,Body__c,Blob_data__c from InterCummunicationRecord__c where Id =: ic.id]){
    //             inter.ContentversionId__c=cntVerson.id;
    //             inter.AttachmentId__c=jw.Attachment.id;
    //             System.debug('Attchid'+inter.AttachmentId__c);
    //             interLists.add(inter);
    //         }
    //        if(ContentDocumentLinklist.size()>0){
    //            insert ContentDocumentLinklist;
    //             }
    //         if(interLists.size()>0){
    //             update interLists;
    //         }
    //          }
    //     }
    //       }
    //         System.debug('interId'+ic.id);
    //         System.debug('AttachmentsetId'+AttachmentsetId);
        /************************ Delete Attachments jira to salesforce *********************/
        // List<JsonWrapper>  deleteAttachmentList = new List<JsonWrapper>();
        //  if(ic.Type__c=='Inbound' && ic.InterRecordType__c=='AddAttachment' && ic.Operation__c=='Delete'){
        //     deleteAttachmentList =(List<JsonWrapper>)System.JSON.deserialize(ic.Body__c,List<JsonWrapper>.class);
        //     String AttachId;
        //     Set<string> attachmentKey = new Set<string>();
        //     for(JsonWrapper jd:deleteAttachmentList){
        //         AttachId=jd.attachment.id;
        //     }
        //   System.debug('AttachId##'+AttachId);
        //   List<InterCummunicationRecord__c> internewList =[select id,name,ContentversionId__c,IssueKey__c from InterCummunicationRecord__c where AttachmentId__c =: AttachId and AttachmentId__c !=null];
        //   System.debug('internewList'+internewList);
        //   Set<id> contentversionId = new Set<id>();
        //   Set<string> newissuekey = new Set<string>();
        //   String attachissuekey;
        //   for(InterCummunicationRecord__c intdelete:internewList){
        //     contentversionId.add(intdelete.ContentversionId__c);
        //     attachissuekey=intdelete.IssueKey__c;
        //      }
        //   system.debug('attachissuekey##'+attachissuekey);
        //   List<case> caseobj2=[select id from case where Jira_Key__c =: attachissuekey];
        //   set<id> caseid2 = new Set<id>();
        //   for(case ce:caseobj2){
        //     caseid2.add(ce.id);
        //     }
        //   System.debug('caseid2##'+caseid2);
        //   List<ContentVersion> contentnewList =[select id,ContentDocumentId from ContentVersion where id =: contentversionId];
        //   Set<id> documentId = new Set<id>();
        //   for(ContentVersion newcontent:contentnewList){
        //     documentId.add(newcontent.ContentDocumentId);
        //     }
        //   System.debug('documentId##'+documentId);
        //   List<ContentDocumentLink> cdlink=[select ContentDocumentId,LinkedEntityId from ContentDocumentLink where LinkedEntityId IN: caseid2 and ContentDocumentId =: documentId];
        //   System.debug('cdlink##'+cdlink);
        //   for(ContentDocumentLink duc:cdlink){
        //   deleteContentList.add(duc);
        //   }
        //   System.debug('deleteContentList'+deleteContentList);
        // }
        /************************ Create Cases Jira to Salesforce ***************************/
          List<JsonWrapper> jsonlist = new List<JsonWrapper>();
            if(ic.Type__c=='Inbound' && ic.Operation__c=='Create' && ic.InterRecordType__c=='Case'){
                System.debug('update the case record');
               jsonlist =(List<JsonWrapper>)System.JSON.deserialize(ic.Body__c,List<JsonWrapper>.class);
            
            System.debug('jsonlist1'+jsonlist);
            Set<string> projectname = new Set<string>();
            Set<string> issuekey = new Set<string>();

            for(JsonWrapper js:jsonlist){
               projectname.add(js.Issue.Fields.Project.name);
                issuekey.add(js.Issue.key);
            }
            System.debug('projectname'+projectname);
            Map<string,ITSM_Project__c> projectmap = new Map<string,ITSM_Project__c>();
            for(ITSM_Project__c obj:[select id,name from ITSM_Project__c where name =: projectname]){
                 projectmap.put(obj.name,obj);                
            }
            System.debug('projectdata'+projectmap);
            Map<string,case> newmapcase = new Map<string,case>();
            for(case cse:[select id,Jira_Key__c from case where Jira_Key__c =: issuekey]){
                newmapcase.put(cse.Jira_Key__c,cse);
            }
            System.debug('newmapcase'+newmapcase);
            for(JsonWrapper js:jsonlist){
                CheckRecursive.firstRun=false;
                case caseobj =newmapcase.containsKey(js.Issue.key)?newmapcase.get(js.Issue.key):new case();
                caseobj.Jira_Key__c=js.Issue.key;
                caseobj.Externalid__c=string.valueOf(js.Issue.id);
                caseobj.Subject=string.valueOf(js.Issue.Fields.summary);
                caseobj.Description=string.valueOf(js.Issue.Fields.description);
                caseobj.Priority=js.Issue.Fields.priority.name;
                if(projectmap.containsKey(js.Issue.Fields.Project.name)){
                caseobj.Project__c=projectmap.get(js.Issue.Fields.Project.name).id;
                }
                caselist.add(caseobj);
            }
         
        }
     /****************************Case delete in salesforce *******************************/
           List<JsonWrapper> jsonissuedelete = new List<JsonWrapper>();
            if(ic.Type__c=='Inbound' && ic.Operation__c=='Delete' && ic.InterRecordType__c=='Case'){
             jsonissuedelete =(List<JsonWrapper>)System.JSON.deserialize(ic.Body__c,List<JsonWrapper>.class);
            
            System.debug('deletedata'+jsonissuedelete);
            Set<string> deleteIssueKey = new Set<string>();
            for(JsonWrapper js:jsonissuedelete){
                deleteIssueKey.add(js.Issue.key);
            }
            System.debug('deteleIssue'+deleteIssueKey);
            List<case> caseObjList=[select id,Jira_Key__c from case where Jira_Key__c =: deleteIssueKey];
            for(case ce:caseObjList){
               deletecaseList.add(ce);
            }
            System.debug('casedata'+caseObjList);
        } 
    //  /************************** Delete the case Commets jira to salesforce  ********************/
    //          List<JsonWrapper> deleteCommetList = new List<JsonWrapper>();
    //      if(ic.Type__c=='Inbound' && ic.Operation__c=='Delete' && ic.InterRecordType__c =='CaseComment'){
    //             deleteCommetList =(List<JsonWrapper>)System.JSON.deserialize(ic.Body__c,List<JsonWrapper>.class);
           
    //        Set<string> deleteCommentIssueKey = new Set<String>();
    //        Set<string> deleteCommentId = new Set<String>();
    //        for(JsonWrapper jd:deleteCommetList){
    //         deleteCommentId.add(jd.comment.id);
    //        }
    //        Set<id> caseCommetedeleteId = new Set<id>();
    //        List<InterCummunicationRecord__c> inteCommentList =[select id,CaseCommentId__c from InterCummunicationRecord__c where CommentId__c =: deleteCommentId];
    //      for(InterCummunicationRecord__c intdelete :inteCommentList){
    //         caseCommetedeleteId.add(intdelete.CaseCommentId__c);
    //        }
    //      List<CaseComment> commentList2 =[select id,CommentBody from CaseComment where id =: caseCommetedeleteId];
    //      for(CaseComment ce:commentList2){
    //         newListcaseComment.add(ce);
    //        }
    //     }
     /*********************** Creating the CaseComments Jira to Salesforce ******************************/       
                   List<JsonWrapper> jsoncommentlist = new List<JsonWrapper>();
                  List<CaseComment> CaseCommentlist = new List<CaseComment>();
                   List<InterCummunicationRecord__c> newinterlist = new List<InterCummunicationRecord__c>();
            if(ic.Type__c=='Inbound' && ic.Operation__c=='Create' && ic.InterRecordType__c =='CaseComment' ){
                jsoncommentlist =(List<JsonWrapper>)System.JSON.deserialize(ic.Body__c,List<JsonWrapper>.class);
            
            System.debug('commentdata'+jsoncommentlist);
            Set<string> commentIssueKey = new Set<String>();
            Set<string> commentId = new Set<string>();
            for(JsonWrapper jw:jsoncommentlist){
                commentIssueKey.add(jw.Issue.key);
                commentId.add(string.valueOf(jw.comment.id));
            }
            System.debug('commentId##'+commentId);
            Map<string,case> commentcasemap = new Map<string,case>();
            for(case commentcase:[select id,Jira_Key__c from case where Jira_Key__c =: commentIssueKey]){
                commentcasemap.put(commentcase.Jira_Key__c, commentcase);
            }
            Set<id> interccId = new Set<id>();
            Map<string,InterCummunicationRecord__c> newinterMap = new Map<string,InterCummunicationRecord__c>();
            for(InterCummunicationRecord__c interobj:[select id,CommentId__c,CaseCommentId__c from InterCummunicationRecord__c where CommentId__c =: commentId]){
                newinterMap.put(string.valueOf(interobj.CommentId__c),interobj);
                 interccId.add(interobj.CaseCommentId__c);
            }
            System.debug('newinterMap##'+newinterMap);
            for(JsonWrapper jc:jsoncommentlist){
                CaseComment commentobj = new CaseComment();
                if(newinterMap.containsKey(string.valueOf(jc.comment.id))){
                List<CaseComment> commentList=[select id,CommentBody from CaseComment where Id IN:interccId];
                    System.debug('CommentList'+commentList);
                    for(CaseComment ccment:commentList){
                     ccment.CommentBody=jc.comment.body;	
                     CaseCommentlist.add(ccment);
                     System.debug('updatecomment'+ccment);
                    }
                    break;
                }
                else {
                    CheckRecursive.firstRun=false;
                    commentobj = new CaseComment();
                    commentobj.CommentBody=jc.comment.body;
                    if(commentcasemap.containsKey(jc.Issue.key)){
                    commentobj.ParentId=commentcasemap.get(jc.Issue.key).id;
                     }
                     insert commentobj;

                    System.debug('commentobj'+commentobj);
                     List<InterCummunicationRecord__c> interlist =[select id,name from InterCummunicationRecord__c where id =: ic.id and Type__c='Inbound' and Operation__c='Create' and InterRecordType__c='CaseComment'];
                System.debug('interList'+interlist);
                    for(InterCummunicationRecord__c inobj:interlist){
                    inobj.CommentId__c=string.valueOf(jc.comment.id);
                    inobj.CaseCommentId__c=commentobj.id;
                    //inobj.IssueKey__c=jc.Issue.key;
                    inobj.Case_Comment_PerentId__c=commentobj.ParentId;
                    newinterlist.add(inobj);
                    System.debug('updateobj'+inobj);
                }
                }
                // for(CaseComment caselist2 :CaseCommentlist){
                //     List<InterCummunicationRecord__c> interlist =[select id,name from InterCummunicationRecord__c where id =: ic.id and Type__c='Inbound' and Operation__c='Create' and InterRecordType__c='CaseComment'];
                //     System.debug('interList'+interlist);
                //         for(InterCummunicationRecord__c inobj:interlist){
                //         inobj.CommentId__c=jc.issue.fields.comment.body;
                //         inobj.CaseCommentId__c=caselist2.id;
                //         //inobj.IssueKey__c=jc.Issue.key;
                //         inobj.Case_Comment_PerentId__c=caselist2.ParentId;
                //         newinterlist.add(inobj);
                //         System.debug('updateobj'+inobj);
                //     }
                // }
            }
          
        }
            if(CaseCommentlist.size()>0){
                upsert CaseCommentlist;
            }

            System.debug('CaseCommentlist'+CaseCommentlist);
            if(newinterlist.size()>0){
                update newinterlist;
            }
        /******************* updataing the case record with jira issue Fields*******************************/
            
            List<JsonWrapper> jsondata = new List<JsonWrapper>();
        
            if(ic.Type__c=='Inbound' && ic.Operation__c=='Update' && ic.InterRecordType__c=='Case'){
            jsondata =(List<JsonWrapper>)System.JSON.deserialize(ic.Body__c,List<JsonWrapper>.class);
            
            Set<String> jirakey = new Set<String>();
            Set<string> jiraname = new Set<string>();
            for(JsonWrapper jb:jsondata){
              jiraname.add(jb.Issue.Fields.Project.name);
                jirakey.add(jb.Issue.key);
            }
            System.debug('issuekeyUpdate'+jirakey);
            Map<String,case> casemap = new Map<String,case>();
            for(case cs:[select id,Jira_Key__c,Project__r.id,Project__c from case where Jira_Key__c IN: jirakey]){
                casemap.put(cs.Jira_Key__c,cs);
            }
              System.debug('mapdata'+casemap);
             
            for(JsonWrapper jn:jsondata){
                //if(jn.webhookEvent!='jira:issue_deleted'){
                case caseobj =casemap.containsKey(jn.Issue.key)?casemap.get(jn.Issue.key):new case();
                caseobj.Jira_Key__c=jn.Issue.key;
                caseobj.Externalid__c=string.valueOf(jn.Issue.id);
                caseobj.Subject=jn.Issue.Fields.summary;
                caseobj.Description=string.valueOf(jn.Issue.Fields.description);
                if(casemap.containsKey(jn.Issue.Fields.Project.name)){
                caseobj.Project__c=casemap.get(jn.Issue.Fields.Project.name).Project__c;
                }
                caselist.add(caseobj);
               // }
            }
        }
           System.debug('jsondata'+jsondata);
        }
        if(deletecaseList.size()>0){
            delete deletecaseList;
        }
        if(itsmUserList.size()>0){
           upsert itsmUserList;
        }
        if(newListcaseComment.size()>0){
          delete newListcaseComment;
         }
        if(caselist.size()>0){
            upsert caselist;
        }
        if(deleteContentList.size()>0){
           delete deleteContentList;
        }
        if(deleteUserList.size()>0){
           delete deleteUserList;
        }
        System.debug('caselist'+caselist);
       /*
        if(interCommentId.size()>0){ 
         JiraRestApiclass.addComments(interCommentId);
         }
        if(interAttachmentId.size()>0){
            JiraRestApiclass.addAttachments(interAttachmentId);
          }
           if(interuserId.size()>0){
            JiraRestApiclass.createUser(interuserId);
            if(interId.size()>0){
            JiraRestApiclass.syncIssues(interId);
           }
        }
        */
        
    } 
   
    public override void afterUpdate(){
          list<InterCummunicationRecord__c> newlist=(List<InterCummunicationRecord__c>)Trigger.new;
          List<case> caselist = new List<case>();
        set<id> interSetid = new Set<id>();
        set<id> interCommentIdSet = new Set<id>();
            String Key;
            String endpoint;
            String Setbody;
        for(InterCummunicationRecord__c inter:newlist){
            Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];

                     user userobj =[select id,name from user where name='jaxitsm Site Guest User'];
               for(Case caseObj:[select id,Jira_Key__c from Case where id =:inter.Case_Comment_PerentId__c]){
                  key=caseObj.Jira_Key__c;
                  }
            if(inter.Type__c=='Outbound' && inter.Operation__c=='Update' && inter.InterRecordType__c=='Case' ){
                       System.debug('interId##'+inter.id);
                   case caseRecord =[select id,Subject,Description,ProjectKey__c,Priority,Jira_Key__c  from case where Jira_Key__c =: inter.IssueKey__c];
                        String Priorityvalue ;
                        String issueKey =caseRecord.Jira_Key__c;
                        system.debug('issueKey++'+issueKey);
                   if(caserecord.Priority=='High'){
                         Priorityvalue='2';
                       }
                   else if(caserecord.Priority=='Medium'){
                         Priorityvalue='3';
                       }
                   else if(caserecord.Priority=='Low'){
                         Priorityvalue='4';
                       }
                     endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/issue/'+issueKey;
                     Setbody = ('{"update": {"summary": [{"set": "'+caseRecord.Subject+'"}],"description":[{"set":"'+caseRecord.Description+'"}],"priority":[{"set":{ "id": "'+Priorityvalue+'" }}]}}');
                   if(System.isFuture()==false){ 
                    System.debug('duplicate test');
                    //passing the values in callout method  
                 JiraRestApiCalloutBase.postCallOutMethod( inter.InterRecordType__c,inter.Operation__c,'PUT', endpoint, Setbody,inter.Externalid__c);
                    }
                //interSetid.add(inter.id);
            }
            //case caseRecord =[select id,Subject,Description,ProjectKey__c,Priority,Jira_Key__c  from case where id =: inter.Case_Comment_PerentId__c];

            if(inter.Type__c=='Outbound' && inter.Operation__c=='Update' && inter.InterRecordType__c=='CaseComment' && inter.LastModifiedById != userobj.id){

                   System.debug('interId##'+inter.id);
                   //case caseRecord =[select id,Subject,Description,ProjectKey__c,Priority,Jira_Key__c  from case where id =: inter.Case_Comment_PerentId__c];
                      //key =caseRecord.Jira_Key__c;
                      endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/issue/'+key+'/comment/'+inter.CommentId__c;
                      Setbody ='{"body":"'+inter.Body__c+'"}';
                     //passing the values in callout method 
                  JiraRestApiCalloutBase.postCallOutMethod(inter.InterRecordType__c,inter.Operation__c,'PUT', endpoint, Setbody,inter.Id);
                    //interCommentIdSet.add(inter.id);
            }
            if(inter.Type__c=='Inbound' && inter.Operation__c=='Update' && inter.InterRecordType__c=='CaseComment' && inter.LastModifiedById != userobj.id){

                    System.debug('interId##'+inter.id);
                      //case caseRecord =[select id,Subject,Description,ProjectKey__c,Priority,Jira_Key__c  from case where id =: inter.Case_Comment_PerentId__c];
                      //Key =caseRecord.Jira_Key__c;
                      endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/issue/'+key+'/comment/'+inter.CommentId__c;
                      Setbody ='{"body":"'+inter.Body__c+'"}';
                      System.debug('endpointUrl**'+endpoint);
                     //passing the values in callout method    
                  JiraRestApiCalloutBase.postCallOutMethod(inter.InterRecordType__c,inter.Operation__c,'PUT', endpoint, Setbody,inter.Id);
                      //interCommentIdSet.add(inter.id);
            }

        //       /******************* updataing the case record with jira issue Fields*******************************/
            
        //       List<JsonWrapper> jsondata = new List<JsonWrapper>();
        
        //       if(inter.Type__c=='Inbound' && inter.Operation__c=='Update' && inter.InterRecordType__c=='Case'){
        //       jsondata =(List<JsonWrapper>)System.JSON.deserialize(inter.Body__c,List<JsonWrapper>.class);
              
        //       Set<String> jirakey = new Set<String>();
        //       Set<string> jiraname = new Set<string>();
        //       for(JsonWrapper jb:jsondata){
        //         jiraname.add(jb.Issue.Fields.Project.name);
        //           jirakey.add(jb.Issue.key);
        //       }
        //       System.debug('issuekeyUpdate'+jirakey);
        //       Map<String,case> casemap = new Map<String,case>();
        //       for(case cs:[select id,Jira_Key__c,Project__r.id,Project__c from case where Jira_Key__c IN: jirakey]){
        //           casemap.put(cs.Jira_Key__c,cs);
        //       }
        //         System.debug('mapdata'+casemap);
               
        //       for(JsonWrapper jn:jsondata){
        //           if(jn.webhookEvent!='jira:issue_deleted'){
        //           case caseobj =casemap.containsKey(jn.Issue.key)?casemap.get(jn.Issue.key):new case();
        //           caseobj.Jira_Key__c=jn.Issue.key;
        //           caseobj.Externalid__c=jn.Issue.id;
        //           caseobj.Subject=jn.Issue.Fields.summary;
        //           caseobj.Description=string.valueOf(jn.Issue.Fields.description);
        //           if(casemap.containsKey(jn.Issue.Fields.Project.name)){
        //           caseobj.Project__c=casemap.get(jn.Issue.Fields.Project.name).Project__c;
        //           }
        //           caselist.add(caseobj);
        //           }
        //       }
        //   }
          }
        //   if(caselist.size()>0){
        //    update caselist;
        //   }
         //if(System.isFuture()==false){ 
         //   JiraRestApiclass.updateIssues(interSetid);
         //}
         //if(System.isFuture()==false){ 
         //  JiraRestApiclass.updateComments(interCommentIdSet);
        // }
        
    }
}