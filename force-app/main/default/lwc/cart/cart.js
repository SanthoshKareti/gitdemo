import { LightningElement, track, wire } from 'lwc';
import getProducts from '@salesforce/apex/ListOfProducts.proList'
export default class Cart extends LightningElement {

    cartdetail;
    itemsInCart = [];
    cartProducts=[];
    @wire(getProducts) Products({data, error}){
        this.cartProducts=data;
    }
    checkOuthandler(){
        console.log('data:'+JSON.stringify(this.Products));
    }  
    cartDataDisplay(event){
        this.cartdetail=event.detail;
        console.log('cart product id:'+this.cartdetail);
        let item = this.cartProducts.find(element => {
            return element.Id === this.cartdetail;
        });
        this.itemsInCart.push(item);
        console.log('data:'+JSON.stringify(this.itemsInCart));
    }
    
}