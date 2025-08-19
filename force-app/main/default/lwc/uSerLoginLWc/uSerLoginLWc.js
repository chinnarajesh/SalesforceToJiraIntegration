import { LightningElement,track } from 'lwc';
import submitScoreAction from '@salesforce/apex/JiraCredentials.submitScoreAction';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
export default class USerLoginLWc extends LightningElement {
    @track jiraObUser;
    @track jiraObURL;
    @track jiraObAPIToken;

    scoreHandleChange(event){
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
    submitScoreAction({UserName:this.jiraObUser,JiraUrl:this.jiraObURL,JiraApiToken:this.jiraObAPIToken})
    .then(result=>{
        this.scoreRecoreId = result.Id;
        const toastEvent = new ShowToastEvent({
            title:'Success!',
            message:'Record created successfully',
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