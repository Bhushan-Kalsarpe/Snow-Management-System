global class WeatherBatch implements Database.Batchable<String> {

    global Iterable<String> start(Database.BatchableContext bc) {
        return new List<String>{'Nashik', 'Mumbai'};
    }

    global void execute(Database.BatchableContext bc, List<String> cities) {
        for (String city : cities) {
            SnowOperationService.processWeather(city);
        }
    }

    global void finish(Database.BatchableContext bc) {}
}