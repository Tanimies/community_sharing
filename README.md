# Open Community Shelf

## Overview

Open Community Shelf is a Flutter-based community sharing platform that enables users to donate, request, and distribute reusable items within a local community.

The platform promotes sustainability, reduces waste, and encourages resource sharing by connecting donors and recipients through a simple and user-friendly interface.

The application supports:

* User Login
* Item Donation
* Item Discovery
* Item Request Workflow
* Request Approval/Rejection
* User-specific Activity Tracking
* Persistent Offline Storage
* Multi-user Simulation

---

## Problem Statement

Many reusable items such as clothes, books, utensils, and household goods remain unused and eventually become waste.

The Open Community Shelf application provides a digital platform where users can donate unused items and allow others in the community to request and collect them.

---

## Objectives

* Promote sustainable consumption.
* Reduce unnecessary waste.
* Encourage community participation.
* Provide a simple donation and request management platform.
* Maintain user-specific donation and request history.

---

## System Design Flow

### User Authentication

1. User enters username and password.
2. Login is successful when:

   * Username = Password
3. Logged-in user information is stored locally.

---

### Donation Flow

1. User logs in.
2. Opens Donate section.
3. Enters:

   * Item Name
   * Category
   * Condition
   * Location
   * Description
4. Clicks Publish Donation.
5. Item is stored in local database.

---

### Request Flow

1. User browses available items.
2. Selects Request Item.
3. Provides:

   * Name
   * Phone Number
   * Polite Note
4. Request is submitted.

---

### Approval Flow

1. Donor receives incoming request.
2. Reviews request details.
3. Approves or declines request.
4. Status is updated.

---

### User Dashboard

Each logged-in user can view:

* Their donated items
* Their requests
* Request status
* Community contribution statistics

---

## Features

* Flutter Material Design UI
* Category Filtering
* User Login System
* Donation Management
* Request Management
* Approval Workflow
* Persistent Storage
* Offline Operation
* Multi-user Support

---

## Future Enhancements

* QR Code Pickup Verification
* GPS Location Integration
* Image Upload Support
* Push Notifications
* Firebase Backend
* Real-time Chat
* Admin Dashboard

---

## Authors
Tanmay Atmakur