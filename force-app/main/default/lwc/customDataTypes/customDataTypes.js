import LightningDatatable from 'lightning/datatable';
import customLookupDataType from './customLookupDataType.html';
import customPicklist from './customPicklist.html';
import customPicklistEdit from './customPicklistEdit.html';

export default class CustomDataTypes extends LightningDatatable {
    //for customPicklist
    static customTypes = {
        picklist : {
            template : customPicklist,
            editTemplate: customPicklistEdit,
            standardCellLayout : true,
            typeAttributes : ['label','value','placeholder','options']
        },

    }

}