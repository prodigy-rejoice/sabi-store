# 🛍️ SabiStore

**SabiStore** is an AI-powered retail management and automated virtual banking application designed for Nigerian retail merchants and small business owners. SabiStore eliminates manual record-keeping by combining **AI Voice-to-Sale Logging**, **Monnify Dedicated Virtual Accounts**, **Multi-Unit Inventory Calibration**, **Customer Debt Management**, and **Automated Daily Email Reporting**.

---

## 🌟 Key Features

### 🎙️ AI Voice & Manual Sale Logging
- **Voice-to-Sale (Groq / Whisper AI)**: Tap the pulsing microphone to log sales naturally in English or Nigerian Pidgin (*e.g., "I sold 2 bags of rice for 50 thousand transfer"*).
- **Intelligent Sale Extraction**: Automatically extracts product name, quantity, unit, price, payment method, and customer name.
- **Manual "Type Sale" Mode**: Direct typing fallback with automated currency input formatting.

### 🏦 Monnify Virtual Banking & Payments
- **Dedicated Business Account**: Instant reservation of a dedicated 10-digit virtual bank account (Wema Bank / Monnify) for customer bank transfers.
- **Real-Time Transaction Stream**: Unified transaction history displaying payment method badges (*CASH, POS, TRANSFER, CREDIT, PARTIAL*) and payment status (*PAID, PENDING, PARTIAL*).
- **Instant Sharing**: One-tap copy and share functionality for shop account details via WhatsApp or messaging.

### 📦 Multi-Unit Inventory Calibration
- **Flexible Catalog Management**: Add products with primary units (*Bag, Carton, Crate, Pack, Kg, etc.*).
- **Unit Calibration**: Calibrate smaller sales units to primary stock (*e.g., 1 Bag = 50 Derica*).
- **Automatic Fractional Stock Deduction**: Confirming a sale in small units automatically calculates and deducts proportional stock from main inventory.
- **Interactive Stock Controls**: Direct keyboard number entry and low-stock indicator alerts.

### 💳 Customer Debt & Credit Management
- **Debts Dashboard**: Dedicated screen tracking all unpaid sales, partial payments, and credit transactions.
- **Debtor Profiles**: View total owed amounts, customer names, date/time, and transaction item details.
- **One-Tap "Mark as Paid"**: Instantly clear customer debts and convert pending transactions to paid.

### 📊 Automated Business Reports
- **In-App Analytics**: Track Daily Sales (Gross), Income Collected, Outstanding Debt, Total Transactions, and Top-Selling Product.
- **Detailed Email Reports (Resend API)**: Send itemized HTML daily summaries directly to the owner's email, featuring a full breakdown of products sold, quantities, and itemized revenue.

---

## 🏗️ Architecture & Technology Stack

- **Frontend**: Flutter (Dart)
- **State Management & Navigation**: Stacked Architecture (`stacked`, `stacked_services`)
- **Backend & Database**: Firebase Authentication (Email/Password), Cloud Firestore
- **Payments & Virtual Accounts**: Monnify Sandbox API
- **AI Audio Transcription**: Groq API (`whisper-large-v3`) & Chat Completions
- **Email Delivery**: Resend API

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK `^3.9.2` or later
- Android Studio / Xcode
- Firebase Project configured (`google-services.json` / `GoogleService-Info.plist`)

### Installation & Setup

1. **Clone the Repository**
   ```bash
   git clone https://github.com/your-username/sabistore.git
   cd sabistore
   ```

2. **Configure Environment Variables**
   Create a `.env` file in the root directory:
   ```env
   GROQ_API_KEY=your_groq_api_key
   RESEND_API_KEY=your_resend_api_key
   MONNIFY_API_KEY=your_monnify_api_key
   MONNIFY_SECRET_KEY=your_monnify_secret_key
   MONNIFY_CONTRACT_CODE=2445150518
   ```

3. **Install Dependencies**
   ```bash
   flutter pub get
   ```

4. **Run Code Generator**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

5. **Launch App**
   ```bash
   flutter run
   ```

---

## 📱 User Flow

1. **Sign Up / Login**: Register with Email & Password. Returning users automatically bypass onboarding.
2. **Setup Shop Account**: Reserve dedicated Monnify account details for customer transfers.
3. **Log Sales**: Tap the pulsing mic to speak, or tap **Type Sale** to enter details manually.
4. **Confirm & Calibrate**: Verify price, unit (*e.g., Bag vs. Derica*), payment method, and customer name.
5. **Track & Report**: View real-time transactions in **Payments**, monitor debts in **Debts**, and email daily reports in **Reports**.


---

## Images of App
![img.png](img.png) 
![img_1.png](img_1.png) 
![img_2.png](img_2.png) 
![img_3.png](img_3.png) 
![img_4.png](img_4.png) 
