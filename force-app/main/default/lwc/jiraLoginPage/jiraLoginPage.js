import { LightningElement } from 'lwc';
import customObject from '@salesforce/schema/Jira_credentials__c';
import Username from '@salesforce/schema/Jira_credentials__c.Jira_UserName__c';
import password from '@salesforce/schema/Jira_credentials__c.Jira_Password__c';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
export default class JiraLoginPage extends LightningElement {
 
    objectApiName = customObject;
    fields = [Username, password];
    handleSuccess(event) {
        
        const toastEvent = new ShowToastEvent({
            title: "created record",
            message: "Record ID: " + event.detail.id,
            variant: "success"
        });
        this.dispatchEvent(toastEvent);
   }
}