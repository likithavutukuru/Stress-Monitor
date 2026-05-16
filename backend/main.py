from fastapi import FastAPI
from pydantic import BaseModel
from ml_model import predict_stress

from database import engine, Base, SessionLocal
import models
from models import User, DailyRecord, StressPrediction
from auth import hash_password, verify_password

from datetime import datetime, date

# ✅ Create app
app = FastAPI()

# ✅ Create tables
Base.metadata.create_all(bind=engine)


# -------------------------
# MODELS
# -------------------------

class SignupRequest(BaseModel):
    email: str
    password: str


class LoginRequest(BaseModel):
    email: str
    password: str


class ProfileRequest(BaseModel):
    user_id: int
    age: int
    gender: int
    height: float
    weight: float


class StressInput(BaseModel):
    age: int
    gender: int
    sleep_hours: float
    sleep_quality: int
    screen_time: float
    physical_activity: int
    work_hours: float
    heart_rate: int


class DailyData(BaseModel):
    user_id: int
    sleep_hours: float
    sleep_quality: int
    screen_time: float
    physical_activity: int
    work_hours: float
    heart_rate: int


# -------------------------
# ROUTES
# -------------------------

@app.get("/")
def home():
    return {"message": "Stress Monitoring API Running"}


# -------------------------
# AUTH
# -------------------------

@app.post("/signup")
def signup(data: SignupRequest):
    db = SessionLocal()

    user = db.query(User).filter(User.email == data.email).first()
    if user:
        return {"error": "User already exists"}

    new_user = User(
        email=data.email,
        password=hash_password(data.password),
        created_at=str(datetime.now())
    )

    db.add(new_user)
    db.commit()

    return {"message": "User created successfully"}


@app.post("/login")
def login(data: LoginRequest):
    db = SessionLocal()

    user = db.query(User).filter(User.email == data.email).first()

    if not user:
        return {"error": "User not found"}

    if not verify_password(data.password, user.password):
        return {"error": "Incorrect password"}

    return {"message": "Login successful", "user_id": user.user_id}


# -------------------------
# PROFILE
# -------------------------

@app.post("/update_profile")
def update_profile(data: ProfileRequest):
    db = SessionLocal()

    user = db.query(User).filter(User.user_id == data.user_id).first()

    user.age = data.age
    user.gender = data.gender
    user.height = data.height
    user.weight = data.weight

    db.commit()

    return {"message": "Profile updated"}


@app.get("/get_profile/{user_id}")
def get_profile(user_id: int):
    db = SessionLocal()

    user = db.query(User).filter(User.user_id == user_id).first()

    return {
        "age": user.age,
        "gender": user.gender,
        "height": user.height,
        "weight": user.weight
    }


# -------------------------
# ML PREDICTION
# -------------------------

@app.post("/predict_stress")
def predict(data: StressInput):

    input_features = [
        data.age,
        data.gender,
        data.sleep_hours,
        data.sleep_quality,
        data.physical_activity,
        data.heart_rate,
        data.screen_time,
        data.work_hours
    ]

    result = predict_stress(input_features)

    return {"stress_level": result}


# -------------------------
# DAILY DATA
# -------------------------

@app.post("/submit_daily_data")
def submit_data(data: DailyData):
    db = SessionLocal()

    record = DailyRecord(
        user_id=data.user_id,
        date=str(datetime.now()),
        sleep_hours=data.sleep_hours,
        sleep_quality=data.sleep_quality,
        screen_time=data.screen_time,
        physical_activity=data.physical_activity,
        work_hours=data.work_hours,
        heart_rate=data.heart_rate
    )

    db.add(record)
    db.commit()

    return {"message": "Data saved successfully"}


# -------------------------
# PREDICT + STORE (MAIN API)
# -------------------------

@app.post("/predict_and_store")
def predict_and_store(data: DailyData):
    db = SessionLocal()

    # ✅ Get user profile (IMPORTANT FIX)
    user = db.query(User).filter(User.user_id == data.user_id).first()

    if not user or user.age is None:
        return {"error": "User profile not completed"}

    today = str(date.today())

    # ✅ Prevent duplicate entries
    existing = db.query(StressPrediction).filter(
        StressPrediction.user_id == data.user_id,
        StressPrediction.date == today
    ).first()

    if existing:
        return {"error": "Already submitted today"}

    # ✅ Prepare ML input
    input_features = [
        user.age,
        user.gender,
        data.sleep_hours,
        data.sleep_quality,
        data.physical_activity,
        data.heart_rate,
        data.screen_time,
        data.work_hours
    ]

    # ✅ Predict
    result = predict_stress(input_features)

    # ✅ Store daily data
    daily = DailyRecord(
        user_id=data.user_id,
        date=today,
        sleep_hours=data.sleep_hours,
        sleep_quality=data.sleep_quality,
        screen_time=data.screen_time,
        physical_activity=data.physical_activity,
        work_hours=data.work_hours,
        heart_rate=data.heart_rate
    )
    db.add(daily)

    # ✅ Store prediction
    prediction = StressPrediction(
        user_id=data.user_id,
        date=today,
        predicted_stress_level=result
    )
    db.add(prediction)

    db.commit()

    return {"stress_level": result}


# -------------------------
# HISTORY
# -------------------------

@app.get("/stress_history/{user_id}")
def get_history(user_id: int):
    db = SessionLocal()

    records = db.query(StressPrediction).filter(
        StressPrediction.user_id == user_id
    ).all()

    return records


# -------------------------
# LATEST STRESS (HOME PAGE)
# -------------------------

@app.get("/latest_stress/{user_id}")
def latest_stress(user_id: int):
    db = SessionLocal()

    record = db.query(StressPrediction)\
        .filter(StressPrediction.user_id == user_id)\
        .order_by(StressPrediction.prediction_id.desc())\
        .first()

    if not record:
        return {"message": "No data"}

    return {
        "predicted_stress_level": record.predicted_stress_level
    }