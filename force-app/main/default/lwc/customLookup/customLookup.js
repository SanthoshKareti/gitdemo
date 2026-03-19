import { LightningElement, track, wire } from 'lwc';
import getAccounts from '@salesforce/apex/CustomLookupHelper.getAccounts';

export default class CustomLookup extends LightningElement {
@track data;
@track columns = [
    {label : 'LastName', fieldName : 'LastName', type : 'text',  editable : true},
    {label : 'Firstname', fieldName : 'FirstName', type : 'text', editable : true},
    {label : 'Account', fieldName : 'AccountId', type : 'lookup', editable : false,
     typeAtrributes : 
     {
        objectname : 'Contact',
        fieldname : {fieldName : 'AccountId'},
        url : {fieldName : 'url'},
        label : {fieldName : 'Name'},
        target : '_self',
        value : {fieldName : 'AccountId'},
        context : {fieldName : 'Id'}
     }
    }
];

@wire(getAccounts) getCons({data, error}){
    if(data){
        this.data = data;
        console.log(JSON.stringify(data));
        this.data = this.data.map((record) => {
            return{
                ...record,
                'Contact' : 'Contact',
                'AccountLookup' : 'AccountId',
                'url' : '/'+ record.AccountId,
                'Name' : record.LastName,
            }
        });
        console.log('data'+JSON.stringify(this.data));
    }else{
        this.data = undefined;
        console.log('error'+JSON.stringify(error));
    }
    console.log('columns'+JSON.stringify(this.columns));
}
}