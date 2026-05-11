import { LightningElement, api, track } from 'lwc';
import searchAccounts from '@salesforce/apex/ContactAccountController.searchAccounts';

export default class AccountLookupModal extends LightningElement {

    @api region;
    @track accounts = [];
    selectedAccount;

    handleSearch(event){

        const searchKey = event.target.value;

        searchAccounts({
            searchKey : searchKey,
            region : this.region
        })
        .then(result=>{
            this.accounts = result;
        })
        .catch(error=>{
            console.error(error);
        });

    }

    handleSelect(event){

        const accId = event.target.value;

        this.selectedAccount = this.accounts.find(acc => acc.Id === accId);

    }

    confirmSelection(){

        const selectedEvent = new CustomEvent('accountselected',{
            detail : this.selectedAccount
        });

        this.dispatchEvent(selectedEvent);

    }

    closeModal(){

        this.dispatchEvent(new CustomEvent('close'));

    }

}