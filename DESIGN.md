# Design Document

By Shaik Khaleed Basha

Submitted on: March 6, 2026

Verify My CS50 Certificate Here: https://certificates.cs50.io/133edb17-6233-4ff2-8825-7dd816400278.pdf?size=letter

## Scope

Purpose of the Database

The purpose of this database is to power a Skill Trading Platform, where users can:
 * Connect with other users
 * Send learning or trading requests
 * Conduct sessios
 * Rate each other
 * Build professional-style profiles (education, companies, skills)

The system enforces business rules such as:
 * One request per day
 * Rating only after session completion
 * Session timing constraints
 * Role-based request permissions

In Scope

The database includes:
 * Users and their roles (teach, trade, learn)
 * Skills owned by users
 * Education history
 * Company/work experience
 * User-to-user connections (following system)
 * Trade and learning requests
 * Session scheduling
 * Reputation and rating system
 * Notifications
 * Leaderboards and analytics

Outside the Scope

The following are intentionally excluded:
 * Authentication encryption logic (handled at application level)
 * Messaging/chat system
 * Video call integration
 * Payment processing
 * Real-time session streaming
 * Frontend implementation
 * Advanced recommendation engine


## Functional Requirements

A User Should Be Able To:
 * Register and update profile
 * Add skills, education, and company history
 * Follow other users
 * Send trade or learning requests
 * Accept requests
 * Start sessions after acceptance
 * Rate users after session completion
 * View leaderboard rankings
 * Receive notifications
 * View mutual connections
 * View platform statistics

Beyond Scope
A user cannot:
 * Send multiple requests within 24 hours
 * Rate before session ends
 * Send requests to users who do not accept that role
 * Rate themselves
 * Modify ratings once inserted
 * Start a session before acceptance

## Representation

### Entities

Users:
Represents every registered user of the platform.
 * "id" dicates the unique identification number of the user. For this reason, INT UNSIGNED is used to allow a large range of positive values. This column is the PRIMARY KEY and uses AUTO_INCREMENT so that each user receives a unique ID automatically.
 * "firstName" represents the user's first name. Since names vary in length but do not require excessive storage, VARCHAR(20) is used. This field cannot be empty, so NOT NULL is applied.
 * "lastName" represents the user's surname. Similar to firstName, VARCHAR(20) is used and the field is constrained with NOT NULL.
 * "username" represents the unique login name of the user. Because usernames vary in size, VARCHAR(50) is used. This field cannot be empty (NOT NULL) and must be unique (UNIQUE) to prevent duplicate accounts.
 * "password" stores the user's password. VARCHAR(50) is used because encrypted passwords typically vary in size. This field cannot be empty (NOT NULL). Password reuse is prevented using a trigger.
 * "old_password" stores the previous password to prevent reuse. It uses VARCHAR(50) and is updated automatically via trigger logic.
 * "created_at" records when the account was created. DATETIME is used to store precise timestamp information. It has a default value of CURRENT_TIMESTAMP.

Roles:
Represents the available platform roles.
 * "id" is the unique role identifier. INT with AUTO_INCREMENT and PRIMARY KEY ensures uniqueness.
 * "name" represents the role type. Since roles are limited to predefined values, ENUM('teach','trade','learn') is used. This prevents invalid role entries. The field is UNIQUE and NOT NULL.

User_Roles:
Represents the many-to-many relationship between users and roles.
 * "user_id" references users(id). INT UNSIGNED ensures consistency with the referenced column. It cannot be NULL.
 * "role_id" references roles(id). Also cannot be NULL.
 * The composite PRIMARY KEY (user_id, role_id) ensures that the same role cannot be assigned to the same user twice.
 * FOREIGN KEY constraints maintain referential integrity.

Skills:
Represents skills available on the platform.
 * "id" is the unique skill identifier. INT UNSIGNED AUTO_INCREMENT PRIMARY KEY.
 * "skill" represents the skill name. VARCHAR(32) is used because skills are short text values. Cannot be NULL.
 * "domain" represents the broader category of the skill. Also VARCHAR(32) and NOT NULL.

User_Skills:
Represents the many-to-many relationship between users and skills.
 * "user_id" references users(id).
 * "skill_id" references skills(id).
 * Composite PRIMARY KEY (user_id, skill_id) prevents duplicate skill assignments.
 * ON DELETE CASCADE ensures that if a user or skill is removed, related entries are automatically deleted.

Schools_And_Universities:
Represents educational institutions users have attended.
 * "id" indicates the unique institution identifier. INT UNSIGNED AUTO_INCREMENT PRIMARY KEY ensures uniqueness and scalability.
 * "name" represents the institution name. Since institution names vary in length but are not extremely long, VARCHAR(50) is used. It cannot be empty (NOT NULL) and must be unique (UNIQUE) to prevent duplicate institution entries.
 * "type" indicates the level of education. ENUM('Primary','Secondary','Higher Education') is used to restrict entries to predefined valid values. This improves data consistency.
 * "location" represents the geographical location of the institution. VARCHAR(32) is used since city names are relatively short. It can be NULL if unknown.
 * "year" represents the establishment year of the institution. YEAR datatype is used because it is optimized specifically for storing year values.
 * "institution" represents the institution classification (e.g., Government, Private). ENUM('Government','Private','Deemed University','Autonomous','Government-Aided') ensures only valid categories are allowed.

Companies:
Represents companies where users have worked.
 * "id" is the unique company identifier. INT UNSIGNED AUTO_INCREMENT PRIMARY KEY.
 * "name" represents the company name. VARCHAR(32) is used and it must be UNIQUE to avoid duplicate company entries.
 * "industry" represents the industry type. A SET datatype is used because a company may belong to multiple industries simultaneously (e.g., Technology and Software). This allows storing multiple predefined values efficiently.

Connections_With_Companies:
Represents the many-to-many relationship between users and companies.
 * "user_id" references users(id) and is INT UNSIGNED NOT NULL.
 * "company_id" references companies(id) and is INT UNSIGNED NOT NULL.
 * Composite PRIMARY KEY (user_id, company_id) ensures a user cannot add the same company twice.
 * "start_date" represents employment start. DATE is used because only date precision is required.
 * "end_date" represents employment end. DATE is used and can be NULL if currently employed.
 * "title" represents job title. VARCHAR(50) is used because job titles vary in length.
 * "location" represents work location. VARCHAR(50) is used.
 * Foreign key constraints enforce referential integrity.

Connections_With_Schools:
Represents the many-to-many relationship between users and schools.
 * "user_id" references users(id).
 * "school_id" references schools_and_universities(id).
 * Composite PRIMARY KEY (user_id, school_id) prevents duplicate educational entries.
 * "start_date" represents beginning of study period. Uses DATE NOT NULL.
 * "end_date" represents graduation or end of study. Uses DATE NOT NULL.
 * "branch" represents the academic branch or major. VARCHAR(32) is used.
 * Foreign key constraints ensure data consistency.

Connections:
Represents the user-to-user follow system.
 * "user_id" represents the follower.
 * "following_id" represents the followed user.
Both are INT UNSIGNED NOT NULL and reference users(id).
 * Composite PRIMARY KEY (user_id, following_id) prevents duplicate follows.
 * A user cannot follow the same person twice due to primary key constraint.

Requests:
Represents learning or trading requests between users.
 * "id" is INT UNSIGNED AUTO_INCREMENT PRIMARY KEY.
 * "from_user_id" references the sender.
 * "to_user_id" references the receiver.
 * "trade_req" is TINYINT(1) to represent boolean logic. Default is 0 (false).
 * "learn_req" is TINYINT(1) for boolean representation.
 * A CHECK (trade_req <> learn_req) ensures only one request type is selected.
 * "accept" is ENUM('accepted','rejected','no response') to restrict status values.
 * "request_time" uses DATETIME DEFAULT CURRENT_TIMESTAMP.
 * "accept_time" stores when the request was accepted.
 * CHECK (from_user_id <> to_user_id) prevents self-requests.

Accepts:
Represents explicit acceptance tracking for requests.
 * "id" is INT UNSIGNED AUTO_INCREMENT PRIMARY KEY.
 * "self" references users(id) and indicates the user who accepted the request.
 * "request_id" references requests(id).
 * "accept_time" uses DATETIME DEFAULT CURRENT_TIMESTAMP.
This table allows historical tracking of acceptance actions separately from the request status itself.

Sessions:
Represents trade or learning sessions.
 * "id" is INT UNSIGNED AUTO_INCREMENT PRIMARY KEY.
 * "start_time" and end_time use DATETIME to store precise scheduling information.
 * "request_id" references the originating request.
 * UNIQUE (request_id) ensures only one session per request.
 * "type" uses ENUM('trade','learn') to restrict session category.

Teach_Sessions:
Represents independent teaching sessions.
 * "id" is INT UNSIGNED AUTO_INCREMENT PRIMARY KEY.
 * "teacher_id" references users(id).
 * "status" uses ENUM('scheduled','live','ended','cancelled') to strictly control session state.
 * "scheduled_start", "actual_start", "actual_end" use DATETIME.

Trade_Reputation_Rating:
Represents mutual trade ratings.
 * "session_id" references sessions(id) and is UNIQUE.
 * "user1_id" and "user2_id" reference users.
 * "rating1", "rating2" use DECIMAL(2,1) to allow values like 4.5.
 * CHECK ("rating" <= 5) ensures rating does not exceed maximum.
 * CHECK ("user1_id" <> "user2_id") prevents self-rating.

Learn_Reputation_Rating:
Represents teacher rating in learning sessions.
 * "session_id" is PRIMARY KEY.
 * "teacher_id" references users.
 * "rate_teacher" uses DECIMAL(2,1).
 * "reputate_teacher" uses ENUM to restrict reputation categories.

Teach_Reputation_Rating:
Represents rating of teachers in independent teaching sessions.
 * Composite PRIMARY KEY ("session_id", "learner_id") ensures one rating per learner per session.
 * CHECK ("learner_id" <> "teacher_id") prevents self-rating.

Notifications:
Represents system notifications.
 * "id" is INT UNSIGNED AUTO_INCREMENT PRIMARY KEY.
 * "user_id" references the recipient.
 * "type" uses ENUM('request','session','rating').
 * "message" uses VARCHAR(255).
 * "is_read" uses BOOLEAN DEFAULT FALSE.
 * "created_at" uses DATETIME DEFAULT CURRENT_TIMESTAMP.

### Relationships

The entity relationship diagram below describes the relationships between entities in my database.
![SkillSwap](<Diagram.png>)

Descriptions:
 * Users ↔ Roles (Many-to-Many)
  A user can have multiple roles (teach, trade, learn), and the same role can belong to many users.
  Therefore, this is a many-to-many relationship, implemented using the user_roles table.

 * Users ↔ Skills (Many-to-Many)
A user can have multiple skills, and the same skill can belong to many users.
Therefore, this is a many-to-many relationship, implemented using the user_skills table.

 * Users ↔ Users (Connections)
A user can follow many users, and a user can be followed by many users.
However, a user cannot follow themselves.
Therefore, this is a self-referencing many-to-many relationship, implemented using the connections table.

 * Users ↔ Companies
A user can work at multiple companies over time, and a company can have many users working in it.
Therefore, this is a many-to-many relationship, implemented using the connections_with_companies table.

 * Users ↔ Schools and Universities
A user can study at multiple institutions, and an institution can have many students.
Therefore, this is a many-to-many relationship, implemented using the connections_with_schools table.

 * Users ↔ Requests
A user can send many requests, and a user can receive many requests.
However, a single request belongs to only one sender and one receiver.
Therefore, this represents two one-to-many relationships between users and requests.

 * Requests ↔ Sessions
One request can generate only one session, and one session must belong to exactly one request.
Therefore, this is a one-to-one relationship.

 * Requests ↔ Accepts
One request can have at most one acceptance record, and each acceptance belongs to exactly one request.
Therefore, this is a one-to-one relationship.

 * Users ↔ Teach Sessions
A teacher (user) can conduct many teaching sessions, but each teaching session belongs to only one teacher.
Therefore, this is a one-to-many relationship.

 * Sessions ↔ Learn Reputation Rating
Each session can have only one learning reputation rating, and each rating belongs to exactly one session.
Therefore, this is a one-to-one relationship.

 * Teach Sessions ↔ Teach Reputation Rating
One teaching session can receive ratings from multiple learners, but each learner can rate a session only once.
Therefore, this is a one-to-many relationship between teach sessions and ratings.

 * Sessions ↔ Trade Reputation Rating
Each trade session can have only one trade reputation record, and that record belongs to only one session.
Therefore, this is a one-to-one relationship.

 * Users ↔ Notifications
A user can receive many notifications, but each notification belongs to only one user.
Therefore, this is a one-to-many relationship.

## Optimizations

Indexing

 * "idx_users_name"
This index is created on "firstName" and "lastName" in the users table.
It improves performance when searching users by their full name. Since many procedures such as add_school_connection and add_company_connection use first and last name to fetch users, this index prevents full table scans and speeds up user lookup.

 * "idx_requests_from_time"
This index is created on "from_user_id" and "request_time" in the requests table.
It optimizes the 24-hour cooldown rule implemented in the request_cooldown trigger. When checking whether a user has sent a request in the last 24 hours, this index ensures fast filtering by user and timestamp.

 * "idx_requests_to_accept"
This index is created on "to_user_id" and "accept" in the requests table.
It speeds up:
Viewing incoming requests,
Filtering accepted requests,
Dashboard statistics,
It avoids scanning all request records when checking request status.

 * "idx_user_roles_user_role"
This index is created on "user_id" and "role_id" in the user_roles table.
It improves performance for:
Role validation in before_request_insert trigger,
Checking whether a user accepts trade or learn requests,
This ensures quick verification of user permissions.

 * "idx_notifications_user_read"
This index is created on "user_id" and "is_read" in the notifications table.
It speeds up:
Fetching unread notifications,
Displaying user notification panels,
Without this index, notification queries would require scanning the entire table.

 * "idx_trade_user_rating1" and "idx_trade_user_rating2"
These indexes are created on:
(user1_id, rating1),
(user2_id, rating2)
They optimize:
Trade rating calculations,
Aggregation queries inside "overall_rating" view,
Leaderboard queries.
Since trade ratings are normalized using UNION ALL, indexing both sides ensures balanced performance.

 * "idx_learn_teacher_rating"
This index is created on "teacher_id" and "rate_teacher" in the learn_reputation_rating table.
It improves:
Average rating calculation,
Teacher ranking,
Leaderboard queries,
It directly supports the learn_rating and overall_rating views.

 * "idx_teach_teacher_rating"
This index is created on "teacher_id" and "rating" in the teach_reputation_rating table.
It optimizes:
Teaching session rating queries,
Teacher performance calculations,
Aggregated ranking queries.

Views

* "overall_rating"
This view normalizes ratings from:
Trade sessions,
Learn sessions,
Teach sessions
Using UNION ALL, it merges rating sources into a single structure and calculates overall averages.
This reduces repeated aggregation logic in application queries.

* "leaderboard_top_rated"
This view filters users with minimum rating thresholds and orders them by performance.
It eliminates the need for repeated sorting logic in frontend queries and ensures faster leaderboard retrieval.

 * "user_summary"
This view consolidates:
Total sessions,
Total connections,
Total skills,
Overall rating
Instead of running multiple separate queries for profile dashboards, this single view reduces query complexity and improves maintainability.

 * "platform_dashboard"
This view calculates platform-wide statistics such as:
Total users,
Total sessions,
Ongoing sessions,
Completed sessions,
Accepted requests
It centralizes dashboard analytics in one optimized structure.

 * "sessions_with_status"
This view dynamically calculates session status (scheduled, ongoing, completed) using CASE conditions.
It avoids storing redundant status values and keeps session state consistent without additional update operations.

Trigger-Based Optimization
Triggers are used to enforce business logic directly at the database level, reducing application-layer complexity.

 * "request_cooldown"
Prevents spamming by limiting users to one request per 24 hours.
Combined with idx_requests_from_time, this rule is enforced efficiently.

 * "before_request_insert"
Ensures that users can only receive request types matching their roles.
Prevents invalid request insertion and maintains data integrity.

 * "can_rate_trade" and "can_rate_learn"
Ensure ratings can only be submitted after session completion.
This prevents inconsistent rating data and preserves logical correctness.

* Notification Triggers
"notify_request"
"notify_trade_rating"
"notify_learn_rating"
These triggers automate real-time notifications without requiring manual insertion logic in application code.

Stored Procedures

Procedures centralize complex logic such as:
 * Sending trade and learn requests
 * Accepting requests
 * Starting sessions with validation
 * Rating users
 * Creating and managing teach sessions

This ensures:
 * Reusable logic
 * Reduced duplicated SQL code
 * Better control over transactions
 * Consistent error handling using SIGNAL

## Limitations

 * The key limitations of this database design are related to scalability, flexibility, and feature coverage.
 * The rating system is split across multiple tables (trade, learn, and teach), which makes overall rating calculations more complex and potentially slower as data grows. Several views calculate averages and counts dynamically, which may impact performance on a large-scale platform.
 * The system is mainly designed for one-to-one interactions, so it does not represent group sessions or multi-user collaborations effectively. It also lacks advanced features such as messaging, payment integration, and analytics tracking.
 * While the design enforces strong data integrity using triggers and procedures, it does not include advanced scalability strategies such as caching, partitioning, or distributed database support, which would be necessary for a high-traffic production environment.
