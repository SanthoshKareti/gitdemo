Global class UpdateRenewalForecastSchedule Implements Schedulable {

    Global void execute(SchedulableContext SC){
        UpdateRenewalForecast varr= new UpdateRenewalForecast();
        Database.executeBatch(varr, 100);
    }
}