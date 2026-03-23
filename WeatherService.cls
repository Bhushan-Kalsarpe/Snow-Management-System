public with sharing class WeatherService {

    public static Map<String, Object> getWeatherData(String city) {
        String apiKey = '9d77c9c20c4a49d39e772eb5039a03b4';
        String endpoint = 'https://api.openweathermap.org/data/2.5/forecast?q=' 
                          + city + '&appid=' + apiKey;

        Http http = new Http();
        HttpRequest req = new HttpRequest();
        req.setEndpoint(endpoint);
        req.setMethod('GET');

        HttpResponse res = http.send(req);

        if (res.getStatusCode() == 200) {
            return (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
        } else {
            System.debug('Error: ' + res.getBody());
            return null;
        }
    }
}