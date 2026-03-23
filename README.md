### 1️⃣ Snow Management System

**Duration:** Apr 2023 – Aug 2024  

**Technical Skills:** Apex, REST API Integration, JSON Parsing, Scheduled Apex, SOQL, Field Service Lightning (FSL), Process Automation, Formstack, PandaDoc, Bulkification, Test Class Optimization, Salesforce Security Model  

#### 📌 Project Overview
Developed a **Salesforce-based Snow Management System** to automate operations including **forecasting, work order creation, field scheduling, and customer billing/approvals**. The system integrates **real-time weather data** to drive automated decision-making and improve operational efficiency.  

---

#### 🚀 Step-by-Step Implementation

**1️⃣ External Weather Data Integration**
- Integrated **OpenWeather REST API** using Apex HTTP callouts.
- Fetched live weather data including temperature, snow probability, and precipitation.
- Secured API requests using **Named Credentials**.

**2️⃣ JSON Parsing & Decision Logic**
- Used `deserializeUntyped` to parse JSON API responses.
- Implemented automated logic for snow operations:  
  - Snowfall < 1 inch → Pre-treatment short window  
  - Snowfall 1–3 inches → Pre-treatment long window  
  - Snowfall > 3 inches → Plowing & Salting  

**3️⃣ Automated Work Orders & Service Appointments**
- Created Work Orders and Service Appointments in **Field Service Lightning (FSL)**.
- Scheduled resources dynamically based on weather forecasts.
- Bulkified record creation using **Batch Apex** for efficiency.

**4️⃣ Operation Tracking & Reporting**
- Tracked all operational activities: pre-treatment, plowing, and salting.
- Generated dashboards in Salesforce to monitor coverage and efficiency.

**5️⃣ Formstack & PandaDoc Integration**
- Integrated **Formstack** forms for public Work Order submission.
- Used **PandaDoc** for automated approval, billing, and email notifications.
- Allowed **customers to request services and approve Work Orders digitally**.

**6️⃣ Scheduled Apex Jobs**
- Created **Scheduled Apex jobs** to fetch and process weather data periodically.
- Updated Work Orders and operational workflows automatically.

**7️⃣ REST API Automation**
- Designed **REST API integrations** for connecting external dashboards and internal systems.
- Enabled real-time updates and automated workflow triggers.

**8️⃣ Salesforce Best Practices**
- Bulkified Apex to handle large volumes of Work Orders.
- Optimized Test Classes for >90% code coverage.
- Followed Salesforce Security Model to maintain proper access and permissions.
- Modular Apex classes for maintainability and scalability.

---

#### ✅ Key Achievements
- Reduced **manual planning by 70%**.  
- Real-time weather forecasting enabled **proactive field operations**.  
- Automated public Work Orders and billing workflows **improved customer experience**.  
- Fully automated end-to-end workflow from **forecast → scheduling → operations → reporting**.  

---

