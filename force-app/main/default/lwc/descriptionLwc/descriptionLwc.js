import { LightningElement,api} from 'lwc';
import Description from '@salesforce/schema/Case.Description';
import Description_field from '@salesforce/schema/ITSM_Release__c.Description__c';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
export default class DescriptionLwc extends LightningElement {
    fields = [Description,Description_field];

    modeName ='view';
    @api recordId;
    @api objectApiName;
    handleSubmit(event){
        event.preventDefault();
        const fields=event.detail.fields;
        console.log('fields',fields);
        this.template.querySelector('lightning-record-form').submit(fields);
    }
    handleSuccess(event) {
        console.log('fields');
        const evt = new ShowToastEvent({
            title: "record updated",
            message: "Record ID: " + event.detail.id,
            variant: "success"
        });
        this.dispatchEvent(evt);
    }
}