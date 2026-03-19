import { LightningElement, track, api } from 'lwc';

export default class TestFetchApiCall extends LightningElement {
    @track response

    @api var1
    @api var2
    @api var3

    connectedCallback(){
        this.getItems();
    }

    async getItems() {
        
          const response = await fetch("https://jsonplaceholder.typicode.com");
          this.response = JSON.stringify(response)
          console.log(response);
          /*if (!response.ok) {
            throw Error(response);
          }
          const myItems = await response.json();
        } catch (error) {
          console.error("There's a problem with your fetch operation:", error);
        } finally {
          // do something regardless of whether the operation was successful
        }*/
        
      }
}