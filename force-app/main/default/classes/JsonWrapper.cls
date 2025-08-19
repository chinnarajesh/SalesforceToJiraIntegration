public with sharing class JsonWrapper {
  
    public class Status {
		public String self;
		public String description;
		public String iconUrl;
		public String name;
		public Object untranslatedName;
		public Integer id;
		public StatusCategory statusCategory;
		public Object untranslatedNameValue;
	}

	public class Assignee {
		public String self;
		public Object name;
		public Object key;
		public String accountId;
		public Object emailAddress;
		public String displayName;
		public Boolean active;
		public String timeZone;
		public Object groups;
		public Object locale;
		public String accountType;
	}
    public class Comment {
		public Integer maxResults;
		public Integer total;
		public Integer startAt;
		public List<Comments> comments;
		public Boolean last;
	}
	public class Issue {
		public String self;
		public Integer id;
		public String key;
		public Changelog changelog;
		public Fields_Z fields;
		public Object renderedFields;
	}

	public class User {
		public Object self;
		public String name;
		public String key;
		public String accountId;
		public String emailAddress;
		public String displayName;
		public Boolean active;
		public Object timeZone;
		public Object groups;
		public String locale;
		public String accountType;
	}

	public Issue issue;
    public Comments comment;
	public User user;
	public Long timestamp;

	public class Issuerestriction {
		public Fields issuerestrictions;
		public Boolean shouldDisplay;
	}

	public class Priority {
		public String self;
		public Integer id;
		public String name;
		public String iconUrl;
		public String namedValue;
	}
    public class Comments {
		public String self;
		public Integer id;
		public Assignee author;
		public String body;
		public Object renderedBody;
		public Assignee updateAuthor;
		public Long created;
		public Long updated;
		public Object visibility;
	}
	public class Aggregateprogress {
		public Integer progress;
		public Integer total;
	}

	public class Watches {
		public String self;
		public Integer watchCount;
		public Boolean isWatching;
	}

	public class Fields_Z {
		public String statuscategorychangedate;
		public Issuetype issuetype;
		public Object timespent;
		public Object customfield_10030;
		public Project project;
		public List<Fields> fixVersions;
		public Object customfield_10033;
		public Object aggregatetimespent;
		public Object customfield_10034;
		public Object resolution;
		public Object customfield_10035;
		public Object customfield_10036;
		public Object customfield_10037;
		public Object customfield_10027;
		public List<Fields> customfield_10028;
		public Object customfield_10029;
		public Object resolutiondate;
		public Integer workratio;
		public Watches watches;
		public String lastViewed;
		public Issuerestriction issuerestriction;
		public Object customfield_10060;
		public Long created;
		public Object customfield_10061;
		public Object customfield_10062;
		public Object customfield_10063;
		public Object customfield_10020;
		public Object customfield_10021;
		public Object customfield_10022;
		public Object customfield_10023;
		public Priority priority;
		public Object customfield_10024;
		public Object customfield_10025;
		public List<Fields> labels;
		public Object customfield_10026;
		public Object customfield_10016;
		public Object customfield_10017;
		public Customfield_10018 customfield_10018;
		public String customfield_10019;
		public Object aggregatetimeoriginalestimate;
		public Object timeestimate;
		public List<Fields> versions;
		public List<Fields> issuelinks;
		public Assignee assignee;
		public Long updated;
		public Status status;
		public List<Fields> components;
		public Object customfield_10050;
		public Object customfield_10051;
		public Object timeoriginalestimate;
		public Object customfield_10052;
		public String description;
		public Object customfield_10053;
		public Object customfield_10010;
		public Object customfield_10054;
		public Object customfield_10055;
		public Object customfield_10056;
		public Object customfield_10057;
		public Object customfield_10014;
		public Object customfield_10015;
		public Timetracking timetracking;
		public Object customfield_10005;
		public Object customfield_10049;
		public Object customfield_10006;
		public Object customfield_10007;
		public Object security;
		public Object customfield_10008;
		public List<Fields> attachment;
		public Object aggregatetimeestimate;
		public Object customfield_10009;
		public String summary;
		public Assignee creator;
		public List<Fields> subtasks;
		public Object customfield_10040;
		public Object customfield_10041;
		public Object customfield_10042;
		public Assignee reporter;
		public Object customfield_10043;
		public Object customfield_10044;
		public Aggregateprogress aggregateprogress;
		public Object customfield_10045;
		public Object customfield_10001;
		public Object customfield_10002;
		public Object customfield_10046;
		public Object customfield_10003;
		public Object customfield_10047;
		public Object customfield_10004;
		public Object customfield_10048;
		public List<Fields> customfield_10039;
		public Object environment;
		public Object duedate;
		public Aggregateprogress progress;
		public Votes votes;
		public Comment comment;
		public Worklog worklog;
	}

	public class Project {
		public String self;
		public Integer id;
		public String key;
		public String name;
		public Object description;
		public Object issuetypes;
		public Object projectCategory;
		public Object email;
		public Object lead;
		public Object components;
		public Object versions;
		public String projectTypeKey;
		public Boolean simplified;
	}

	public class Timetracking {
		public Object originalEstimate;
		public Object remainingEstimate;
		public Object timeSpent;
		public Integer originalEstimateSeconds;
		public Integer remainingEstimateSeconds;
		public Integer timeSpentSeconds;
	}

	public class Fields {
	}

	public class StatusCategory {
		public String self;
		public Integer id;
		public String key;
		public String colorName;
		public String name;
	}

	public class Worklog {
		public Integer maxResults;
		public Integer total;
		public Integer startAt;
		public List<Fields> worklogs;
		public Boolean last;
	}

	public class NonEditableReason {
		public String reason;
		public String message;
	}

	public class Customfield_10018 {
		public Boolean hasEpicLinkFieldDependency;
		public Boolean showField;
		public NonEditableReason nonEditableReason;
	}

	public class Issuetype {
		public String self;
		public Integer id;
		public String description;
		public String iconUrl;
		public String name;
		public Object untranslatedName;
		public Boolean subtask;
		public Fields fields;
		public List<Fields> statuses;
		public String namedValue;
	}

	public class Votes {
		public String self;
		public Integer votes;
		public Boolean hasVoted;
	}

	public class Changelog {
		public Integer startAt;
		public Integer maxResults;
		public Integer total;
		public Object histories;
	}
	public static List<JsonWrapper> parse(String json) {
		return (List<JsonWrapper>) System.JSON.deserialize(json, List<JsonWrapper>.class);
	}
    
  /*
        public class Status {
               public String self {get;set;} 
               public String description {get;set;} 
               public String iconUrl {get;set;} 
               public String name {get;set;} 
               public String id {get;set;} 
       
               public Status(JSONParser parser) {
                   while (parser.nextToken() != System.JSONToken.END_OBJECT) {
                       if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
                           String text = parser.getText();
                           if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
                               if (text == 'self') {
                                   self = parser.getText();
                               } else if (text == 'description') {
                                   description = parser.getText();
                               } else if (text == 'iconUrl') {
                                   iconUrl = parser.getText();
                               } else if (text == 'name') {
                                   name = parser.getText();
                               } else if (text == 'id') {
                                   id = parser.getText();
                               } else {
                                   System.debug(LoggingLevel.WARN, 'Status consuming unrecognized property: '+text);
                                   consumeObject(parser);
                               }
                           }
                       }
                   }
               }
           }
           
           public class User {
               public String self {get;set;} 
               public String accountId {get;set;} 
               public String displayName {get;set;} 
               public Boolean active {get;set;} 
               public String timeZone {get;set;} 
               public String accountType {get;set;} 
       
               public User(JSONParser parser) {
                   while (parser.nextToken() != System.JSONToken.END_OBJECT) {
                       if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
                           String text = parser.getText();
                           if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
                               if (text == 'self') {
                                   self = parser.getText();
                               } else if (text == 'accountId') {
                                   accountId = parser.getText();
                               }else if (text == 'displayName') {
                                   displayName = parser.getText();
                               } else if (text == 'active') {
                                   active = parser.getBooleanValue();
                               } else if (text == 'timeZone') {
                                   timeZone = parser.getText();
                               } else {
                                   System.debug(LoggingLevel.WARN, 'User consuming unrecognized property: '+text);
                                   consumeObject(parser);
                               }
                           }
                       }
                   }
               }
           }
           public class Issue {
               public String id {get;set;} 
               public String self {get;set;} 
               public String key {get;set;} 
               public Fields fields {get;set;} 
       
               public Issue(JSONParser parser) {
                   while (parser.nextToken() != System.JSONToken.END_OBJECT) {
                       if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
                           String text = parser.getText();
                           if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
                               if (text == 'id') {
                                   id = parser.getText();
                               } else if (text == 'self') {
                                   self = parser.getText();
                               } else if (text == 'key') {
                                   key = parser.getText();
                               } else if (text == 'fields') {
                                   fields = new Fields(parser);
                               } else {
                                   System.debug(LoggingLevel.WARN, 'Issue consuming unrecognized property: '+text);
                                   consumeObject(parser);
                               }
                           }
                       }
                   }
               }
           }
           public Long timestamp {get;set;} 
           public String webhookEvent {get;set;} 
           public String issue_event_type_name {get;set;} 
           public User user {get;set;} 
           public Issue issue {get;set;} 
           public Changelog changelog {get;set;} 
           public Comment comment;
           public Attachment attachment;
           
           public JsonWrapper(JSONParser parser) {
               while (parser.nextToken() != System.JSONToken.END_OBJECT) {
                   if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
                       String text = parser.getText();
                       if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
                           if (text == 'timestamp') {
                               timestamp = parser.getLongValue();
                           } else if (text == 'webhookEvent') {
                               webhookEvent = parser.getText();
                           } else if (text == 'issue_event_type_name') {
                               issue_event_type_name = parser.getText();
                           } else if (text == 'user') {
                               user = new User(parser);
                           } else if (text == 'issue') {
                               issue = new Issue(parser);
                           } else if (text == 'changelog') {
                               changelog = new Changelog(parser);
                           } else {
                               System.debug(LoggingLevel.WARN, 'JSON2Apex consuming unrecognized property: '+text);
                               consumeObject(parser);
                           }
                       }
                   }
               }
           }
           public class Priority {
               public String self {get;set;} 
               public String iconUrl {get;set;} 
               public String name {get;set;} 
               public String id {get;set;} 
       
               public Priority(JSONParser parser) {
                   while (parser.nextToken() != System.JSONToken.END_OBJECT) {
                       if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
                           String text = parser.getText();
                           if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
                               if (text == 'self') {
                                   self = parser.getText();
                               } else if (text == 'iconUrl') {
                                   iconUrl = parser.getText();
                               } else if (text == 'name') {
                                   name = parser.getText();
                               } else if (text == 'id') {
                                   id = parser.getText();
                               } else {
                                   System.debug(LoggingLevel.WARN, 'Priority consuming unrecognized property: '+text);
                                   consumeObject(parser);
                               }
                           }
                       }
                   }
               }
           }
           public class Customfield_10035 {
               public String id {get;set;} 
               public String name {get;set;} 
               public Links x_links {get;set;} // in json: _links
               public List<FixVersions> completedCycles {get;set;} 
       
               public Customfield_10035(JSONParser parser) {
                   while (parser.nextToken() != System.JSONToken.END_OBJECT) {
                       if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
                           String text = parser.getText();
                           if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
                               if (text == 'id') {
                                   id = parser.getText();
                               } else if (text == 'name') {
                                   name = parser.getText();
                               } else if (text == '_links') {
                                   x_links = new Links(parser);
                               } else if (text == 'completedCycles') {
                                   completedCycles = arrayOfFixVersions(parser);
                               } else {
                                   System.debug(LoggingLevel.WARN, 'Customfield_10035 consuming unrecognized property: '+text);
                                   consumeObject(parser);
                               }
                           }
                       }
                   }
               }
           }
           public class Customfield_10037 {
               public String languageCode {get;set;} 
               public String displayName {get;set;} 
       
               public Customfield_10037(JSONParser parser) {
                   while (parser.nextToken() != System.JSONToken.END_OBJECT) {
                       if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
                           String text = parser.getText();
                           if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
                               if (text == 'languageCode') {
                                   languageCode = parser.getText();
                               } else if (text == 'displayName') {
                                   displayName = parser.getText();
                               } else {
                                   System.debug(LoggingLevel.WARN, 'Customfield_10037 consuming unrecognized property: '+text);
                                   consumeObject(parser);
                               }
                           }
                       }
                   }
               }
           }
           public class Project {
               public String self {get;set;} 
               public String id {get;set;} 
               public String key {get;set;} 
               public String name {get;set;} 
               public String projectTypeKey {get;set;} 
               public Boolean simplified {get;set;} 
       
               public Project(JSONParser parser) {
                   while (parser.nextToken() != System.JSONToken.END_OBJECT) {
                       if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
                           String text = parser.getText();
                           if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
                               if (text == 'self') {
                                   self = parser.getText();
                               } else if (text == 'id') {
                                   id = parser.getText();
                               } else if (text == 'key') {
                                   key = parser.getText();
                               } else if (text == 'name') {
                                   name = parser.getText();
                               } else if (text == 'projectTypeKey') {
                                   projectTypeKey = parser.getText();
                               } else if (text == 'simplified') {
                                   simplified = parser.getBooleanValue();
                               } else {
                                   System.debug(LoggingLevel.WARN, 'Project consuming unrecognized property: '+text);
                                   consumeObject(parser);
                               }
                           }
                       }
                   }
               }
           }
           public class Fields {
               public String statuscategorychangedate {get;set;} 
               public Issuetype issuetype {get;set;} 
               public Object timespent {get;set;} 
               public Object customfield_10030 {get;set;} 
               public Project project {get;set;} 
               public Object customfield_10033 {get;set;} 
               public List<FixVersions> fixVersions {get;set;} 
               public Object aggregatetimespent {get;set;} 
               public Object customfield_10034 {get;set;} 
               public Customfield_10035 customfield_10035 {get;set;} 
               public Object resolution {get;set;} 
               public Customfield_10035 customfield_10036 {get;set;} 
               public Customfield_10037 customfield_10037 {get;set;} 
               public Object customfield_10027 {get;set;} 
               public List<FixVersions> customfield_10028 {get;set;} 
               public Object customfield_10029 {get;set;} 
               public Object resolutiondate {get;set;} 
               public Integer workratio {get;set;} 
               public String created {get;set;} 
               public Object customfield_10020 {get;set;} 
               public Object customfield_10021 {get;set;} 
               public Object customfield_10022 {get;set;} 
               public Object customfield_10023 {get;set;} 
               public Priority priority {get;set;} 
               public Object customfield_10024 {get;set;} 
               public Object customfield_10025 {get;set;} 
               public Object customfield_10026 {get;set;} 
               public List<FixVersions> labels {get;set;} 
               public Object customfield_10016 {get;set;} 
               public Object customfield_10017 {get;set;} 
               public Customfield_10018 customfield_10018 {get;set;} 
               public String customfield_10019 {get;set;} 
               public Object aggregatetimeoriginalestimate {get;set;} 
               public Object timeestimate {get;set;} 
               public List<FixVersions> versions {get;set;} 
               public List<FixVersions> issuelinks {get;set;} 
               public Object assignee {get;set;} 
               public String updated {get;set;} 
               public Status status {get;set;} 
               public List<FixVersions> components {get;set;} 
               public Object customfield_10050 {get;set;} 
               public Object customfield_10051 {get;set;} 
               public Object timeoriginalestimate {get;set;} 
               public Object customfield_10052 {get;set;} 
               public String description {get;set;} 
               public Object customfield_10053 {get;set;} 
               public Object customfield_10010 {get;set;} 
               public Object customfield_10054 {get;set;} 
               public Object customfield_10055 {get;set;} 
               public Customfield_10035 customfield_10056 {get;set;} 
               public Customfield_10035 customfield_10057 {get;set;} 
               public Object customfield_10014 {get;set;} 
               public String customfield_10058 {get;set;} 
               public FixVersions timetracking {get;set;} 
               public Object customfield_10015 {get;set;} 
               public Object customfield_10005 {get;set;} 
               public Object customfield_10049 {get;set;} 
               public Object customfield_10006 {get;set;} 
               public Object security {get;set;} 
               public Object customfield_10007 {get;set;} 
               public Object customfield_10008 {get;set;} 
               public List<FixVersions> attachment {get;set;} 
               public Object customfield_10009 {get;set;} 
               public Object aggregatetimeestimate {get;set;} 
               public String summary {get;set;} 
               public User creator {get;set;} 
               public List<FixVersions> subtasks {get;set;} 
               public Object customfield_10040 {get;set;} 
               public Object customfield_10041 {get;set;} 
               public Object customfield_10042 {get;set;} 
               public User reporter {get;set;} 
               public Object customfield_10043 {get;set;} 
               public String customfield_10000 {get;set;} 
               public Object customfield_10044 {get;set;} 
               //public Aggregateprogress aggregateprogress {get;set;} 
               public Object customfield_10045 {get;set;} 
               public Object customfield_10001 {get;set;} 
               public Object customfield_10046 {get;set;} 
               public List<FixVersions> customfield_10002 {get;set;} 
               public Object customfield_10047 {get;set;} 
               public Object customfield_10003 {get;set;} 
               public Object customfield_10048 {get;set;} 
               public Object customfield_10004 {get;set;} 
               public List<FixVersions> customfield_10039 {get;set;} 
               public Object environment {get;set;} 
               public Object duedate {get;set;} 
       
               public Fields(JSONParser parser) {
                   while (parser.nextToken() != System.JSONToken.END_OBJECT) {
                       if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
                           String text = parser.getText();
                           if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
                               if (text == 'statuscategorychangedate') {
                                   statuscategorychangedate = parser.getText();
                               } else if (text == 'issuetype') {
                                   issuetype = new Issuetype(parser);
                               } else if (text == 'timespent') {
                                   timespent = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10030') {
                                   customfield_10030 = parser.readValueAs(Object.class);
                               } else if (text == 'project') {
                                   project = new Project(parser);
                               } else if (text == 'customfield_10033') {
                                   customfield_10033 = parser.readValueAs(Object.class);
                               } else if (text == 'fixVersions') {
                                   fixVersions = arrayOfFixVersions(parser);
                               } else if (text == 'aggregatetimespent') {
                                   aggregatetimespent = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10034') {
                                   customfield_10034 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10035') {
                                   customfield_10035 = new Customfield_10035(parser);
                               } else if (text == 'resolution') {
                                   resolution = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10036') {
                                   customfield_10036 = new Customfield_10035(parser);
                               } else if (text == 'customfield_10037') {
                                   customfield_10037 = new Customfield_10037(parser);
                               } else if (text == 'customfield_10027') {
                                   customfield_10027 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10028') {
                                   customfield_10028 = arrayOfFixVersions(parser);
                               } else if (text == 'customfield_10029') {
                                   customfield_10029 = parser.readValueAs(Object.class);
                               } else if (text == 'resolutiondate') {
                                   resolutiondate = parser.readValueAs(Object.class);
                               } else if (text == 'workratio') {
                                   workratio = parser.getIntegerValue();
                               } else if (text == 'created') {
                                   created = parser.getText();
                               } else if (text == 'customfield_10020') {
                                   customfield_10020 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10021') {
                                   customfield_10021 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10022') {
                                   customfield_10022 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10023') {
                                   customfield_10023 = parser.readValueAs(Object.class);
                               } else if (text == 'priority') {
                                   priority = new Priority(parser);
                               } else if (text == 'customfield_10024') {
                                   customfield_10024 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10025') {
                                   customfield_10025 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10026') {
                                   customfield_10026 = parser.readValueAs(Object.class);
                               } else if (text == 'labels') {
                                   labels = arrayOfFixVersions(parser);
                               } else if (text == 'customfield_10016') {
                                   customfield_10016 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10017') {
                                   customfield_10017 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10018') {
                                   customfield_10018 = new Customfield_10018(parser);
                               } else if (text == 'customfield_10019') {
                                   customfield_10019 = parser.getText();
                               } else if (text == 'aggregatetimeoriginalestimate') {
                                   aggregatetimeoriginalestimate = parser.readValueAs(Object.class);
                               } else if (text == 'timeestimate') {
                                   timeestimate = parser.readValueAs(Object.class);
                               } else if (text == 'versions') {
                                   versions = arrayOfFixVersions(parser);
                               } else if (text == 'issuelinks') {
                                   issuelinks = arrayOfFixVersions(parser);
                               } else if (text == 'assignee') {
                                   assignee = parser.readValueAs(Object.class);
                               } else if (text == 'updated') {
                                   updated = parser.getText();
                               } else if (text == 'status') {
                                   status = new Status(parser);
                               } else if (text == 'components') {
                                   components = arrayOfFixVersions(parser);
                               } else if (text == 'customfield_10050') {
                                   customfield_10050 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10051') {
                                   customfield_10051 = parser.readValueAs(Object.class);
                               } else if (text == 'timeoriginalestimate') {
                                   timeoriginalestimate = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10052') {
                                   customfield_10052 = parser.readValueAs(Object.class);
                               } else if (text == 'description') {
                                   description = parser.getText();
                               } else if (text == 'customfield_10053') {
                                   customfield_10053 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10010') {
                                   customfield_10010 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10054') {
                                   customfield_10054 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10055') {
                                   customfield_10055 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10056') {
                                   customfield_10056 = new Customfield_10035(parser);
                               } else if (text == 'customfield_10057') {
                                   customfield_10057 = new Customfield_10035(parser);
                               } else if (text == 'customfield_10014') {
                                   customfield_10014 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10058') {
                                   customfield_10058 = parser.getText();
                               } else if (text == 'timetracking') {
                                   timetracking = new FixVersions(parser);
                               } else if (text == 'customfield_10015') {
                                   customfield_10015 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10005') {
                                   customfield_10005 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10049') {
                                   customfield_10049 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10006') {
                                   customfield_10006 = parser.readValueAs(Object.class);
                               } else if (text == 'security') {
                                   security = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10007') {
                                   customfield_10007 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10008') {
                                   customfield_10008 = parser.readValueAs(Object.class);
                               } else if (text == 'attachment') {
                                   attachment = arrayOfFixVersions(parser);
                               } else if (text == 'customfield_10009') {
                                   customfield_10009 = parser.readValueAs(Object.class);
                               } else if (text == 'aggregatetimeestimate') {
                                   aggregatetimeestimate = parser.readValueAs(Object.class);
                               } else if (text == 'summary') {
                                   summary = parser.getText();
                               } else if (text == 'creator') {
                                   creator = new User(parser);
                               } else if (text == 'subtasks') {
                                   subtasks = arrayOfFixVersions(parser);
                               } else if (text == 'customfield_10040') {
                                   customfield_10040 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10041') {
                                   customfield_10041 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10042') {
                                   customfield_10042 = parser.readValueAs(Object.class);
                               } else if (text == 'reporter') {
                                   reporter = new User(parser);
                               } else if (text == 'customfield_10043') {
                                   customfield_10043 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10000') {
                                   customfield_10000 = parser.getText();
                               } else if (text == 'customfield_10044') {
                                   customfield_10044 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10045') {
                                   customfield_10045 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10001') {
                                   customfield_10001 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10046') {
                                   customfield_10046 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10002') {
                                   customfield_10002 = arrayOfFixVersions(parser);
                               } else if (text == 'customfield_10047') {
                                   customfield_10047 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10003') {
                                   customfield_10003 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10048') {
                                   customfield_10048 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10004') {
                                   customfield_10004 = parser.readValueAs(Object.class);
                               } else if (text == 'customfield_10039') {
                                   customfield_10039 = arrayOfFixVersions(parser);
                               } else if (text == 'environment') {
                                   environment = parser.readValueAs(Object.class);
                               } else if (text == 'duedate') {
                                   duedate = parser.readValueAs(Object.class);
                               }else {
                                   System.debug(LoggingLevel.WARN, 'Fields consuming unrecognized property: '+text);
                                   consumeObject(parser);
                               }
                           }
                       }
                   }
               }
           }
           public class FixVersions {
       
               public FixVersions(JSONParser parser) {
                   while (parser.nextToken() != System.JSONToken.END_OBJECT) {
                       if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
                           String text = parser.getText();
                           if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
                               {
                                   System.debug(LoggingLevel.WARN, 'FixVersions consuming unrecognized property: '+text);
                                   consumeObject(parser);
                               }
                           }
                       }
                   }
               }
           }
           public class Customfield_10018 {
               public Boolean hasEpicLinkFieldDependency {get;set;} 
               public Boolean showField {get;set;} 
       
               public Customfield_10018(JSONParser parser) {
                   while (parser.nextToken() != System.JSONToken.END_OBJECT) {
                       if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
                           String text = parser.getText();
                           if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
                               if (text == 'hasEpicLinkFieldDependency') {
                                   hasEpicLinkFieldDependency = parser.getBooleanValue();
                               } else if (text == 'showField') {
                                   showField = parser.getBooleanValue();
                               } else {
                                   System.debug(LoggingLevel.WARN, 'Customfield_10018 consuming unrecognized property: '+text);
                                   consumeObject(parser);
                               }
                           }
                       }
                   }
               }
           }
           public class Issuetype {
               public String self {get;set;} 
               public String id {get;set;} 
               public String description {get;set;} 
               public String iconUrl {get;set;} 
               public String name {get;set;} 
               public Boolean subtask {get;set;} 
               public Integer avatarId {get;set;} 
               public Integer hierarchyLevel {get;set;} 
       
               public Issuetype(JSONParser parser) {
                   while (parser.nextToken() != System.JSONToken.END_OBJECT) {
                       if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
                           String text = parser.getText();
                           if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
                               if (text == 'self') {
                                   self = parser.getText();
                               } else if (text == 'id') {
                                   id = parser.getText();
                               } else if (text == 'description') {
                                   description = parser.getText();
                               } else if (text == 'iconUrl') {
                                   iconUrl = parser.getText();
                               } else if (text == 'name') {
                                   name = parser.getText();
                               } else if (text == 'subtask') {
                                   subtask = parser.getBooleanValue();
                               } else if (text == 'avatarId') {
                                   avatarId = parser.getIntegerValue();
                               } else if (text == 'hierarchyLevel') {
                                   hierarchyLevel = parser.getIntegerValue();
                               } else {
                                   System.debug(LoggingLevel.WARN, 'Issuetype consuming unrecognized property: '+text);
                                   consumeObject(parser);
                               }
                           }
                       }
                   }
               }
           }
           
           public class Links {
               public String self {get;set;} 
       
               public Links(JSONParser parser) {
                   while (parser.nextToken() != System.JSONToken.END_OBJECT) {
                       if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
                           String text = parser.getText();
                           if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
                               if (text == 'self') {
                                   self = parser.getText();
                               } else {
                                   System.debug(LoggingLevel.WARN, 'Links consuming unrecognized property: '+text);
                                   consumeObject(parser);
                               }
                           }
                       }
                   }
               }
           }
           public class Changelog {
               public String id {get;set;} 
       
               public Changelog(JSONParser parser) {
                   while (parser.nextToken() != System.JSONToken.END_OBJECT) {
                       if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
                           String text = parser.getText();
                           if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
                               if (text == 'id') {
                                   id = parser.getText();
                               }  else {
                                   System.debug(LoggingLevel.WARN, 'Changelog consuming unrecognized property: '+text);
                                   consumeObject(parser);
                               }
                           }
                       }
                   }
               }
           }
            public class Attachment {
               public String self;
               public String id;
               public String filename;
               public String created;
               public Integer size;
               public String mimeType;
               public String content;
               public String thumbnail;
           }
           public class Comment {
               public String self;
               public String id;
               public String body;
               public String created;
               public String updated;
               public Boolean jsdPublic;
           }
           public static List<JsonWrapper> parse(String json) {
               System.JSONParser parser = System.JSON.createParser(json);
               return  arrayOfJSON2Apex(parser);
           }
           
           public static void consumeObject(System.JSONParser parser) {
               Integer depth = 0;
               do {
                   System.JSONToken curr = parser.getCurrentToken();
                   if (curr == System.JSONToken.START_OBJECT || 
                       curr == System.JSONToken.START_ARRAY) {
                       depth++;
                   } else if (curr == System.JSONToken.END_OBJECT ||
                       curr == System.JSONToken.END_ARRAY) {
                       depth--;
                   }
               } while (depth > 0 && parser.nextToken() != null);
           }
       
           private static List<FixVersions> arrayOfFixVersions(System.JSONParser p) {
               List<FixVersions> res = new List<FixVersions>();
               if (p.getCurrentToken() == null) p.nextToken();
               while (p.nextToken() != System.JSONToken.END_ARRAY) {
                   res.add(new FixVersions(p));
               }
               return res;
           }
           private static List<JsonWrapper> arrayOfJSON2Apex(System.JSONParser p) {
               List<JsonWrapper> res = new List<JsonWrapper>();
               if (p.getCurrentToken() == null) p.nextToken();
               while (p.nextToken() != System.JSONToken.END_ARRAY) {
                   res.add(new JsonWrapper(p));
               }
               return res;
           }
       */

/////////// Bach apex class wrapper////////////
    //    public class Description {
	// 	public Integer version;
	// 	public String type;
	// 	//public List<Content_Z> content;
	//    }

	// public String expand;
	// public Integer startAt;
	// public Integer maxResults;
	// public Integer total;
	// public List<Issues> issues;

	// public class Issues {
	// 	public String expand;
	// 	public String id;
	// 	public String self;
	// 	public String key;
	// 	public Fields fields;
	// }


	// public class Watches {
	// 	public String self;
	// 	public Integer watchCount;
	// 	public Boolean isWatching;
	// }

	// public class Fields_Y {
	// 	public String statuscategorychangedate;
	// 	public Issuetype issuetype;
	// 	public Object timespent;
	// 	public Object customfield_10030;
	// 	public Project project;
	// 	public List<FixVersions> fixVersions;
	// 	public Object customfield_10033;
	// 	public Object aggregatetimespent;
	// 	public Object customfield_10034;
	// 	public Object resolution;
	// 	public Object customfield_10035;
	// 	public Object customfield_10036;
	// 	public Object customfield_10037;
	// 	public Object customfield_10027;
	// 	public List<FixVersions> customfield_10028;
	// 	public Object customfield_10029;
	// 	public Object resolutiondate;
	// 	public Integer workratio;
	// 	public Object lastViewed;
	// 	public Watches watches;
	// 	public Object customfield_10060;
	// 	public String created;
	// 	public Object customfield_10061;
	// 	public Object customfield_10062;
	// 	public Object customfield_10063;
	// 	public Object customfield_10020;
	// 	public Object customfield_10064;
	// 	public Object customfield_10021;
	// 	public Object customfield_10022;
	// 	public Priority priority;
	// 	public Object customfield_10023;
	// 	public Object customfield_10024;
	// 	public Object customfield_10025;
	// 	public Object customfield_10026;
	// 	public List<FixVersions> labels;
	// 	public Object customfield_10016;
	// 	public Object customfield_10017;
	// 	public Customfield_10018 customfield_10018;
	// 	public String customfield_10019;
	// 	public Object timeestimate;
	// 	public Object aggregatetimeoriginalestimate;
	// 	public List<FixVersions> versions;
	// 	public List<FixVersions> issuelinks;
	// 	public Object assignee;
	// 	public String updated;
	// 	public Status status;
	// 	public List<FixVersions> components;
	// 	public Object customfield_10050;
	// 	public Object customfield_10051;
	// 	public Object timeoriginalestimate;
	// 	public Object customfield_10052;
	// 	public Object customfield_10053;
	// 	public Description description;
	// 	public Object customfield_10054;
	// 	public Object customfield_10010;
	// 	public Object customfield_10055;
	// 	public Object customfield_10056;
	// 	public Object customfield_10057;
	// 	public Object customfield_10014;
	// 	public Object customfield_10015;
	// 	public Object customfield_10005;
	// 	public Object customfield_10049;
	// 	public Object customfield_10006;
	// 	public Object customfield_10007;
	// 	public Object security;
	// 	public Object customfield_10008;
	// 	public Object aggregatetimeestimate;
	// 	public Object customfield_10009;
	// 	public String summary;
	// 	public Assignee creator;
	// 	public List<FixVersions> subtasks;
	// 	public Object customfield_10040;
	// 	public Object customfield_10041;
	// 	public Object customfield_10042;
	// 	public Object customfield_10043;
	// 	public Assignee reporter;
	// 	//public Aggregateprogress aggregateprogress;
	// 	public Object customfield_10044;
	// 	public Object customfield_10045;
	// 	public Object customfield_10001;
	// 	public Object customfield_10046;
	// 	public Object customfield_10002;
	// 	public Object customfield_10047;
	// 	public Object customfield_10003;
	// 	public Object customfield_10048;
	// 	public Object customfield_10004;
	// 	public List<FixVersions> customfield_10039;
	// 	public Object environment;
	// 	public Object duedate;
	// 	//public Aggregateprogress progress;
	// 	public Votes votes;
	// }

	// public class Fields_X {
	// 	public String statuscategorychangedate;
	// 	public Issuetype issuetype;
	// 	public Object timespent;
	// 	public Object customfield_10030;
	// 	public Project project;
	// 	public List<FixVersions> fixVersions;
	// 	public Object customfield_10033;
	// 	public Object customfield_10034;
	// 	public Object aggregatetimespent;
	// 	public Object resolution;
	// 	public Customfield_10035 customfield_10035;
	// 	public Customfield_10035 customfield_10036;
	// 	public Customfield_10037 customfield_10037;
	// 	public Object customfield_10027;
	// 	public List<FixVersions> customfield_10028;
	// 	public Object customfield_10029;
	// 	public Object resolutiondate;
	// 	public Integer workratio;
	// 	public Object lastViewed;
	// 	public Watches watches;
	// 	public Object customfield_10060;
	// 	public Object customfield_10061;
	// 	public String created;
	// 	public Object customfield_10062;
	// 	public Object customfield_10063;
	// 	public Object customfield_10064;
	// 	public Object customfield_10020;
	// 	public Object customfield_10021;
	// 	public Object customfield_10022;
	// 	public Priority priority;
	// 	public Object customfield_10023;
	// 	public Object customfield_10024;
	// 	public Object customfield_10025;
	// 	public Object customfield_10026;
	// 	public List<FixVersions> labels;
	// 	public Object customfield_10016;
	// 	public Object customfield_10017;
	// 	public Customfield_10018 customfield_10018;
	// 	public String customfield_10019;
	// 	public Object aggregatetimeoriginalestimate;
	// 	public Object timeestimate;
	// 	public List<FixVersions> versions;
	// 	public List<FixVersions> issuelinks;
	// 	public Assignee assignee;
	// 	public String updated;
	// 	public Status status;
	// 	public List<FixVersions> components;
	// 	public Object customfield_10050;
	// 	public Object customfield_10051;
	// 	public Object timeoriginalestimate;
	// 	public Object customfield_10052;
	// 	public Description description;
	// 	public Object customfield_10053;
	// 	public Object customfield_10054;
	// 	public Object customfield_10010;
	// 	public Object customfield_10055;
	// 	public Object customfield_10056;
	// 	public Object customfield_10057;
	// 	public Object customfield_10014;
	// 	public Object customfield_10015;
	// 	public Object customfield_10049;
	// 	public Object customfield_10005;
	// 	public Object customfield_10006;
	// 	public Object security;
	// 	public Object customfield_10007;
	// 	public Object customfield_10008;
	// 	public Object customfield_10009;
	// 	public Object aggregatetimeestimate;
	// 	public String summary;
	// 	public Assignee creator;
	// 	public List<FixVersions> subtasks;
	// 	public Object customfield_10040;
	// 	public Object customfield_10041;
	// 	public Object customfield_10042;
	// 	public Assignee reporter;
	// 	public Object customfield_10043;
	// 	//public Aggregateprogress aggregateprogress;
	// 	public Object customfield_10044;
	// 	public Object customfield_10001;
	// 	public Object customfield_10045;
	// 	public List<FixVersions> customfield_10002;
	// 	public Object customfield_10046;
	// 	public Object customfield_10003;
	// 	public Object customfield_10047;
	// 	public Object customfield_10048;
	// 	public Object customfield_10004;
	// 	public List<FixVersions> customfield_10039;
	// 	public Object environment;
	// 	public Object duedate;
	// 	//public Aggregateprogress progress;
	// 	public Votes votes;
	// }

	// public class Fields_W {
	// 	public String statuscategorychangedate;
	// 	public Issuetype issuetype;
	// 	public Object timespent;
	// 	public Object customfield_10030;
	// 	public Project project;
	// 	public List<FixVersions> fixVersions;
	// 	public Object customfield_10033;
	// 	public Object aggregatetimespent;
	// 	public Object customfield_10034;
	// 	public Object resolution;
	// 	public Object customfield_10035;
	// 	public Object customfield_10036;
	// 	public Object customfield_10037;
	// 	public Object customfield_10027;
	// 	public List<FixVersions> customfield_10028;
	// 	public Object customfield_10029;
	// 	public Object resolutiondate;
	// 	public Integer workratio;
	// 	public Watches watches;
	// 	public Object lastViewed;
	// 	public Object customfield_10060;
	// 	public Object customfield_10061;
	// 	public String created;
	// 	public Object customfield_10062;
	// 	public Object customfield_10063;
	// 	public Object customfield_10020;
	// 	public Object customfield_10064;
	// 	public Object customfield_10021;
	// 	public Object customfield_10022;
	// 	public Object customfield_10023;
	// 	public Priority priority;
	// 	public Object customfield_10024;
	// 	public Object customfield_10025;
	// 	public List<FixVersions> labels;
	// 	public Object customfield_10026;
	// 	public Object customfield_10016;
	// 	public Object customfield_10017;
	// 	public Customfield_10018 customfield_10018;
	// 	public String customfield_10019;
	// 	public Object aggregatetimeoriginalestimate;
	// 	public Object timeestimate;
	// 	public List<FixVersions> versions;
	// 	public List<FixVersions> issuelinks;
	// 	public Object assignee;
	// 	public String updated;
	// 	public Status status;
	// 	public List<FixVersions> components;
	// 	public Object customfield_10050;
	// 	public Object timeoriginalestimate;
	// 	public Object customfield_10051;
	// 	public Object customfield_10052;
	// 	public Object customfield_10053;
	// 	public Object description;
	// 	public Object customfield_10054;
	// 	public Object customfield_10010;
	// 	public Object customfield_10055;
	// 	public Object customfield_10056;
	// 	public Object customfield_10057;
	// 	public Object customfield_10014;
	// 	public Object customfield_10015;
	// 	public Object customfield_10049;
	// 	public Object customfield_10005;
	// 	public Object customfield_10006;
	// 	public Object security;
	// 	public Object customfield_10007;
	// 	public Object customfield_10008;
	// 	public Object customfield_10009;
	// 	public Object aggregatetimeestimate;
	// 	public String summary;
	// 	public Assignee creator;
	// 	public List<FixVersions> subtasks;
	// 	public Object customfield_10040;
	// 	public Object customfield_10041;
	// 	public Object customfield_10042;
	// 	public Assignee reporter;
	// 	public Object customfield_10043;
	// 	public Object customfield_10044;
	// 	//public Aggregateprogress aggregateprogress;
	// 	public Object customfield_10001;
	// 	public Object customfield_10045;
	// 	public Object customfield_10046;
	// 	public Object customfield_10002;
	// 	public Object customfield_10047;
	// 	public Object customfield_10003;
	// 	public Object customfield_10048;
	// 	public Object customfield_10004;
	// 	public List<FixVersions> customfield_10039;
	// 	public Object environment;
	// 	public Object duedate;
	// 	//public Aggregateprogress progress;
	// 	public Votes votes;
	// }

	// public class Fields_V {
	// 	public String statuscategorychangedate;
	// 	public Issuetype issuetype;
	// 	public Object timespent;
	// 	public Object customfield_10030;
	// 	public Project project;
	// 	public List<FixVersions> fixVersions;
	// 	public Object customfield_10033;
	// 	public Object aggregatetimespent;
	// 	public Object customfield_10034;
	// 	public Object customfield_10035;
	// 	public Object resolution;
	// 	public Object customfield_10036;
	// 	public Object customfield_10037;
	// 	public Object customfield_10027;
	// 	public List<FixVersions> customfield_10028;
	// 	public Object customfield_10029;
	// 	public Object resolutiondate;
	// 	public Integer workratio;
	// 	public String lastViewed;
	// 	public Watches watches;
	// 	public Object customfield_10060;
	// 	public Object customfield_10061;
	// 	public String created;
	// 	public Object customfield_10062;
	// 	public Object customfield_10063;
	// 	public Object customfield_10064;
	// 	public Object customfield_10020;
	// 	public Object customfield_10021;
	// 	public Object customfield_10022;
	// 	public Object customfield_10023;
	// 	public Priority priority;
	// 	public Object customfield_10024;
	// 	public Object customfield_10025;
	// 	public List<FixVersions> labels;
	// 	public Object customfield_10026;
	// 	public Object customfield_10016;
	// 	public Object customfield_10017;
	// 	public Customfield_10018 customfield_10018;
	// 	public String customfield_10019;
	// 	public Object timeestimate;
	// 	public Object aggregatetimeoriginalestimate;
	// 	public List<FixVersions> versions;
	// 	public List<FixVersions> issuelinks;
	// 	public Object assignee;
	// 	public String updated;
	// 	public Status status;
	// 	public List<FixVersions> components;
	// 	public Object customfield_10050;
	// 	public Object timeoriginalestimate;
	// 	public Object customfield_10051;
	// 	public Object customfield_10052;
	// 	public Description description;
	// 	public Object customfield_10053;
	// 	public Object customfield_10010;
	// 	public Object customfield_10054;
	// 	public Object customfield_10055;
	// 	public Object customfield_10056;
	// 	public Object customfield_10057;
	// 	public Object customfield_10014;
	// 	public Object customfield_10015;
	// 	public Object customfield_10049;
	// 	public Object customfield_10005;
	// 	public Object customfield_10006;
	// 	public Object security;
	// 	public Object customfield_10007;
	// 	public Object customfield_10008;
	// 	public Object aggregatetimeestimate;
	// 	public Object customfield_10009;
	// 	public String summary;
	// 	public Assignee creator;
	// 	public List<FixVersions> subtasks;
	// 	public Object customfield_10040;
	// 	public Object customfield_10041;
	// 	public Object customfield_10042;
	// 	public Object customfield_10043;
	// 	public Assignee reporter;
	// 	//public Aggregateprogress aggregateprogress;
	// 	public Object customfield_10044;
	// 	public Object customfield_10045;
	// 	public Object customfield_10001;
	// 	public Object customfield_10046;
	// 	public Object customfield_10002;
	// 	public Object customfield_10003;
	// 	public Object customfield_10047;
	// 	public Object customfield_10048;
	// 	public Object customfield_10004;
	// 	public List<FixVersions> customfield_10039;
	// 	public Object environment;
	// 	public Object duedate;
	// 	//public Aggregateprogress progress;
	// 	public Votes votes;
	// }

	// public class Fields_Z {
	// 	public String statuscategorychangedate;
	// 	public Issuetype issuetype;
	// 	public Object timespent;
	// 	public Object customfield_10030;
	// 	public Project project;
	// 	public List<FixVersions> fixVersions;
	// 	public Object customfield_10033;
	// 	public Object customfield_10034;
	// 	public Object aggregatetimespent;
	// 	public Object resolution;
	// 	public Object customfield_10035;
	// 	public Object customfield_10036;
	// 	public Object customfield_10037;
	// 	public Object customfield_10027;
	// 	public List<FixVersions> customfield_10028;
	// 	public Object customfield_10029;
	// 	public Object resolutiondate;
	// 	public Integer workratio;
	// 	public String lastViewed;
	// 	public Watches watches;
	// 	public Object customfield_10060;
	// 	public String created;
	// 	public Object customfield_10061;
	// 	public Object customfield_10062;
	// 	public Object customfield_10063;
	// 	public Object customfield_10064;
	// 	public Object customfield_10020;
	// 	public Object customfield_10021;
	// 	public Object customfield_10022;
	// 	public Priority priority;
	// 	public Object customfield_10023;
	// 	public Object customfield_10024;
	// 	public Object customfield_10025;
	// 	public Object customfield_10026;
	// 	public List<FixVersions> labels;
	// 	public Object customfield_10016;
	// 	public Object customfield_10017;
	// 	public Customfield_10018 customfield_10018;
	// 	public String customfield_10019;
	// 	public Object aggregatetimeoriginalestimate;
	// 	public Object timeestimate;
	// 	public List<FixVersions> versions;
	// 	public List<FixVersions> issuelinks;
	// 	public Assignee assignee;
	// 	public String updated;
	// 	public Status status;
	// 	public List<FixVersions> components;
	// 	public Object customfield_10050;
	// 	public Object timeoriginalestimate;
	// 	public Object customfield_10051;
	// 	public Object customfield_10052;
	// 	public Description description;
	// 	public Object customfield_10053;
	// 	public Object customfield_10010;
	// 	public Object customfield_10054;
	// 	public Object customfield_10055;
	// 	public Object customfield_10056;
	// 	public Object customfield_10057;
	// 	public Object customfield_10014;
	// 	public Object customfield_10015;
	// 	public Object customfield_10005;
	// 	public Object customfield_10049;
	// 	public Object customfield_10006;
	// 	public Object security;
	// 	public Object customfield_10007;
	// 	public Object customfield_10008;
	// 	public Object customfield_10009;
	// 	public Object aggregatetimeestimate;
	// 	public String summary;
	// 	public Assignee creator;
	// 	public List<FixVersions> subtasks;
	// 	public Object customfield_10040;
	// 	public Object customfield_10041;
	// 	public Object customfield_10042;
	// 	public Object customfield_10043;
	// 	public Assignee reporter;
	// 	//public Aggregateprogress aggregateprogress;
	// 	public Object customfield_10044;
	// 	public Object customfield_10001;
	// 	public Object customfield_10045;
	// 	public Object customfield_10002;
	// 	public Object customfield_10046;
	// 	public Object customfield_10003;
	// 	public Object customfield_10047;
	// 	public Object customfield_10004;
	// 	public Object customfield_10048;
	// 	public List<FixVersions> customfield_10039;
	// 	public Object environment;
	// 	public Object duedate;
	// 	//public Aggregateprogress progress;
	// 	public Votes votes;
	// }

	// public class StatusCategory {
	// 	public String self;
	// 	public Integer id;
	// 	public String key;
	// 	public String colorName;
	// 	public String name;
	// }

	// public class NonEditableReason {
	// 	public String reason;
	// 	public String message;
	// }

	// public class Customfield_10018 {
	// 	public Boolean hasEpicLinkFieldDependency;
	// 	public Boolean showField;
	// 	public NonEditableReason nonEditableReason;
	// }

	// public class I18nErrorMessage {
	// 	public String i18nKey;
	// 	public List<FixVersions> parameters;
	// }

	// public class Votes {
	// 	public String self;
	// 	public Integer votes;
	// 	public Boolean hasVoted;
	// }

	// public class Content_Z {
	// 	public String type;
	// 	public List<Content> content;
	// }

	// public class Status {
	// 	public String self;
	// 	public String description;
	// 	public String iconUrl;
	// 	public String name;
	// 	public String id;
	// 	public StatusCategory statusCategory;
	// }

	// public class Assignee {
	// 	public String self;
	// 	public String accountId;
	// 	public String emailAddress;
	// 	//public AvatarUrls avatarUrls;
	// 	public String displayName;
	// 	public Boolean active;
	// 	public String timeZone;
	// 	public String accountType;
	// }

	// public class Priority {
	// 	public String self;
	// 	public String iconUrl;
	// 	public String name;
	// 	public String id;
	// }

	// public class Customfield_10035 {
	// 	public String errorMessage;
	// 	public I18nErrorMessage i18nErrorMessage;
	// }

	// public class Customfield_10037 {
	// 	public String languageCode;
	// 	public String displayName;
	// }

	// public class Project {
	// 	public String self;
	// 	public String id;
	// 	public String key;
	// 	public String name;
	// 	public String projectTypeKey;
	// 	public Boolean simplified;
	// 	//public AvatarUrls avatarUrls;
	// }

	// public class Fields {
	// 	public String statuscategorychangedate;
	// 	public Issuetype issuetype;
	// 	public Object timespent;
	// 	public Object customfield_10030;
	// 	public Project project;
	// 	public Object customfield_10033;
	// 	public List<FixVersions> fixVersions;
	// 	public Object aggregatetimespent;
	// 	public Object customfield_10034;
	// 	public Object customfield_10035;
	// 	public Object resolution;
	// 	public Object customfield_10036;
	// 	public Object customfield_10037;
	// 	public Object customfield_10027;
	// 	public List<FixVersions> customfield_10028;
	// 	public Object customfield_10029;
	// 	public Object resolutiondate;
	// 	public Integer workratio;
	// 	public Watches watches;
	// 	public Object lastViewed;
	// 	public Object customfield_10060;
	// 	public String created;
	// 	public Object customfield_10061;
	// 	public Object customfield_10062;
	// 	public Object customfield_10063;
	// 	public Object customfield_10020;
	// 	public Object customfield_10064;
	// 	public Object customfield_10021;
	// 	public Object customfield_10022;
	// 	public Priority priority;
	// 	public Object customfield_10023;
	// 	public Object customfield_10024;
	// 	public Object customfield_10025;
	// 	public Object customfield_10026;
	// 	public List<FixVersions> labels;
	// 	public Object customfield_10016;
	// 	public Object customfield_10017;
	// 	public Customfield_10018 customfield_10018;
	// 	public String customfield_10019;
	// 	public Object aggregatetimeoriginalestimate;
	// 	public Object timeestimate;
	// 	public List<FixVersions> versions;
	// 	public List<FixVersions> issuelinks;
	// 	public Assignee assignee;
	// 	public String updated;
	// 	public Status status;
	// 	public List<FixVersions> components;
	// 	public Object customfield_10050;
	// 	public Object timeoriginalestimate;
	// 	public Object customfield_10051;
	// 	public Object customfield_10052;
	// 	public Object description;
	// 	public Object customfield_10053;
	// 	public Object customfield_10054;
	// 	public Object customfield_10010;
	// 	public Object customfield_10055;
	// 	public Object customfield_10056;
	// 	public Object customfield_10057;
	// 	public Object customfield_10014;
	// 	public Object customfield_10015;
	// 	public Object customfield_10049;
	// 	public Object customfield_10005;
	// 	public Object customfield_10006;
	// 	public Object security;
	// 	public Object customfield_10007;
	// 	public Object customfield_10008;
	// 	public Object aggregatetimeestimate;
	// 	public Object customfield_10009;
	// 	public String summary;
	// 	public Assignee creator;
	// 	public List<FixVersions> subtasks;
	// 	public Object customfield_10040;
	// 	public Object customfield_10041;
	// 	public Object customfield_10042;
	// 	public Assignee reporter;
	// 	public Object customfield_10043;
	// 	public Object customfield_10044;
	// 	//public Aggregateprogress aggregateprogress;
	// 	public Object customfield_10001;
	// 	public Object customfield_10045;
	// 	public Object customfield_10046;
	// 	public Object customfield_10002;
	// 	public Object customfield_10047;
	// 	public Object customfield_10003;
	// 	public Object customfield_10048;
	// 	public Object customfield_10004;
	// 	public List<FixVersions> customfield_10039;
	// 	public Object environment;
	// 	public Object duedate;
	// 	//public Aggregateprogress progress;
	// 	public Votes votes;
	// }

	// public class FixVersions {
	// }

	// public class Content {
	// 	public String type;
	// 	public String text;
	// }

	// public class Issuetype {
	// 	public String self;
	// 	public String id;
	// 	public String description;
	// 	public String iconUrl;
	// 	public String name;
	// 	public Boolean subtask;
	// 	public Integer avatarId;
	// 	public Integer hierarchyLevel;
	// }

	
	// public static JsonWrapper parse(String json) {
	// 	return (JsonWrapper) System.JSON.deserialize(json, JsonWrapper.class);
	// }
}