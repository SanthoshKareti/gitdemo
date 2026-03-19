import { api, LightningElement, track } from 'lwc';

export default class ProductCard extends LightningElement {

    _product;
    @track count=0;
    @track quantityButton=false;
    @track showAddToCartButton=true;
    selectedProducts=[];
    @api recordId;
    @api recId;
    @api
    get product(){
        return this._product;
    }
    set product(value){
        this._product={id:value.id, 
                       name : value.Name, 
                       pictureUrl : value.picture_url__c, 
                       ProductCod : value.ProductCode,
                       price      : value.price__c
                      };
       console.log('detail data:'+ JSON.stringify(this._product));
    }
    decrement(){
        if(this.count>0){
            this.count--;
        }
    }
    increment(){
         this.count++;
    }
    handleProductSelected(event){
        console.log('product id'+this.recId);
        this.showAddToCartButton=false;
        this.quantityButton=true;
        /*let titleData = '[title='+
        
        const proData= this.template.querySelector(_product.ProductCod);
        console.log('detail data:'+proData);*/
       this.dispatchEvent(new CustomEvent('cartdata',{detail : this.recId}));

       
    }
    
}