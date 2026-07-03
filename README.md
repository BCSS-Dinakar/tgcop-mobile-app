# TGCOP 2.0 Mobile App

The official mobile operations portal for Telangana State Police, providing a next-generation preventive policing and command deck dashboard. Built with Flutter, this app serves as a centralized hub for field officers and command centers.

## 🚀 Key Features

The app integrates multiple critical law enforcement modules into a single, highly responsive mobile interface:

- **Dial 112**: Emergency dispatch simulation and incident response tracking.
- **CCTNS Search**: Quick lookup for FIRs and person records.
- **FRS (Face Recognition System)**: Instant AI-powered suspect identification.
- **e-Sakshya**: Secure digital evidence management for BNSS.
- **CCTV Grid**: Nenu Saitham camera network access.
- **Mobile/Tower Analytics**: CDR and IMEI tracing tools.
- **Predictive Hotspots**: Crime mapping and predictive analysis.
- **JRMS (Jail Release Monitoring System)**: Tracking recently released offenders in specific zones.
- **Traffic & e-Challan**: ANPR and traffic management integrations.
- **Cyber 1930**: Immediate fraud freeze and cybercrime reporting.
- **OSINT**: Open-source intelligence dashboard.
- **HRMS**: Internal duty and leave management for officers.

## 🛠 Tech Stack

- **Framework**: [Flutter](https://flutter.dev/) (Dart)
- **UI Architecture**: Custom responsive design system with a dark/cyberpunk aesthetic.
- **Icons**: Material Icons

## ⚙️ Setup & Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/BCSS-Dinakar/tgcop-mobile-app.git
   cd tgcop-mobile-app
   ```

2. **Environment Variables:**
   Copy the example environment file and configure it with your API keys:
   ```bash
   cp .env.example .env
   ```

3. **Install Dependencies:**
   ```bash
   flutter pub get
   ```

4. **Run the App:**
   ```bash
   flutter run
   ```

## 🔐 Security Note

This repository contains `.env.example` as a template. **Never** commit your actual `.env` file or any keystores (like `key.properties`, `*.jks`) to version control. These are excluded in `.gitignore`.
