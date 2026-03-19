import { LightningElement,wire,track } from 'lwc';
import getAccounts from '@salesforce/apex/AccountsData.getAccountData';
export default class AccountDataTable extends LightningElement {
    @track accountList;
    @track columns=[
        {label:'Name', fieldName:'Name'},
        {label:'ID', fieldName:'Id'}
    ];
    @wire(getAccounts)setGetAccounts({data, error}){
        if(data){
            this.accountList=data;
            console.log('Account details:'+JSON.stringify(data));
        }else if(error){
            console.log('There is an error for getting account details:'+JSON.stringify(error));
        }
    }
}