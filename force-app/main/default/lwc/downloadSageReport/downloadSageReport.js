import { LightningElement, api } from 'lwc';
import { NavigationMixin } from "lightning/navigation";
import createCSVFile from '@salesforce/apex/TestCSVExport.createCSVFile';
import { ShowToastEvent } from "lightning/platformShowToastEvent";

export default class DownloadSageReport extends NavigationMixin(LightningElement) {

    @api invoke(){

        /*this[NavigationMixin.Navigate]({
            type: "standard__recordPage",
            attributes: {
              recordId: "068J300000Ck1MiIAJ",
              objectApiName: "ContentVersion", // objectApiName is optional
              actionName: "view",
            },
          });*/

          createCSVFile()
          .then((result) => {console.log('successfull');
            const event = new ShowToastEvent({
              title: "Export file created",
              message:
                "Please navigate to the library to find the document.",
            });
            this.dispatchEvent(event);

          })
          .catch((error) => console.log('error ' + error));
        
    }
}