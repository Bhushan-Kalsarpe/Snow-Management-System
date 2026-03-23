import { LightningElement } from 'lwc';
import processWeather from '@salesforce/apex/SnowOperationService.processWeather';

export default class WeatherDashboard extends LightningElement {

    message;

    handleClick() {
        processWeather({ city: 'Pune' })
            .then(() => {
                this.message = 'Weather processed successfully!';
            })
            .catch(error => {
                this.message = 'Error: ' + error.body.message;
            });
    }
}