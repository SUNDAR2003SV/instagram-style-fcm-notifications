"""
Send random Instagram-like push notifications via Firebase Cloud Messaging (FCM).
"""

import os
import random
from dotenv import load_dotenv  # pip install python-dotenv
import firebase_admin
from firebase_admin import credentials, messaging

# Load environment variables from .env file
load_dotenv()

# Initialize Firebase Admin with service account key path
firebase_key_path = os.getenv("FIREBASE_KEY_PATH")  # Path to service account JSON
cred = credentials.Certificate(firebase_key_path)
firebase_admin.initialize_app(cred)


def get_random_instagram_notification():
    """
    Returns a random Instagram-like notification message.
    """
    notifications = [
        "user1 liked your photo",
        "user2 sent you a friend request",
        "user3 started a live video",
        "user4 commented on your post",
        "user5 tagged you in a photo",
        "user6 shared your post",
        "user7 followed you",
        "user8 sent you a message",
    ]
    return random.choice(notifications)


def send_notification(token, title, body):
    """
    Sends a push notification to a device using Firebase Cloud Messaging.
    """
    try:
        message = messaging.Message(
            notification=messaging.Notification(
                title=title,
                body=body,
            ),
            token=token,
        )
        response = messaging.send(message)
        print("✅ Successfully sent message:", response)
        return response

    except Exception as e:
        print("❌ Error sending message:", e)
        return None


if __name__ == "__main__":
    # Get the FCM token from environment variables
    fcm_token = os.getenv("FCM_TOKEN")

    # Generate a random notification
    notification_body = get_random_instagram_notification()
    notification_title = "Instagram Notification"

    # Send the notification
    send_notification(fcm_token, notification_title, notification_body)
