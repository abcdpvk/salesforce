import { LightningElement, api, track } from 'lwc';
import getContactDetails from '@salesforce/apex/ContactAccountController.getContactDetails';

export default class Practice_ContactUpdate extends LightningElement {

    @api recordId;

    @track contact;
    @track accountName;

    region;
    showModal = false;

    connectedCallback() {

        console.log('Record Id:', this.recordId);

        if(this.recordId){

            getContactDetails({ contactId: this.recordId })

            .then(result => {

                console.log('Contact Data', result);

                this.contact = result;
                this.accountName = result.Account ? result.Account.Name : '';
                this.region = result.Region__c;

            })

            .catch(error => {
                console.error('Apex Error', error);
            });

        }

    }

    openModal(){
        this.showModal  = true;
    }

    closeModal(){
        this.showModal = false;
    }

}