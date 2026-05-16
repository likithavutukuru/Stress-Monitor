import torch
import torch.nn as nn
import numpy as np
import joblib  # ✅ FIXED

# Model architecture
class LifestyleStressModel(nn.Module):
    def __init__(self):
        super().__init__()
        self.network = nn.Sequential(
            nn.Linear(8, 32),
            nn.ReLU(),
            nn.Linear(32, 16),
            nn.ReLU(),
            nn.Linear(16, 3)
        )

    def forward(self, x):
        return self.network(x)

# ✅ Load scaler correctly
scaler = joblib.load("ml_model/scaler.pkl")

# Load model
model = LifestyleStressModel()
model.load_state_dict(torch.load("ml_model/lifestyle_stress_model.pth"))
model.eval()

# Prediction
def predict_stress(data):
    input_data = np.array(data).reshape(1, -1)
    input_scaled = scaler.transform(input_data)

    input_tensor = torch.tensor(input_scaled, dtype=torch.float32)

    with torch.no_grad():
        output = model(input_tensor)
        prediction = torch.argmax(output, dim=1).item()

    if prediction == 0:
        return "Low"
    elif prediction == 1:
        return "Medium"
    else:
        return "High"