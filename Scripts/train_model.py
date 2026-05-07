import coremltools as ct
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.linear_model import LogisticRegression
from sklearn.pipeline import Pipeline
import numpy as np

# 1. Prepare Training Data
train_data = [
    # Primary
    "Hey, let's catch up over coffee tomorrow.",
    "Your project proposal has been approved.",
    "Are we still on for the meeting at 3 PM?",
    "Mom: Call me when you get home.",
    "Can you review the attached document?",
    
    # Promotions
    "Save 50% on all electronics this weekend!",
    "Limited time offer: Get your free trial now.",
    "You won't believe these Black Friday deals.",
    "Exclusive discount just for you inside.",
    "Clearance sale starts today!",
    
    # Updates
    "Your package has been shipped and is on the way.",
    "Your receipt from Apple.",
    "Payment confirmation for your recent order.",
    "Security alert: New login from Mac.",
    "Your password was successfully changed.",
    
    # Spam
    "CONGRATULATIONS! You've won a $1000 gift card!",
    "Earn money fast from home! No experience needed.",
    "Hot stock tip for guaranteed returns.",
    "You have a pending delivery, click here to claim.",
    "Enlarge your bank account easily."
]

train_labels = [
    "Primary", "Primary", "Primary", "Primary", "Primary",
    "Promotions", "Promotions", "Promotions", "Promotions", "Promotions",
    "Updates", "Updates", "Updates", "Updates", "Updates",
    "Spam", "Spam", "Spam", "Spam", "Spam"
]

# 2. Create and Train the Pipeline
print("Training model...")
pipeline = Pipeline([
    ('tfidf', TfidfVectorizer(max_features=1000, stop_words='english')),
    ('clf', LogisticRegression())
])

pipeline.fit(train_data, train_labels)

# 3. Convert to CoreML
print("Converting to CoreML format...")
# For scikit-learn models, we use coremltools.converters.sklearn.convert
coreml_model = ct.converters.sklearn.convert(
    pipeline,
    "email_text",
    "category"
)

# Add metadata
coreml_model.author = 'Antigravity'
coreml_model.license = 'MIT'
coreml_model.short_description = 'Predicts the category of an email based on its text content.'
coreml_model.version = '1.0'

# Save as .mlpackage
print("Saving MailClassifier.mlpackage...")
coreml_model.save('MailClassifier.mlpackage')
print("Done!")
