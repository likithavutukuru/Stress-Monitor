from sqlalchemy import Column, Integer, String, Float, Date
from database import Base

# Users table
class User(Base):
    __tablename__ = "users"

    user_id = Column(Integer, primary_key=True, index=True)
    email = Column(String, unique=True)
    password = Column(String)
    created_at = Column(String)

    age = Column(Integer)
    gender = Column(Integer)
    height = Column(Float)
    weight = Column(Float)

# Daily Records
class DailyRecord(Base):
    __tablename__ = "daily_records"

    record_id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer)
    date = Column(String)
    sleep_hours = Column(Float)
    sleep_quality = Column(Integer)
    screen_time = Column(Float)
    physical_activity = Column(Integer)
    work_hours = Column(Float)
    heart_rate = Column(Integer)


# Stress Predictions
class StressPrediction(Base):
    __tablename__ = "stress_predictions"

    prediction_id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer)
    date = Column(String)
    predicted_stress_level = Column(String)