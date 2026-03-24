# ❄️ Snow Management System (Apr 2023 – Aug 2024)

## 📌 Overview
The **Snow Management System** is a Salesforce-based solution for automating snow operations using real-time weather data. It integrates external APIs, Field Service Lightning (FSL), and automation tools to streamline snow management processes, from forecasting to field operations.  

This system enhances operational efficiency, automates decision-making, and provides a public interface for Work Order creation and approvals.  

---

## 🛠️ Technical Skills & Tools
- **Languages & Frameworks:** Apex, SOQL, Lightning Web Components (LWC)  
- **Salesforce Features:** Field Service Lightning (FSL), Scheduled Apex, Process Automation  
- **Integrations:** REST API (OpenWeather), JSON Parsing, Formstack Forms, PandaDoc  
- **Automation:** Apex Scheduled Jobs, Queueable Apex, Batch Apex  

---

## ⚡ Key Features

1. **Real-Time Snow Forecasting**
   - Integrated external weather data using **REST API (OpenWeather)** via Apex callouts.  
   - Processed API responses using **JSON parsing (`deserializeUntyped`)**.  
   - Implemented automated decision logic for snow operations based on forecast conditions.  

2. **Automated Field Service**
   - Automated creation of **Work Orders** and **Service Appointments** using **Field Service Lightning (FSL)**.  
   - Managed operations including:
     - Pre-treatment (short & long window)  
     - Plowing  
     - Salting  
   - Tracked all activities in Salesforce for operational transparency.  

3. **Public Work Order & Billing Integration**
   - Integrated **Formstack forms** and **PandaDoc** for public Work Order creation.  
   - Automated billing and approval workflows through email.  

4. **Scheduled & Queueable Automation**
   - Developed **Scheduled Apex jobs** to periodically fetch and process weather data.  
   - Implemented **Queueable Apex** for efficient asynchronous processing.  
   - Used **Batch Apex** to handle large-scale data updates for snow operations.  

5. **Operational Dashboard**
   - Built a **Lightning Web Components (LWC) dashboard** (`weatherDashboard.html` + JS) for real-time operational visibility.  
   - Enhanced operational efficiency via automated field service dispatch.  

---

## 📁 Core Modules
| Module | Description |
|--------|-------------|
| `WeatherService` | Fetches weather data from OpenWeather API and processes JSON responses. |
| `SnowOperationService` | Automates creation of Work Orders and Service Appointments based on forecast. |
| `WeatherScheduler` | Scheduled Apex class to periodically trigger weather updates. |
| `WeatherBatch` | Batch Apex class for processing large volumes of weather-related Work Orders. |
| `WeatherQueueable2` | Queueable Apex for asynchronous processing of snow operations. |
| `weatherDashboard.html/js` | LWC dashboard for operational visualization and dispatch management. |

---

## 🔄 Automation Flow
1. Scheduled Apex triggers **WeatherService** for real-time data.  
2. JSON data is processed to determine snow treatment needs.  
3. **SnowOperationService** generates Work Orders & Service Appointments in FSL.  
4. Public Work Orders are handled via Formstack & PandaDoc for approvals and billing.  
5. LWC Dashboard visualizes current and upcoming operations for dispatch teams.  

---

## 📈 Benefits
- Reduced manual intervention in snow management operations.  
- Real-time forecasting improves preparedness and efficiency.  
- Automated field service dispatch saves time and resources.  
- Integrated approval and billing process streamlines public interactions.  

---

## ⚙️ Future Enhancements
- Add AI-based predictive snow modeling for better resource allocation.  
- Enhance mobile support for field staff via Salesforce mobile app.  
- Integrate IoT sensors for real-time road condition updates.  
