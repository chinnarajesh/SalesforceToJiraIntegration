@IsTest
public class JSON2Apex_Test {
// This test method should give 100% coverage
static testMethod void testParse() {
    String json = '[{\"timestamp\":1646802137500,\"webhookEvent\":\"jira:issue_created\",\"issue_event_type_name\":\"issue_created\",\"user\":{\"self\":\"https://rajeshjuturi.atlassian.net/rest/api/2/user?accountId=61c18d5f7aa7ac00706cb391\",\"accountId\":\"61c18d5f7aa7ac00706cb391\",\"avatarUrls\":{\"48x48\":\"https://secure.gravatar.com/avatar/99cb3c7ea089b943366de7dbcb411ca8?d=https%3A%2F%2Favatar-management--avatars.us-west-2.prod.public.atl-paas.net%2Finitials%2FRJ-0.png\",\"24x24\":\"https://secure.gravatar.com/avatar/99cb3c7ea089b943366de7dbcb411ca8?d=https%3A%2F%2Favatar-management--avatars.us-west-2.prod.public.atl-paas.net%2Finitials%2FRJ-0.png\",\"16x16\":\"https://secure.gravatar.com/avatar/99cb3c7ea089b943366de7dbcb411ca8?d=https%3A%2F%2Favatar-management--avatars.us-west-2.prod.public.atl-paas.net%2Finitials%2FRJ-0.png\",\"32x32\":\"https://secure.gravatar.com/avatar/99cb3c7ea089b943366de7dbcb411ca8?d=https%3A%2F%2Favatar-management--avatars.us-west-2.prod.public.atl-paas.net%2Finitials%2FRJ-0.png\"},\"displayName\":\"Rajesh Juturi\",\"active\":true,\"timeZone\":\"Asia/Calcutta\",\"accountType\":\"atlassian\"},\"issue\":{\"id\":\"20616\",\"self\":\"https://rajeshjuturi.atlassian.net/rest/api/2/20616\",\"key\":\"FOM-1\",\"fields\":{\"statuscategorychangedate\":null,\"issuetype\":{\"self\":\"https://rajeshjuturi.atlassian.net/rest/api/2/issuetype/10009\",\"id\":\"10009\",\"description\":\"A task that needs to be done.\",\"iconUrl\":\"https://rajeshjuturi.atlassian.net/rest/api/2/universal_avatar/view/type/issuetype/avatar/10554?size=medium\",\"name\":\"Task\",\"subtask\":false,\"avatarId\":10554,\"hierarchyLevel\":0},\"timespent\":null,\"customfield_10030\":null,\"project\":{\"self\":\"https://rajeshjuturi.atlassian.net/rest/api/2/project/10017\",\"id\":\"10017\",\"key\":\"FOM\",\"name\":\"Forma Company\",\"projectTypeKey\":\"service_desk\",\"simplified\":false,\"avatarUrls\":{\"48x48\":\"https://rajeshjuturi.atlassian.net/rest/api/2/universal_avatar/view/type/project/avatar/10404\",\"24x24\":\"https://rajeshjuturi.atlassian.net/rest/api/2/universal_avatar/view/type/project/avatar/10404?size=small\",\"16x16\":\"https://rajeshjuturi.atlassian.net/rest/api/2/universal_avatar/view/type/project/avatar/10404?size=xsmall\",\"32x32\":\"https://rajeshjuturi.atlassian.net/rest/api/2/universal_avatar/view/type/project/avatar/10404?size=medium\"}},\"fixVersions\":[],\"customfield_10033\":null,\"customfield_10034\":null,\"aggregatetimespent\":null,\"resolution\":null,\"customfield_10035\":null,\"customfield_10036\":null,\"customfield_10037\":null,\"customfield_10027\":null,\"customfield_10028\":[],\"customfield_10029\":null,\"resolutiondate\":null,\"workratio\":-1,\"lastViewed\":null,\"issuerestriction\":{\"issuerestrictions\":{},\"shouldDisplay\":false},\"watches\":{\"self\":\"https://rajeshjuturi.atlassian.net/rest/api/2/issue/FOM-1/watchers\",\"watchCount\":0,\"isWatching\":true},\"created\":\"2022-03-09T10:32:17.175+0530\",\"customfield_10020\":null,\"customfield_10021\":null,\"customfield_10022\":null,\"customfield_10023\":null,\"priority\":{\"self\":\"https://rajeshjuturi.atlassian.net/rest/api/2/priority/3\",\"iconUrl\":\"https://rajeshjuturi.atlassian.net/images/icons/priorities/medium.svg\",\"name\":\"Medium\",\"id\":\"3\"},\"customfield_10024\":null,\"customfield_10025\":null,\"customfield_10026\":null,\"labels\":[],\"customfield_10016\":null,\"customfield_10017\":null,\"customfield_10018\":{\"hasEpicLinkFieldDependency\":false,\"showField\":false,\"nonEditableReason\":{\"reason\":\"PLUGIN_LICENSE_ERROR\",\"message\":\"The Parent Link is only available to Jira Premium users.\"}},\"customfield_10019\":\"0|i01sqf:\",\"timeestimate\":null,\"aggregatetimeoriginalestimate\":null,\"versions\":[],\"issuelinks\":[],\"assignee\":null,\"updated\":\"2022-03-09T10:32:17.175+0530\",\"status\":{\"self\":\"https://rajeshjuturi.atlassian.net/rest/api/2/status/1\",\"description\":\"The issue is open and ready for the assignee to start work on it.\",\"iconUrl\":\"https://rajeshjuturi.atlassian.net/images/icons/statuses/open.png\",\"name\":\"Open\",\"id\":\"1\",\"statusCategory\":{\"self\":\"https://rajeshjuturi.atlassian.net/rest/api/2/statuscategory/2\",\"id\":2,\"key\":\"new\",\"colorName\":\"blue-gray\",\"name\":\"New\"}},\"components\":[],\"customfield_10050\":null,\"customfield_10051\":null,\"timeoriginalestimate\":null,\"customfield_10052\":null,\"customfield_10053\":null,\"description\":\"test data in wed\",\"customfield_10010\":null,\"customfield_10054\":null,\"customfield_10055\":null,\"customfield_10056\":null,\"customfield_10057\":null,\"customfield_10014\":null,\"timetracking\":{},\"customfield_10015\":null,\"customfield_10005\":null,\"customfield_10049\":null,\"customfield_10006\":null,\"security\":null,\"customfield_10007\":null,\"customfield_10008\":null,\"customfield_10009\":null,\"attachment\":[],\"aggregatetimeestimate\":null,\"summary\":\"test data in wed\",\"creator\":{\"self\":\"https://rajeshjuturi.atlassian.net/rest/api/2/user?accountId=61c18d5f7aa7ac00706cb391\",\"accountId\":\"61c18d5f7aa7ac00706cb391\",\"avatarUrls\":{\"48x48\":\"https://secure.gravatar.com/avatar/99cb3c7ea089b943366de7dbcb411ca8?d=https%3A%2F%2Favatar-management--avatars.us-west-2.prod.public.atl-paas.net%2Finitials%2FRJ-0.png\",\"24x24\":\"https://secure.gravatar.com/avatar/99cb3c7ea089b943366de7dbcb411ca8?d=https%3A%2F%2Favatar-management--avatars.us-west-2.prod.public.atl-paas.net%2Finitials%2FRJ-0.png\",\"16x16\":\"https://secure.gravatar.com/avatar/99cb3c7ea089b943366de7dbcb411ca8?d=https%3A%2F%2Favatar-management--avatars.us-west-2.prod.public.atl-paas.net%2Finitials%2FRJ-0.png\",\"32x32\":\"https://secure.gravatar.com/avatar/99cb3c7ea089b943366de7dbcb411ca8?d=https%3A%2F%2Favatar-management--avatars.us-west-2.prod.public.atl-paas.net%2Finitials%2FRJ-0.png\"},\"displayName\":\"Rajesh Juturi\",\"active\":true,\"timeZone\":\"Asia/Calcutta\",\"accountType\":\"atlassian\"},\"subtasks\":[],\"customfield_10040\":null,\"customfield_10041\":null,\"customfield_10042\":null,\"customfield_10043\":null,\"reporter\":{\"self\":\"https://rajeshjuturi.atlassian.net/rest/api/2/user?accountId=61c18d5f7aa7ac00706cb391\",\"accountId\":\"61c18d5f7aa7ac00706cb391\",\"avatarUrls\":{\"48x48\":\"https://secure.gravatar.com/avatar/99cb3c7ea089b943366de7dbcb411ca8?d=https%3A%2F%2Favatar-management--avatars.us-west-2.prod.public.atl-paas.net%2Finitials%2FRJ-0.png\",\"24x24\":\"https://secure.gravatar.com/avatar/99cb3c7ea089b943366de7dbcb411ca8?d=https%3A%2F%2Favatar-management--avatars.us-west-2.prod.public.atl-paas.net%2Finitials%2FRJ-0.png\",\"16x16\":\"https://secure.gravatar.com/avatar/99cb3c7ea089b943366de7dbcb411ca8?d=https%3A%2F%2Favatar-management--avatars.us-west-2.prod.public.atl-paas.net%2Finitials%2FRJ-0.png\",\"32x32\":\"https://secure.gravatar.com/avatar/99cb3c7ea089b943366de7dbcb411ca8?d=https%3A%2F%2Favatar-management--avatars.us-west-2.prod.public.atl-paas.net%2Finitials%2FRJ-0.png\"},\"displayName\":\"Rajesh Juturi\",\"active\":true,\"timeZone\":\"Asia/Calcutta\",\"accountType\":\"atlassian\"},\"customfield_10044\":null,\"customfield_10000\":\"{}\",\"aggregateprogress\":{\"progress\":0,\"total\":0},\"customfield_10045\":null,\"customfield_10001\":null,\"customfield_10002\":[],\"customfield_10046\":null,\"customfield_10003\":null,\"customfield_10047\":null,\"customfield_10048\":null,\"customfield_10004\":null,\"customfield_10039\":[],\"environment\":null,\"duedate\":null,\"progress\":{\"progress\":0,\"total\":0},\"votes\":{\"self\":\"https://rajeshjuturi.atlassian.net/rest/api/2/issue/FOM-1/votes\",\"votes\":0,\"hasVoted\":false}}},\"changelog\":{\"id\":\"20652\",\"items\":[{\"field\":\"Status\",\"fieldtype\":\"jira\",\"fieldId\":\"status\",\"from\":null,\"fromString\":null,\"to\":\"1\",\"toString\":\"Open\"},{\"field\":\"priority\",\"fieldtype\":\"jira\",\"fieldId\":\"priority\",\"from\":null,\"fromString\":null,\"to\":\"3\",\"toString\":\"Medium\"},{\"field\":\"reporter\",\"fieldtype\":\"jira\",\"fieldId\":\"reporter\",\"from\":null,\"fromString\":null,\"to\":\"61c18d5f7aa7ac00706cb391\",\"toString\":\"Rajesh Juturi\",\"tmpFromAccountId\":null,\"tmpToAccountId\":\"61c18d5f7aa7ac00706cb391\"},{\"field\":\"summary\",\"fieldtype\":\"jira\",\"fieldId\":\"summary\",\"from\":null,\"fromString\":null,\"to\":null,\"toString\":\"test data in wed\"},{\"field\":\"description\",\"fieldtype\":\"jira\",\"fieldId\":\"description\",\"from\":null,\"fromString\":null,\"to\":null,\"toString\":\"test data in wed\"}]}}]';
    List<JsonWrapper> r = JsonWrapper.parse(json);
    System.assert(r != null);

    json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
    JsonWrapper.Status objStatus = new JsonWrapper.Status(System.JSON.createParser(json));
    System.assert(objStatus != null);
    System.assert(objStatus.self == null);
    System.assert(objStatus.description == null);
    System.assert(objStatus.iconUrl == null);
    System.assert(objStatus.name == null);
    System.assert(objStatus.id == null);
    //System.assert(objStatus.statusCategory == null);

    json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
    JsonWrapper.User objUser = new JsonWrapper.User(System.JSON.createParser(json));
    System.assert(objUser != null);
    System.assert(objUser.self == null);
    System.assert(objUser.accountId == null);
    //System.assert(objUser.avatarUrls == null);
    System.assert(objUser.displayName == null);
    System.assert(objUser.active == null);
    System.assert(objUser.timeZone == null);
    System.assert(objUser.accountType == null);

    json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
    JsonWrapper.Issue objIssue = new JsonWrapper.Issue(System.JSON.createParser(json));
    System.assert(objIssue != null);
    System.assert(objIssue.id == null);
    System.assert(objIssue.self == null);
    System.assert(objIssue.key == null);
    System.assert(objIssue.fields == null);

    json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
    JsonWrapper objJSON2Apex = new JsonWrapper(System.JSON.createParser(json));
    System.assert(objJSON2Apex != null);
    System.assert(objJSON2Apex.timestamp == null);
    System.assert(objJSON2Apex.webhookEvent == null);
    System.assert(objJSON2Apex.issue_event_type_name == null);
    System.assert(objJSON2Apex.user == null);
    System.assert(objJSON2Apex.issue == null);
    System.assert(objJSON2Apex.changelog == null);
     
    json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
    JsonWrapper.Priority objPriority = new JsonWrapper.Priority(System.JSON.createParser(json));
    System.assert(objPriority != null);
    System.assert(objPriority.self == null);
    System.assert(objPriority.iconUrl == null);
    System.assert(objPriority.name == null);
    System.assert(objPriority.id == null);
    
    
    json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
    JsonWrapper.Project objProject = new JsonWrapper.Project(System.JSON.createParser(json));
    System.assert(objProject != null);
    System.assert(objProject.self == null);
    System.assert(objProject.id == null);
    System.assert(objProject.key == null);
    System.assert(objProject.name == null);
    System.assert(objProject.projectTypeKey == null);
    System.assert(objProject.simplified == null);
    //System.assert(objProject.avatarUrls == null);


    json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
    JsonWrapper.Fields objFields = new JsonWrapper.Fields(System.JSON.createParser(json));
    System.assert(objFields != null);
    System.assert(objFields.statuscategorychangedate == null);
    System.assert(objFields.issuetype == null);
    System.assert(objFields.timespent == null);
    System.assert(objFields.customfield_10030 == null);
    System.assert(objFields.project == null);
    System.assert(objFields.fixVersions == null);
    System.assert(objFields.customfield_10033 == null);
    System.assert(objFields.customfield_10034 == null);
    System.assert(objFields.aggregatetimespent == null);
    System.assert(objFields.resolution == null);
    System.assert(objFields.customfield_10035 == null);
    System.assert(objFields.customfield_10036 == null);
    System.assert(objFields.customfield_10037 == null);
    System.assert(objFields.customfield_10027 == null);
    System.assert(objFields.customfield_10028 == null);
    System.assert(objFields.customfield_10029 == null);
    System.assert(objFields.resolutiondate == null);
    System.assert(objFields.workratio == null);
    //System.assert(objFields.lastViewed == null);
    //System.assert(objFields.issuerestriction == null);
    //System.assert(objFields.watches == null);
    System.assert(objFields.created == null);
    System.assert(objFields.customfield_10020 == null);
    System.assert(objFields.customfield_10021 == null);
    System.assert(objFields.customfield_10022 == null);
    System.assert(objFields.customfield_10023 == null);
    System.assert(objFields.priority == null);
    System.assert(objFields.customfield_10024 == null);
    System.assert(objFields.customfield_10025 == null);
    System.assert(objFields.customfield_10026 == null);
    System.assert(objFields.labels == null);
    System.assert(objFields.customfield_10016 == null);
    System.assert(objFields.customfield_10017 == null);
    System.assert(objFields.customfield_10018 == null);
    System.assert(objFields.customfield_10019 == null);
    System.assert(objFields.timeestimate == null);
    System.assert(objFields.aggregatetimeoriginalestimate == null);
    System.assert(objFields.versions == null);
    System.assert(objFields.issuelinks == null);
    System.assert(objFields.assignee == null);
    System.assert(objFields.updated == null);
    System.assert(objFields.status == null);
    System.assert(objFields.components == null);
    System.assert(objFields.customfield_10050 == null);
    System.assert(objFields.customfield_10051 == null);
    System.assert(objFields.timeoriginalestimate == null);
    System.assert(objFields.customfield_10052 == null);
    System.assert(objFields.customfield_10053 == null);
    System.assert(objFields.description == null);
    System.assert(objFields.customfield_10010 == null);
    System.assert(objFields.customfield_10054 == null);
    System.assert(objFields.customfield_10055 == null);
    System.assert(objFields.customfield_10056 == null);
    System.assert(objFields.customfield_10057 == null);
    System.assert(objFields.customfield_10014 == null);
    System.assert(objFields.timetracking == null);
    System.assert(objFields.customfield_10015 == null);
    System.assert(objFields.customfield_10005 == null);
    System.assert(objFields.customfield_10049 == null);
    System.assert(objFields.customfield_10006 == null);
    System.assert(objFields.security == null);
    System.assert(objFields.customfield_10007 == null);
    System.assert(objFields.customfield_10008 == null);
    System.assert(objFields.customfield_10009 == null);
    System.assert(objFields.attachment == null);
    System.assert(objFields.aggregatetimeestimate == null);
    System.assert(objFields.summary == null);
    System.assert(objFields.creator == null);
    System.assert(objFields.subtasks == null);
    System.assert(objFields.customfield_10040 == null);
    System.assert(objFields.customfield_10041 == null);
    System.assert(objFields.customfield_10042 == null);
    System.assert(objFields.customfield_10043 == null);
    System.assert(objFields.reporter == null);
    System.assert(objFields.customfield_10044 == null);
    System.assert(objFields.customfield_10000 == null);
    //System.assert(objFields.aggregateprogress == null);
    System.assert(objFields.customfield_10045 == null);
    System.assert(objFields.customfield_10001 == null);
    System.assert(objFields.customfield_10002 == null);
    System.assert(objFields.customfield_10046 == null);
    System.assert(objFields.customfield_10003 == null);
    System.assert(objFields.customfield_10047 == null);
    System.assert(objFields.customfield_10048 == null);
    System.assert(objFields.customfield_10004 == null);
    System.assert(objFields.customfield_10039 == null);
    System.assert(objFields.environment == null);
    System.assert(objFields.duedate == null);
    //System.assert(objFields.progress == null);
    //System.assert(objFields.votes == null);

    json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
    JsonWrapper.FixVersions objFixVersions = new JsonWrapper.FixVersions(System.JSON.createParser(json));
    System.assert(objFixVersions != null);

    json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
    JsonWrapper.Customfield_10018 objCustomfield_10018 = new JsonWrapper.Customfield_10018(System.JSON.createParser(json));
    System.assert(objCustomfield_10018 != null);
    System.assert(objCustomfield_10018.hasEpicLinkFieldDependency == null);
    System.assert(objCustomfield_10018.showField == null);
    //System.assert(objCustomfield_10018.nonEditableReason == null);

  
    json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
    JsonWrapper.Issuetype objIssuetype = new JsonWrapper.Issuetype(System.JSON.createParser(json));
    System.assert(objIssuetype != null);
    System.assert(objIssuetype.self == null);
    System.assert(objIssuetype.id == null);
    System.assert(objIssuetype.description == null);
    System.assert(objIssuetype.iconUrl == null);
    System.assert(objIssuetype.name == null);
    System.assert(objIssuetype.subtask == null);
    System.assert(objIssuetype.avatarId == null);
    System.assert(objIssuetype.hierarchyLevel == null);



    json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
    JsonWrapper.Changelog objChangelog = new JsonWrapper.Changelog(System.JSON.createParser(json));
    System.assert(objChangelog != null);
    System.assert(objChangelog.id == null);
    //System.assert(objChangelog.items == null);
}
}