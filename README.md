# Stress Monitor 

Stress Monitor is an AI-powered mobile application developed to help users monitor and analyze their stress levels through a simple and interactive mobile interface.

The project combines **Flutter**, **FastAPI**, and **Machine Learning** to provide stress prediction, user history tracking, and profile management in one platform.

This project was developed as an academic mini/project work with the goal of combining mobile app development and machine learning into a practical healthcare-related application.

---

#  Features

- User Registration & Login
- Secure Authentication
- Stress Level Prediction using Machine Learning
- Daily Stress Assessment
- User Profile Management
- Stress History Tracking
- Mobile-Friendly UI
- Fast Backend APIs
- Local Database Storage

---

# Technologies Used

## Frontend
- **Flutter**
- **Dart**

Flutter was used to build the mobile application interface including:
- Login Page
- Home Dashboard
- Questionnaire Page
- Profile Page
- History Page

---

## Backend
- **FastAPI**
- **Uvicorn**

FastAPI is used to handle:
- API Requests
- Authentication
- Database Operations
- ML Model Integration

---

## Machine Learning
- **PyTorch**
- **Scikit-learn**
- **NumPy**
- **Pandas**

The ML model is responsible for predicting stress levels based on user inputs collected from questionnaires.

---

## Database
- **SQLite**
- **SQLAlchemy**

Used for storing:
- User Information
- Stress Records
- Prediction History

---

# Project Structure

```bash
Stress-Monitor/
│
├── backend/
│   ├── main.py
│   ├── models/
│   ├── database/
│   ├── routes/
│   ├── ml_model/
│   └── requirements.txt
│
├── frontend/
│   ├── lib/
│   ├── assets/
│   └── pubspec.yaml
│
└── README.md
```

---

# How to Run the Project

## Step 1: Clone the Repository

```bash
git clone https://github.com/likithavutukuru/Stress-Monitor.git
cd Stress-Monitor
```

---

# Backend Setup

## Step 2: Create Virtual Environment

The `venv` folder is not uploaded to GitHub because it contains large files and unnecessary dependencies.

So, create a virtual environment manually before running the backend.

### Windows

```bash
python -m venv venv
```

---

## Step 3: Activate Virtual Environment

```bash
venv\Scripts\activate
```

After activation, your terminal should look similar to:

```bash
(venv) C:\ProjectFolder>
```

---

## Step 4: Install Required Dependencies

```bash
pip install -r requirements.txt
```

If there are any issues with `requirements.txt`, install dependencies manually:

```bash
pip install fastapi uvicorn torch scikit-learn pandas numpy sqlalchemy passlib bcrypt
```

---

## Step 5: Run Backend Server

```bash
uvicorn main:app --reload
```

Backend will start running at:

```bash
http://127.0.0.1:8000
```

FastAPI API documentation can be accessed at:

```bash
http://127.0.0.1:8000/docs
```

---

# Frontend Setup

Open a new terminal for the Flutter application.

## Step 6: Move to Frontend Folder

```bash
cd frontend
```

---

## Step 7: Install Flutter Dependencies

```bash
flutter pub get
```

---

## Step 8: Run Flutter Application

```bash
flutter run
```

Make sure:
- Emulator is running OR
- Physical device is connected

---

# How the System Works

1. User logs into the application  
2. User fills out the stress questionnaire  
3. Data is sent to FastAPI backend  
4. Backend preprocesses the input  
5. ML model predicts stress level  
6. Prediction result is returned to Flutter app  
7. User can view current and previous stress records  

---

# Machine Learning Workflow

- Dataset Collection
- Data Cleaning
- Feature Scaling
- Model Training using PyTorch
- Stress Prediction
- Backend Integration

---
