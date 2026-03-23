public class WeatherQueueable2 implements Queueable, Database.AllowsCallouts {

    public void execute(QueueableContext context) {
        SnowOperationService.processWeather('Pune');
    }
}