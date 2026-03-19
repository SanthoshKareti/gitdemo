import { LightningElement, api, track } from 'lwc';

export default class LookupHelper extends LightningElement {
    @api fieldName;
    @api object;
    @api urlValue;
    @api labelName;
    @api urlTarget;
    @track showLookup ;
    @api value;
    @api context;

    connectedCallback(){
        console.log('url'+this.urlValue+'name'+this.labelName+'jhj'+this.object);
    }

    handleChange(event){
        console.log('eventDetails'+event.detail);
    }

    handleClick(){
        this.showLookup = true;
    }

    renderedCallback(){
        let container = this.template.querySelector('div.container');
        container?.focus();
 
        window.addEventListener('click', (evt) => {
           if(container == undefined){
               this.showLookup = false;
           }
        });
    }

}