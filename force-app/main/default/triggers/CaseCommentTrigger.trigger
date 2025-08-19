trigger CaseCommentTrigger on CaseComment (after insert,after Update,after delete) {
    
     //Set<id> caseid = new Set<id>();
     Set<id> CommentIdSet = new Set<id>();
     List<casecommentWrapper> wrapperlist = new List<casecommentWrapper>();
     List<InterCummunicationRecord__c> newinterList = new List<InterCummunicationRecord__c>();
     string comentperentId ;
     string casecommetId ;
     if(CheckRecursive.firstRun ==true){
      
if(!Trigger.IsDelete){
    for(CaseComment commnetobj:Trigger.new){
        CommentIdSet.add(commnetobj.id);
        comentperentId=commnetobj.ParentId;
        casecommetId=commnetobj.id;
       }
       System.debug('CommentIdSet##'+CommentIdSet);
       System.debug('comentperentId##'+comentperentId);
        //for(case obj:[select id,Externalid__c from case ]){
        //    caseid.add(obj.Id);
        //}
        String commentBody ;
        for(CaseComment ccobj:[select id,CommentBody,ParentId from CaseComment where id =: CommentIdSet]){
            casecommentWrapper obj = new casecommentWrapper();
            obj.casecomment=ccobj.CommentBody;
            commentBody=ccobj.CommentBody;
            wrapperlist.add(obj);
        }
         System.debug('Wrapperlist'+wrapperlist);
         String jsonstr=JSON.serialize(wrapperlist); 
        //Set<id> commentid = new Set<id>();
        //for(CaseComment cccomment:[select id,CommentBody from CaseComment where Id =: commnetobj.id]){
        //    commentid.add(cccomment.id);
        //}
        //case caseobj=[select id,Jira_Key__c from case where id =: comentperentId];
        //String IssueCommentId ;
        //for(CaseComment comment:[select id from CaseComment ]){
        //    IssueCommentId=comment.id;
        // }
        // System.debug('IssueCommentId'+IssueCommentId);
        Map<string,InterCummunicationRecord__c> newinterMap = new Map<string,InterCummunicationRecord__c>();
        for(InterCummunicationRecord__c interobj:[select id,CaseCommentId__c from InterCummunicationRecord__c]){
            newinterMap.put(interobj.CaseCommentId__c,interobj);
         }
         System.debug('newinterMap##'+newinterMap);
               InterCummunicationRecord__c inter =new InterCummunicationRecord__c();
               if(newinterMap.containsKey(casecommetId)){
                // List<InterCummunicationRecord__c> interList =[select id,name from InterCummunicationRecord__c where CaseCommentId__c IN: CommentIdSet and CommentId__c !=null];
                //   for(InterCummunicationRecord__c intobj:interList){
                    inter = new InterCummunicationRecord__c();
                       inter.id=newinterMap.get(casecommetId).id;
                       inter.Body__c=commentBody;
                       inter.Operation__c='Update';
                       //inter.Type__c='Outbound';
                       inter.Case_Comment_PerentId__c=comentperentId;
                       inter.InterRecordType__c='CaseComment';
                       newinterList.add(inter);
                       System.debug('newinterList##'+newinterList);
                   }
             else{
                inter = new InterCummunicationRecord__c();
                inter.InterRecordType__c='CaseComment';
                inter.Type__c='Outbound';
                inter.Operation__c='Create';
                inter.CaseCommentId__c=casecommetId;
                inter.Case_Comment_PerentId__c=comentperentId;
                inter.Body__c=commentBody;
                //inter.IssueKey__c=caseobj.Jira_Key__c;
                newinterList.add(inter);
                System.debug('Interdata'+inter);
              }
      }
    }
    if(newinterList.size()>0){
        upsert newinterList;
    }
    String caseCommentPerentId;
    String IssueCommentId;
    String issuekey;
    if(Trigger.IsDelete){
        for(CaseComment cecomment:Trigger.old){
          List<CaseComment> casecommentList =[select id,CommentBody FROM CaseComment where isDeleted = true and id =: cecomment.id ALL ROWS];
           for(CaseComment ce:casecommentList){
            CommentIdSet.add(ce.id);
               
           system.debug('casecommentList'+casecommentList);
              
        for(InterCummunicationRecord__c inobj:[select id,Externalid__c,IssueKey__c,Case_Comment_PerentId__c,Body__c,CommentId__c from InterCummunicationRecord__c where CaseCommentId__c IN:CommentIdSet and CommentId__c !=null]){
            caseCommentPerentId=inobj.Case_Comment_PerentId__c;
            IssueCommentId=inobj.CommentId__c;
            }
        for(case obj:[select id,Jira_Key__c from Case where Id =: caseCommentPerentId]){
            issuekey=obj.Jira_Key__c;
           }
        Jira_Object__c jiraCreds = [Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c Limit 1];

        String endpoint = jiraCreds.Jira_URL__c+'/rest/api/2/issue/'+issuekey+'/comment/'+IssueCommentId;
        if(CommentIdSet.size()>0){
            //JiraRestApiclass.deleteCaseComment(CommentIdSet);
            JiraRestApiCalloutBase.postCallOutMethod('CaseComment','Delete','DELETE', endpoint, 'Setbody','948534');
          }
         }
      }
    }
   
    public class casecommentWrapper{
        public string casecomment{set;get;}
    }
}