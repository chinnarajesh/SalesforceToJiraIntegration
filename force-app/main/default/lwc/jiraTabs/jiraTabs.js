import { LightningElement,track,wire} from 'lwc';
import submitScoreAction from '@salesforce/apex/JiraCredentials.submitScoreAction';
import postCallOutMethod from '@salesforce/apex/JiraRestApiCalloutBase.postCallOutMethod';
//import syncprojects from '@salesforce/apex/JiraRestApiclass.syncprojects';
import submitmapping from '@salesforce/apex/JiraCredentials.submitmapping';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

import mappingdata from '@salesforce/apex/JiraCredentials.getjiramapping';
import {refreshApex} from '@salesforce/apex';
import getCustom from '@salesforce/apex/JiraCredentials.getCustomSettings';
//import germapping from '@salesforce/apex/JiraCredentials.getcustommapping';
import getallprojects from '@salesforce/apex/JiraCredentials.getProjects';
export default class JiraTabs extends LightningElement {
    @track Allprojects;
    @track TypeOptions;
    @wire(getallprojects) wiredprojects(value){
        this.wiredRecords = value;
    const { data, error } = value;
      if(data){
          let options=[];
         data.forEach(function(element){
             options.push(element.value);
             this.TypeOptions=options;
             console.log('alldata'+JSON.stringify(this.TypeOptions));
            });
      }
      else if(error){
          this.error=error;
          this.Allprojects=undefined;
      }
    }
    handleTypeChange(event){
        if(event.target.name==='types'){
       this.projectname = event.target.value;
       console.log('dddff'+this.projectname);
        }
    }
   @track wrapperdata;
    @track Username;
    @track button;
    @track showmessage;
    @track customsettings;
    @track custommapping;
    @track objectmodel;
    @track objectfields;
    @track recorddata;
    @track sfdctypes;
    @track rcordtype;
    @track projectsdata;
    @track ProjectTypes;
    @track scoreRecoreId;

    @track jiraObUser;
    @track jiraObURL;
    @track jiraObAPIToken;
    @track jiraObKey;
    @track Salesforceproject;

    @track jiratype;
    @track SfdcType;

    @track customFormModal = false; 
    @track projects;

    @track getallprojects;
    @track jiradata;
    @track error;
    
    @track mappingrecord;
   @wire(mappingdata) metadata(value){
       this.mappingrecord=value;
       const {data,error}=value;
       if(data){
           console.log('&&&&'+JSON.stringify(data));
           this.custommapping=data;
           if(JSON.stringify(this.custommapping)==='[]'){
            this.showmappingdetails=true;
            this.objectmodel=true;
            this.objectmappingbutton=true;
           }
           else if(JSON.stringify(this.custommapping)!=='[]'){
               this.showmappingdetails=false;
           }
       }
       else if(error){
           this.error=error;
           this.custommapping=undefined;
       }
   }
   @track wirerecord;
   @track integrationdata;
   @wire(getCustom) customsettingsdata(value){
       this.wirerecord=value;
       const {data,error}=value;
        if(data){
            console.log('###'+JSON.stringify(data));
            this.integrationdata=data;
            console.log('integrationdata####'+JSON.stringify(this.integrationdata));
            this.CustomObject=true;
        if(JSON.stringify(this.integrationdata)==='{}'){
            this.showmessage=true;
            this.customFormModal=true;
            this.CustomObject=false;
            this.paragraffalse=true;
        }else if(JSON.stringify(this.integrationdata)!=='{}'){
           this.showmessage=false;
        }
        console.log('@@@@@'+this.integrationdata);
        this.error = undefined;
        }  else if (error) {
            this.error = error;
            this.integrationdata = undefined;
        }
    }
    @track selectedjira;
    customShowModalPopup(event) { 
        this.selectedjira=this.wirerecord;
        console.log('selecteddata'+this.selectedjira);
        this.objectfields=event.target.dataset.name;
        console.log('###'+this.objectfields);
        if(this.objectfields==='jiracreds'){
        this.paragraffalse=true;
        this.customFormModal = true;
        this.CustomObject=false;
        }
        if(this.objectfields==='fileds'){
            this.objectmodel=true;
            this.mappingobject=true;
            this.objectmappingbutton=true;
        }
    }
    handleClick(){
        console.log('method call'+this.integrationdata.Jira_URL__c);
        this.button=true;
        this.Loading=true;
        let endpointUrl = this.integrationdata.Jira_URL__c+'/rest/api/2/project/';
        let method = 'GET';
        let interRecordType ='getproject';
        let interOperation = 'insertprojects';
        let setbody ='hfkjsdfh';
        let interId ='84753487';
        postCallOutMethod({interRecordType :interRecordType,interOperation:interOperation,method:method,endpointUrl:endpointUrl,setbody:setbody,interId:interId})
       //syncprojects({})
       .then(result => {    
            window.console.log('##result'+result);
            const toastEvent = new ShowToastEvent({
                title:'Success!',
                message:'Projects Synchronized successfully',
                variant:'success'
              });
              this.dispatchEvent(toastEvent);
              this.Loading=false;
              this.button=false;
		})
		.catch(error => {
            window.console.log('eorr++++++'+error.body);
		})
	} 
    HandleChange(event){
        if(event.target.name === 'jirauser'){
            this.jiraObUser=event.target.value;
        }
        if(event.target.name === 'jiraURL'){
            this.jiraObURL=event.target.value;
        }
        if(event.target.name === 'jiraAPIToken'){
            this.jiraObAPIToken=event.target.value;
        }
        if(event.target.name==='jiraprojectkey'){
            this.jiraObKey=event.target.value;
        }
        if(event.target.name==='jiraMappingsalesforceProject'){
            this.Salesforceproject=event.target.value;
        }
        
    }
    changeHandler(event){
    if(event.target.name==='optionSelect'){
      this.jiratype=event.target.value;
    }
     if(event.target.name==='optionSelecttwo'){     
      this.SfdcType=event.target.value;
     }
    }
    @track dataresult;

    submitAction(){
    this.objectmappingbutton=false;
    submitmapping({jiratype:this.jiratype,SfdcType:this.SfdcType,JiraProjectkey:this.jiraObKey,SalesforceProject:this.Salesforceproject})
    .then(result=>{
        this.dataresult = result;
        this.mappingobject=false;
        this.objectmodel=false;
        const toastEvent = new ShowToastEvent({
            title:'Success!',
            message:'Mapping is created successfully',
            variant:'success'
          });
          this.dispatchEvent(toastEvent);
          return refreshApex(this.mappingrecord);
        })
    .catch(error =>{
       this.errorMsg=error.message;
       window.console.log(this.error);
    });
 }
 @track objectdata;
 SubmitesecondAction(){
    this.paragraffalse=false;
    submitScoreAction({UserName:this.jiraObUser,JiraUrl:this.jiraObURL,JiraApiToken:this.jiraObAPIToken})
      .then(result=>{
        this.objectdata = result;
        this.CustomObject=true;
        this.customFormModal = false;
        const toastEvent = new ShowToastEvent({
            title:'Success!',
            message:'Authentication is Completed!',
            variant:'success'
          });
          console.log('result'+JSON.stringify(this.wirerecord));
          this.dispatchEvent(toastEvent);
          console.log('%%%%%%'+JSON.stringify(this.wirerecord));
         return refreshApex(this.wirerecord);
    })
    .catch(error =>{
       this.errorMsg=error.message;
       window.console.log('erroe'+this.error);
    });
   }
 handelrefresh(){
    window.location.reload();
 }
 canselpopupmodel(){
    this.CustomObject=true;
    this.customFormModal = false;
    this.paragraffalse=false;
 }
 canselpopupmodeltwo(){
    this.objectmodel=false;
    this.mappingobject=false;
    this.objectmappingbutton=false;
 }
}