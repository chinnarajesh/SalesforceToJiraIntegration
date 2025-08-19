import { LightningElement,track} from 'lwc';
import submitScoreAction from '@salesforce/apex/JiraCredentials.submitScoreAction';
import syncprojects from '@salesforce/apex/JiraRestApiclass.syncprojects';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class JiraCredentials extends LightningElement {
    @track jiraObUser;
    @track jiraObURL;
    @track jiraObAPIToken;

    @track customFormModal = false; 
    @track projects;

    @track getallprojects;
    @track jiradata;
    @track error;
  
    
    handleClick(){
        this.projects=false;
        syncprojects({})
        .then(result => {    
			//this.getallprojects = result.id;
			//this.error = undefined;
            window.console.log('##result'+result);
		})
		.catch(error => {
            window.console.log('eorr++++++'+error.body);
			this.error = error;
			//this.getallprojects = undefined;
            //window.console.log('eorr'+this.error);
		})
	} 
    customShowModalPopup() { 
        this.customFormModal = true;
    }
    customHideModalPopup() {      
        this.customFormModal = false;
    }
    syncprojects(){
  this.projects=true;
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
    }
    submitAction(){
    this.customFormModal = false;
    submitScoreAction({UserName:this.jiraObUser,JiraUrl:this.jiraObURL,JiraApiToken:this.jiraObAPIToken})
    .then(result=>{
        this.scoreRecoreId = result.Id;
        const toastEvent = new ShowToastEvent({
            title:'Success!',
            message:'Authentication created successfully',
            variant:'success'
          });
          this.dispatchEvent(toastEvent);
    })
    .catch(error =>{
       this.errorMsg=error.message;
       window.console.log(this.error);
    });
 }
}