global class WeatherScheduler implements Schedulable {

    global void execute(SchedulableContext sc) {
        System.enqueueJob(new WeatherQueueable2());
    }
}