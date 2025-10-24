## Social-Media-User-Engagement-Analysis-SQL-Project
## Project Overview

**Project Title**: Social Media User Engagement Analysis
**Level**: Beginner  
**Database**: `Social_Media_User_Engagement_Analysis`

This project implements a relational database system for analyzing user engagement on a social media platform, using SQL. The database and queries are designed to model and investigate user activity, post performance, and community interactions, providing insights into engagement trends and user behavior.

## Database Structure
**Users**: Contains user profiles with identifiers, usernames, join dates, and locations.

**Posts**: Stores user posts along with their timestamps and content.

**Likes**: Records likes on posts, tied to both post and user.

**Comments**: Captures user comments on posts, including text and timestamp.

**Shares**: Tracks when and by whom posts are shared.

**Followers**: Maintains follower relationships, capturing who follows whom and since when.

## Features and Analytical Queries
Count of posts per user and most active users.

Top users by total likes received on their posts.

Average comments per post for each user.

Identification of users with the highest follower counts.

Analysis of the most liked and most shared posts.

User engagement metrics (likes, comments, shares per user).

Day-wise trends in posting activity.

Detection of inactive users over the last 30 days.

Calculation of mutual followers ("friends") among users.

## Usage
Run the SQL script in a compatible SQL database (tested with MySQL).

The script will create all required tables and insert sample data.

Execute the provided analytical queries to extract and visualize user engagement insights.

## Technologies Used
SQL (MySQL dialect)

Relational database concepts

## File Included
Social-Media.sql: Full SQL code to set up the schema, seed sample users/posts/interactions, and run common engagement analysis queries.

## Author - nykjainprojects

This project is part of my portfolio, showcasing the SQL skills essential for data analyst roles. If you have any questions, feedback, or would like to collaborate, feel free to get in touch!
