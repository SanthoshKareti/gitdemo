import { LightningElement,track,wire,api } from 'lwc';
//import getQleDetails from '@salesforce/apex/MassEditHandler.getQleDetails';
import getQleFieldSet from '@salesforce/apex/MassEditHandler.getQleFieldSet';
import { refreshApex } from '@salesforce/apex';
import updateQuoteLines from '@salesforce/apex/MassEditHandler.updateQuoteLines';
import { NavigationMixin } from 'lightning/navigation';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
export default class MassEditor extends NavigationMixin(LightningElement) {
  areDetailsVisible=true;
    @track data;
    @track getQuoteLineData;
    @track options= [];
    @track allValues=[];
    @track optionsMaster=[];
    @track draftValues=[];
    @track refinedOptions=[];
    @track pickListValueMap=[];
    @track test;
    @api recordId;
    @track labMap;
    @track typeMap;
    @track columns=[];
    @track finalData = [];
    


    

   /*@wire(getQleDetails,{quoteId : '$recordId'})getQle({error,data}){
        if(data){

            
            this.data=data;
                       
        }
        else if(error){
            this.data = undefined;
        }
    }*/
    
    //to get string of multiselect picklist
    @wire(getQleFieldSet,{quoteId : '$recordId'})getSetField({error,data}){
      if(data){
          console.log('done');
          console.log(JSON.stringify(data));
          this.data = data.lineList;
          this.labMap = data.wrapLabelMap;
          console.log(JSON.stringify(this.labMap));
          this.typeMap=data.wrapTypeMap;
          this.pickListValueMap = data.picklistValueMap;
          console.log(JSON.stringify(this.pickListValueMap));
          console.log('map'+JSON.stringify(this.pickListValueMap['License_Type__c']));
          let option = [];
          this.value='';
          this.allValues.length=0;
          this.options.length=0;
          this.columns.length=0;
          this.columns=[
            { label: 'Product', fieldName: 'SBQQ__ProductName__c',type: 'text' },
            { label: 'Product Code', fieldName: 'SBQQ__ProductCode__c', type: 'text'}

         ];
          this.options.push({label: "All", value: "All"});
          
          for(let key in this.labMap){
            console.log('map'+key);
            option.push({
              label: this.labMap[key], value: key
            });
          }
          this.optionsMaster = option;
          this.options = this.options.concat(option);
          //this.options = [...this.options,options];
          
          console.log('options'+JSON.stringify(this.options));
          console.log('master'+JSON.stringify(this.optionsMaster));
      }
      
  }
  /*connectedCallback(){
    //refreshApex(this.getSetField);
    this.options = [];
  }*/
    @track value;
    handleChange(event)
    {
      console.log("ham:"+JSON.stringify(this.options));
      this.value=event.target.value;
      if(!this.allValues.includes(this.labMap[this.value])){
        this.allValues.push(this.labMap[this.value]);
         
        if(this.value==="All"){
            this.allValues=this.optionsMaster.map(item => item.label);
            console.log(JSON.stringify(this.allValues));
            this.columns.length=2;
            this.columns = [...this.columns];         
            let fieldApiName;
            this.optionsMaster.forEach((valu)=>{
              fieldApiName = valu.value+'list';
              if(this.typeMap[valu.value] === 'picklist'){
                let picklistArray = this.pickListValueMap[valu.value];
                console.log('picklist if block'+picklistArray);
                let picklistoptions = [];
                picklistArray.forEach((item)=>{
                  picklistoptions.push({ label: item, value: item });
                });
                this.data.forEach((item) => {
                  let returnItem = {};
                  returnItem[fieldApiName] = picklistoptions;
                  returnItem['onBoxChange'] = 'onComboBoxChange';
                  let finalItem = {
                    ...item,
                    ...returnItem
                  }
                  this.finalData.push(finalItem);
                  console.log('final'+JSON.stringify(finalItem)+typeof(item));
                });
                this.data = this.finalData;
                console.log('added picklist'+JSON.stringify(this.data));
                console.log('lists'+JSON.stringify(picklistoptions));
                  this.columns = [...this.columns,{
                  label: this.labMap[valu.value], fieldName: valu.value, type: this.typeMap[valu.value], editable: true,
                  wrapText : true,
                  typeAttributes:
                  {
                  placeholder: 'Choose License',
                  options : {fieldName : fieldApiName}
                  , value : {fieldName: valu.value } // default value for picklist
                  , context : {fieldName: 'Id' } 
               }
                }];
                console.log(JSON.stringify(picklistoptions)+'test');
              }else{
              this.columns = [...this.columns,{
                label: this.labMap[valu.value], fieldName: valu.value, type: this.typeMap[valu.value], editable: {fieldName: valu.value}
              }];
            }
            });
             this.options =[];
             console.log("all added"+this.options);
        }
        else{
          console.log("all values",JSON.stringify(this.allValues));
          this.columns = [...this.columns,{
            label: this.labMap[this.value], fieldName: this.value, type: this.typeMap[this.value], editable: {fieldName: this.value}
          }];
          this.modifyOptions();
          if(this.options.length>=1){
          this.options.unshift({label: "All", value: "All"});
          }
        }
        console.log(JSON.stringify(this.columns));
        
      }
    }

    handleRemove(event)
    {
    
      this.value='';
      const valueRemoved=event.target.name;
      console.log("removedVal"+valueRemoved);
      
      //console.log(columnRemoved);
      console.log(valueRemoved);
      
      this.allValues.splice(this.allValues.indexOf(valueRemoved),1);
      let removedColumn = this.columns.find((obj) => {return(obj.label === valueRemoved)});
      console.log(JSON.stringify(removedColumn));
      this.columns.splice(this.columns.indexOf(removedColumn),1);
      this.columns = [...this.columns];
      console.log(JSON.stringify(this.columns));
       
      if(this.options.length===0){
        
        console.log("if block");
        this.options = [...[{label: "All", value: "All"},
                        {label : valueRemoved, value : removedColumn.fieldName}]];
      }else {console.log("else block"+this.allValues);
              this.modifyOptions();
              this.options.unshift({label: "All", value: "All"});
            }
    }
  
    modifyOptions()
    {
      console.log('modify');
      
      this.options=this.optionsMaster.filter(elem=>{
        if(!this.allValues.includes(elem.label))
          return elem;
      })
  }
 async OnSave(){
    console.log('sfsf:');
    const dt = this.template.querySelector('c-custom-data-types').draftValues;
    console.log(JSON.stringify(dt));
    //let ff=dt.getSelectedRows();
   //let selectedRows= this.template.querySelectorAll('lightning-datatable').getSelectedRows();
   // console.log('Selected Rows:'+JSON.stringify(ff));
    //console.log(JSON.stringify(this.data));

    /*await updateQuoteLines({ jsonLineData: JSON.stringify(dt) })
            .then((result) => {
              console.log('Sucessfully uploaded');
              console.log(this.recordId);
              const evt = new ShowToastEvent({
                  title: "save",
                  message: "Successfully Saved",
                  variant: "Success",
              });
              this.dispatchEvent(evt);
                
                
            })
            .catch((error) => {
                this.error = error;
                console.log('Sucessfully Failed');
                
            });*/
             
  }
  
  Next(){
          let link = '/apex/sbqq__sb?id='+this.recordId;
          this[NavigationMixin.Navigate]({
          type: 'standard__webPage',
          attributes: {
              url: link
          },

          });
           //navigation for VF page 
          var evt = new CustomEvent('done',{
            detail:{},
            bubbles:true,
          });
          this.dispatchEvent(evt);
  }
  OnCancel(){
    
          console.log("cancel");
          console.log("selectedRow:");
   
          let link = '/apex/sbqq__sb?id='+this.recordId;

          this[NavigationMixin.Navigate]({
          type: 'standard__webPage',
          attributes: {
              url: link
          },

          });
      


    var evt = new CustomEvent('done',{
      detail:{},
      bubbles:true,
    });
    this.dispatchEvent(evt);
    
   console.log('close');
  }
  
}