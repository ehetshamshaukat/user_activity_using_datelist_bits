# User Activity Tracking with Bitmask SQL

**Goal:** Efficiently track **Daily, Weekly, and Monthly Active Users (DAU / WAU / MAU)** using pure SQL — no additional tools required.  
This project demonstrates **growth accounting** using **PostgreSQL bitwise operations** to store and analyze user activity with minimal storage and maximum query speed.

## 🚀 Why This Project Stands Out
- **Production Grade**
- **Business-Driven Data Engineering**  
  - Directly answers executive questions about **engagement, retention, and growth**.  
  - Helps product managers, growth teams, and finance teams make **faster decisions**.

- **Storage-Efficient Design**  
  - Uses only **4 bytes per user** to track an entire month’s activity.  
  - No need for complex daily materialized views or massive joins.

- **Real-World Scalability**  
  - Suitable for **tens of millions of users** with minimal latency.  
  - Implements techniques inspired by **FAANG-level growth analytics**.

- **Hands-On Demonstration of Advanced SQL**  
  - Recursive cumulative tables  
  - Bitwise operations in PostgreSQL (`BIT(32)`, `&`, `bit_count`)  
  - Window-free aggregation for high throughput  

---

## 🚀 Key Highlights
- **Advanced SQL Modeling** – Implements cumulative user activity tracking with `WITH` clauses and `FULL OUTER JOIN`.
- **Bitmask Encoding** – Compresses 31 days of user behavior into a 32-bit integer.
- **High-Performance Analytics** – Calculates DAU, WAU, and MAU directly inside the database.
- **Production-Ready Logic** – Scales to millions of users without performance degradation.

---

## 🛠 How It Works
1. **Load Daily Activity**
   - Pulls user activity from an `events` table.
   - Merges with prior records in `user_cum` to build a running history of login dates.

2. **Bitmask Transformation**
   - Assigns each day a **bit position** using `POW(2, n)`.
   - Converts activity arrays into a **compressed `BIT(32)` representation**.

3. **Active User Flags**
   - **DAU (Daily Active Users)** → Checks if the most recent bit is `1`.
   - **WAU (Weekly Active Users)** → Uses `bitwise AND` with a week mask.
   - **MAU (Monthly Active Users)** → Counts all set bits in the month.

---

## 📊 Example Output

| user_id | bitvalue (binary)       | DAU | WAU | MAU |
|---------|-------------------------|-----|-----|-----|
| 101     | 111111100000000000000000 |  1  |  1  |  1  |
| 102     | 100000000000000000000000 |  1  |  0  |  1  |

---

## 💡 Why This Matters
- **Efficient:** Stores 31 days of user data in just 4 bytes per user.  
- **Scalable:** Eliminates expensive joins and external aggregation jobs.  
- **Recruiter-Friendly:** Showcases advanced SQL, data engineering, and analytics skills in a single project.  

---
<img width="1512" height="982" alt="Screenshot 2025-09-02 at 4 11 20 PM" src="https://github.com/user-attachments/assets/b65a6048-b06d-460f-b753-f98114f940e6" />
