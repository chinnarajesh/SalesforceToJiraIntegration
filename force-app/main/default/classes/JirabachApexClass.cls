global class JirabachApexClass implements Database.Batchable<sObject> ,Database.AllowsCallouts, Database.Stateful{
    global Database.QueryLocator start(Database.BatchableContext BC) {
        // collect the batches of records or objects to be passed to execute
        
        String query = 'Select id,Jira_API_Token__c,Jira_Password__c,Jira_URL__c,Jira_UserName__c from Jira_Object__c';
        return Database.getQueryLocator(query);
    }
    
    global void execute(Database.BatchableContext BC, List<Jira_Object__c> jiraList) {
       
        
        String JiraURL;
        String JiraUserName;
        String JiraApiToken;

        System.debug('new dataList');
        for(Jira_Object__c jira : jiraList)
        {        
            JiraURL=jira.Jira_URL__c;
            JiraUserName=jira.Jira_UserName__c;
            JiraApiToken=jira.Jira_API_Token__c;
            System.debug('JiraURL++++'+JiraURL);
        }

        HttpRequest req = new HttpRequest();
        HttpResponse res = new HttpResponse();
        Http http = new Http();

        Blob headerValue = Blob.valueOf(JiraUserName+':'+JiraApiToken);
        String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue);
           
        System.debug('authheader'+authorizationHeader);
        req.setHeader('Authorization', authorizationHeader);
        req.setHeader('Content-Type','application/json');
        
        String endpoint = JiraURL+'/rest/api/2/search/';
        req.setMethod('GET');
        req.setEndpoint(endpoint);
        res = http.send(req);
        String str=res.getBody();
        System.debug('response body**'+str);
        String requestjson= '['+str+']';
        System.debug('requestjson+++'+requestjson);
        
        List<BatchJsonWrapper> newlist = new List<BatchJsonWrapper>();
                  newlist=(List<BatchJsonWrapper>)System.JSON.deserialize(requestjson,List<BatchJsonWrapper>.class);
                  System.debug('##'+newlist);
                  //System.debug('@@'+req.requestBody);
        
    }   
    
    global void finish(Database.BatchableContext BC) {
        // execute any post-processing operations
  }
  
}