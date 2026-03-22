# Instagram_User_Analytics

Overview

This project focuses on analyzing Instagram user data using SQL to derive meaningful insights for marketing strategies and investor decision-making. The dataset includes users, photos, likes, tags, and related interactions.

Database Schema

The project uses the following tables:

users – Stores user details
photos – Contains photo uploads
likes – Tracks likes on photos
tags – Stores hashtag data
photo_tags – Mapping between photos and tags

Key Analyses Performed
A) Marketing Analysis
Loyal User Award
Identifies the 5 oldest users based on account creation date.
Inactive User Engagement
Finds users who have never posted a photo.
Contest Winner Declaration
Determines the user whose photo received the highest number of likes.
Hashtag Research
Identifies the top 5 most popular hashtags.
Ad Campaign Launch Timing
Finds the best day of the week to launch advertisements based on user registrations.

B) Investor Metrics
User Engagement
Calculates the average number of posts per user.
Bots and Fake Accounts Detection
Identifies users who have liked every photo (potential bot behavior).

Technologies Used
SQL (MySQL)
Relational Database Concepts
Aggregate Functions & Joins
Window Functions
