import { LightningElement,track,api,wire} from 'lwc';
import { NavigationMixin } from 'lightning/navigation';

export default class HelloWorld extends LightningElement {
    @track dynamicGreeting = "World";
    greetingChangeHandler(event){
        this.dynamicGreeting = event.target.value;

    }

    @track url = '/0015i00000ApEwxAAF';
    @track label = 'Namesh';
    @track target = '_self';

    @track value;
  @track options= [
    { label: 'QUANTITY', value: 'QUANTITY' },
    { label: 'LIST UNIT PRICE', value: 'LIST UNIT PRICE' },
    { label: 'ADDITIONAL DISC', value: 'ADDITIONAL DISC' },
    { label: 'NET UNIT PRICE', value: 'NET UNIT PRICE' },
    { label: 'NET TOTAL', value: 'NET TOTAL' },
  ];
  @track allValues=[];
  @track optionsMaster=[
    { label: 'QUANTITY', value: 'QUANTITY' },
    { label: 'LIST UNIT PRICE', value: 'LIST UNIT PRICE' },
    { label: 'ADDITIONAL DISC', value: 'ADDITIONAL DISC' },
    { label: 'NET UNIT PRICE', value: 'NET UNIT PRICE' },
    { label: 'NET TOTAL', value: 'NET TOTAL' },
  ];

  handleChange(event)
  {
    this.value=event.target.value;
    if(!this.allValues.includes(this.value))
      this.allValues.push(this.value);
      this.modifyOptions();
  }

  handleRemove(event)
  {
    this.value='';
    const valueRemoved=event.target.name;
    this.allValues.splice(this.allValues.indexOf(valueRemoved),1);
    this.modifyOptions();
  }

  modifyOptions()
  {
    this.options=this.optionsMaster.filter(elem=>{
      if(!this.allValues.includes(elem.value))
        return elem;
    })
}
}