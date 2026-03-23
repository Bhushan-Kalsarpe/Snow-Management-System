public with sharing class SnowOperationService {
    
    @AuraEnabled
    public static void processWeather(String city) {
        
        Map<String, Object> response = WeatherService.getWeatherData(city);
        
        if (response == null) return;
        
        List<Object> forecastList = (List<Object>) response.get('list');
        
        Boolean snowFound = false;
        Boolean rainFound = false;
        
        for (Object obj : forecastList) {
            
            Map<String, Object> forecast = (Map<String, Object>) obj;
            List<Object> weatherArr = (List<Object>) forecast.get('weather');
            Map<String, Object> weather = (Map<String, Object>) weatherArr[0];
            
            String condition = ((String) weather.get('main')).toLowerCase();
            
            System.debug('Condition: ' + condition);
            
            if (condition.contains('clear')) {
                snowFound = true;
            }
            
            if (condition.contains('rain')) {
                rainFound = true;
            }
        }
        
        System.debug('Snow Found: ' + snowFound);
        System.debug('Rain Found: ' + rainFound);
        
        if (snowFound) {
            createWorkOrder('Snow Plowing - Clear 12.05 AM');
        } else if (rainFound) {
            createWorkOrder('Pre-Treatment');
        }
    }
    
    private static void createWorkOrder(String type) {
        
        WorkOrder wo = new WorkOrder(
            Subject = type,
            Status = 'New',
            Priority = 'High'
        );
        insert wo;
        
        // Create Service Appointment (FSL)
        ServiceAppointment sa = new ServiceAppointment(
            ParentRecordId = wo.Id,
            Status = 'None',
            EarliestStartTime = System.now(),
            DueDate = System.now().addHours(4)
        );
        insert sa;
    }
}