public class ChartController {
    // Return a list of data points for a chart
    public List<Data> getData() {
        return ChartController.getChartData();
    }
    
    // Make the chart data available via JavaScript remoting
    @RemoteAction
    public static List<Data> getRemoteData() {
        return ChartController.getChartData();
    }

    // The actual chart data; needs to be static to be
    // called by a @RemoteAction method
    public static List<Data> getChartData() {
        map<string,decimal>linePrice=new map<string,decimal>();
        list<SBQQ__QuoteLine__c>quoteLines=[SELECT id,SBQQ__OriginalPrice__c,SBQQ__ListPrice__c,SBQQ__SpecialPrice__c,SBQQ__RegularPrice__c,SBQQ__CustomerPrice__c,SBQQ__PartnerPrice__c,SBQQ__NetPrice__c FROM SBQQ__QuoteLine__c WHERE Id = :ApexPages.currentPage().getParameters().get('id')];
        for(SBQQ__QuoteLine__c ql:quoteLines){
            linePrice.put('Original Price',ql.SBQQ__OriginalPrice__c);
             linePrice.put('List Price',ql.SBQQ__ListPrice__c);
            linePrice.put('Special Price',ql.SBQQ__SpecialPrice__c);
             linePrice.put('Regular Price',ql.SBQQ__RegularPrice__c);
            linePrice.put('Customer Price',ql.SBQQ__CustomerPrice__c);
            linePrice.put('Partner Price',ql.SBQQ__PartnerPrice__c);
             linePrice.put('Net Price',ql.SBQQ__NetPrice__c);
        }
        Integer originalPrice=Integer.valueOf(linePrice.get('Original Price'));
        Integer listPrice=Integer.valueOf(linePrice.get('List Price'));
        Integer specialPrice=Integer.valueOf(linePrice.get('Special Price'));
        Integer regularPrice=Integer.valueOf(linePrice.get('Regular Price'));
        Integer customerPrice=Integer.valueOf(linePrice.get('Customer Price'));
        Integer partnerPrice=Integer.valueOf(linePrice.get('Partner Price'));
        Integer netPrice=Integer.valueOf(linePrice.get('Net Price'));
        
        
        
        List<Data> data = new List<Data>();
        data.add(new Data('Original Price', originalPrice, 90, 55));
        data.add(new Data('List Price', 44, listPrice, 65));
        data.add(new Data('Special Price', specialPrice, 32, 75));
        data.add(new Data('Regular Price', regularPrice, 28, 85));
        data.add(new Data('Customer Price', customerPrice, 51, 95));
         data.add(new Data('Partner Price', partnerPrice, 45, 99));
        data.add(new Data('Net Price', netPrice, 82, 30));
        
        return data;
    }
    
    // Wrapper class
    public class Data {
        public String name { get; set; }
        public Integer data1 { get; set; }
        public Integer data2 { get; set; }
        public Integer data3 { get; set; }
        public Data(String name, Integer data1, Integer data2, Integer data3) {
            this.name = name;
            this.data1 = data1;
            this.data2 = data2;
            this.data3 = data3;
        }
    }
}