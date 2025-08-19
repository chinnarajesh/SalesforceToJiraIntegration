public with sharing class BatchJsonWrapper {
    public class Status {
		public String self;
		public String description;
		public String iconUrl;
		public String name;
		public String id;
		public StatusCategory statusCategory;
	}

	public class Assignee {
		public String self;
		public String accountId;
		public String emailAddress;
		//public AvatarUrls avatarUrls;
		public String displayName;
		public Boolean active;
		public String timeZone;
		public String accountType;
	}

	public class Description {
		public Integer version;
		public String type;
		public List<Content_Z> content;
	}

	public String expand;
	public Integer startAt;
	public Integer maxResults;
	public Integer total;
	public List<Issues> issues;

	public class Priority {
		public String self;
		public String iconUrl;
		public String name;
		public String id;
	}

	public class Issues {
		public String expand;
		public String id;
		public String self;
		public String key;
		public Fields fields;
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

	public class Project {
		public String self;
		public String id;
		public String key;
		public String name;
		public String projectTypeKey;
		public Boolean simplified;
		//public AvatarUrls avatarUrls;
	}

	public class StatusCategory {
		public String self;
		public Integer id;
		public String key;
		public String colorName;
		public String name;
	}

	public class Fields {
		public String statuscategorychangedate;
		public Issuetype issuetype;
		public Object timespent;
		public Object customfield_10030;
		public Project project;
		public List<FixVersions> fixVersions;
		public Object customfield_10033;
		public Object customfield_10034;
		public Object aggregatetimespent;
		public Object customfield_10035;
		public Object resolution;
		public Object customfield_10036;
		public Object customfield_10037;
		public Object customfield_10027;
		public List<FixVersions> customfield_10028;
		public Object customfield_10029;
		public Object resolutiondate;
		public Integer workratio;
		public String lastViewed;
		public Watches watches;
		public Object customfield_10060;
		public String created;
		public Object customfield_10061;
		public Object customfield_10062;
		public Object customfield_10063;
		public Object customfield_10064;
		public Object customfield_10020;
		public Object customfield_10021;
		public Object customfield_10022;
		public Priority priority;
		public Object customfield_10023;
		public Object customfield_10024;
		public Object customfield_10025;
		public List<FixVersions> labels;
		public Object customfield_10026;
		public Object customfield_10016;
		public Object customfield_10017;
		public Customfield_10018 customfield_10018;
		public String customfield_10019;
		public Object timeestimate;
		public Object aggregatetimeoriginalestimate;
		public List<FixVersions> versions;
		public List<FixVersions> issuelinks;
		public Assignee assignee;
		public String updated;
		public Status status;
		public List<FixVersions> components;
		public Object customfield_10050;
		public Object timeoriginalestimate;
		public Object customfield_10051;
		public Object customfield_10052;
		public Object customfield_10053;
		public Description description;
		public Object customfield_10010;
		public Object customfield_10054;
		public Object customfield_10055;
		public Object customfield_10056;
		public Object customfield_10057;
		public Object customfield_10014;
		public Object customfield_10015;
		public Object customfield_10005;
		public Object customfield_10049;
		public Object customfield_10006;
		public Object security;
		public Object customfield_10007;
		public Object customfield_10008;
		public Object aggregatetimeestimate;
		public Object customfield_10009;
		public String summary;
		public Assignee creator;
		public List<FixVersions> subtasks;
		public Object customfield_10040;
		public Object customfield_10041;
		public Object customfield_10042;
		public Object customfield_10043;
		public Assignee reporter;
		public Aggregateprogress aggregateprogress;
		public Object customfield_10044;
		public Object customfield_10001;
		public Object customfield_10045;
		public Object customfield_10002;
		public Object customfield_10046;
		public Object customfield_10047;
		public Object customfield_10003;
		public Object customfield_10004;
		public Object customfield_10048;
		public List<FixVersions> customfield_10039;
		public Object environment;
		public Object duedate;
		public Aggregateprogress progress;
		public Votes votes;
	}

	public class NonEditableReason {
		public String reason;
		public String message;
	}

	public class FixVersions {
	}

	public class Customfield_10018 {
		public Boolean hasEpicLinkFieldDependency;
		public Boolean showField;
		public NonEditableReason nonEditableReason;
	}

	 public class Content {
	 	public String type;
	 	public String text;
	 }

	public class Issuetype {
		public String self;
		public String id;
		public String description;
		public String iconUrl;
		public String name;
		public Boolean subtask;
		public Integer avatarId;
		public Integer hierarchyLevel;
	}

	public class Votes {
		public String self;
		public Integer votes;
		public Boolean hasVoted;
	}

	public class Content_Z {
		public String type;
		public List<Content> content;
	}


	// public class AvatarUrls {
	// 	public String 48x48;
	// 	public String 24x24;
	// 	public String 16x16;
	// 	public String 32x32;
	// }
	public static BatchJsonWrapper parse(String json) {
		return (BatchJsonWrapper) System.JSON.deserialize(json, BatchJsonWrapper.class);
	}


}