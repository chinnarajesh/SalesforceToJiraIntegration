@isTest
global class MockcalloutsTestClass implements HttpCalloutMock{
  
    global HTTPResponse respond(HTTPRequest req) {
        String httpEndpoint = req.getEndpoint();
        String httpMethod = req.getMethod();
        
         string EndpointUrl4 ='https://rajeshjuturi.atlassian.net/rest/api/2/attachment/';
         string EndpointUrl ='https://rajeshjuturi.atlassian.net/rest/api/2/';
         string EndpointUrl2 ='https://rajeshjuturi.atlassian.net/rest/api/2/issue/';
         string EndpointUrl3 ='https://rajeshjuturi.atlassian.net/rest/api/2/user/';
         string EndpointUrl5 = 'https://rajeshjuturi.atlassian.net/rest/api/2/issue/key/Attachment/';
        if (httpMethod.equals('GET')){
            if(httpEndpoint.contains(EndpointUrl4)){
                return attachmentgetdata(req);
             }
             else if(httpEndpoint.contains(EndpointUrl)){
                 return mockProject(req);
             } 
         }
        if (httpMethod.equals('POST')){
            if(httpEndpoint.contains(EndpointUrl5)){
                return createAttachment(req);
              }
             else if(httpEndpoint.contains(EndpointUrl3)){
                return userresponse(req);
              }
            else if(httpEndpoint.contains(EndpointUrl2)){
                 return mockGetToken(req);
              }
             else if(httpEndpoint.contains(EndpointUrl)){
              return mockgetResponse(req);
              }    
        }
        if(httpMethod.equals('PUT')){
            if(httpEndpoint.contains(EndpointUrl2)){
                return mockGetToken(req);
           }
        }
        if(httpMethod.equals('DELETE')){
            if(httpEndpoint.contains(EndpointUrl2)){
                return mockGetToken(req);
            }
            else if(httpEndpoint.contains(EndpointUrl3)){
                return userresponse(req);
            }
            else if(httpEndpoint.contains(EndpointUrl4)){
                return attachmentgetdata(req);
             }
        }
         return null;
     }
      private static HTTPResponse mockGetToken(HTTPRequest req) {
        
        String jsonResponse = '{"id":"20924","key":"AM-23","self":"https://rajeshjuturi.atlassian.net/rest/api/2/issue/20924"}';
        HttpResponse res = new HttpResponse();
        res.setHeader('Content-Type', 'application/json');
        res.setBody(jsonResponse);
        res.setStatusCode(200);
        return res;
    }
     private static HTTPResponse mockProject (HTTPRequest req){
        String jsonResponse = '[{"self":"https://rajeshjuturi.atlassian.net/rest/api/2/project/10041","id":10041,"key":"LA"}]';
        HttpResponse res = new HttpResponse();
        res.setHeader('Content-Type', 'application/json');
        res.setBody(jsonResponse);
        res.setStatusCode(200);
        return res;
     }
     private static HTTPResponse mockgetResponse(HTTPRequest req) {
        
        String jsonResponse = '';
        HttpResponse res = new HttpResponse();
        res.setHeader('Content-Type', 'application/json');
        res.setBody(jsonResponse);
        res.setStatusCode(200);
        return res;
    }
    private static HTTPResponse userresponse (HTTPRequest req){
        String jsonResponse = '{"self":"https://rajeshjuturi.atlassian.net/rest/api/2/user?accountId=62eb9d9c1323922c61e25ad7","accountId":"62eb9d9c1323922c61e25ad7","accountType":"atlassian","emailAddress":"ronald34@gmail.com"}';
        HttpResponse res = new HttpResponse();
        res.setHeader('Content-Type', 'application/json');
        res.setBody(jsonResponse);
        res.setStatusCode(200);
        return res;
    }
     private static HTTPResponse attachmentgetdata(HTTPRequest req){
        //String jsonResponse = '';
        Blob bodyBlob=Blob.valueOf('Unit Test ContentVersion Body to be insert in test class for testing the'); 
        HttpResponse res = new HttpResponse();
        res.setHeader('Content-Type', 'application/json');
        //res.setBody(jsonResponse);
        res.setBodyAsBlob(bodyBlob);
        res.setStatusCode(200);
        return res;
     }
     private static HTTPResponse createAttachment (HTTPRequest req){
        String jsonResponse = '[{"self":"https://rajeshjuturi.atlassian.net/rest/api/2/attachment/10329","id":"10329","filename":"WIN_20211120_08_45_57_Pro","author":{"self":"https://rajeshjuturi.atlassian.net/rest/api/2/user?accountId=61c18d5f7aa7ac00706cb391","accountId":"61c18d5f7aa7ac00706cb391","emailAddress":"rajeshchinna270@gmail.com"}}]';
        HttpResponse res = new HttpResponse();
        res.setHeader('Content-Type', 'application/json');
        res.setBody(jsonResponse);
        res.setStatusCode(200);
        return res;
     }
}