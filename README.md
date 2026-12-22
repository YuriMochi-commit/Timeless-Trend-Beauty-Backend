
# ✨ Timeless Trends Beauty

**University of Computer Studies (Taungoo)**

**Supervisor By:** Dr. Lwin Nyein Thu

**Group:** Group-4

### 👥 Group Members

* **Ma Su Lae Bo Bo** (UCSTGO-3352)
* **Ma Kyi Sin Thant** (UCSTGO-3362)
* **Ma Khin Su Pyae Han** (UCSTGO-3370)
* **Mg Min Thant** (UCSTGO-3373)


---

## 📌 Project Overview

Timeless Trends Beauty is an online web platform that combines fashion, makeup, hairstyles, and skincare. It is designed to provide inspiration, guidance, and resources to help users enhance their beauty and confidence.

---

## 🎯 Objectives

* To introduce and showcase our website as a comprehensive, all-in-one online destination for users.
* To inspire and empower individuals by providing cutting-edge insights and expert advice on fashion, hairstyles, makeup, and skincare.
* To be the best destination for discovering practical tips, helping users embrace their unique style, and enhancing their confidence.

---

## 🛠️ Hardware & Software Requirements

### I. Hardware Requirements

* **Processor:** CORE i5
* **RAM:** 8 GB
* **Hard Disk:** 256 GB

### II. Software Requirements

* **Web Server:** Apache Tomcat 9.0
* **Operating System:** Windows
* **Programming Language:** JavaScript & Java (J2EE)
* **Database:** MySQL
* **Text Editor (IDE):** Eclipse, Visual Studio Code

---

## 🚀 Setup

1. Create the database: `mysql -u root < database/schema.sql`
2. Optional environment variables: `TTB_DB_URL`, `TTB_DB_USER`, `TTB_DB_PASSWORD`, `TTB_ADMIN_EMAIL`, `TTB_ADMIN_PASSWORD` (defaults: local MySQL `project` database, root with empty password, admin `admin@gmail.com` / `123` - change it before sharing the site).
3. Deploy the project to Tomcat 9 (Servlet 4 / `javax.servlet`) and open `index.jsp`.
4. Admin pages (`admin*.jsp`) need an admin login; uploads are saved under `assets/fashionImg/` and `assets/BodyShape/`.
