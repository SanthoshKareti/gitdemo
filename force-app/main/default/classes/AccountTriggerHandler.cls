public class AccountTriggerHandler {
    
    public static void updateRating(List<Account> accList){							
        for(Account acc : accList){
            if(acc.NumberOfEmployees > 50000){
                acc.Rating = 'Hot';
            }


}
    }

}