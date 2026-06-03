# Module Documentation

## 1. Authentication Module

### Purpose

Provides user login functionality.

### Features

* Username-based login
* Session persistence
* Logout support

### Inputs

* Username
* Password

### Validation

Username must match password.

---

## 2. Explore Module

### Purpose

Displays all available donated items.

### Features

* Search items
* Category filtering
* Item browsing
* Item request submission

### Inputs

* Search text
* Category selection

### Outputs

* Filtered item list

---

## 3. Donation Module

### Purpose

Allows users to donate items.

### Features

* Add new item
* Delete donated item
* View personal donations

### Inputs

* Item Name
* Category
* Condition
* Location
* Description

### Outputs

* Donation record

---

## 4. Request Module

### Purpose

Handles item requests.

### Features

* Request submission
* Request tracking
* Request history

### Inputs

* Name
* Contact Number
* Request Note

### Outputs

* Request record

---

## 5. Activity Module

### Purpose

Tracks incoming and outgoing requests.

### Features

* View received requests
* View sent requests
* Approve requests
* Reject requests

### Outputs

* Request status updates

---

## 6. Profile Module

### Purpose

Displays user statistics.

### Features

* Donation count
* Request count
* User information
* Community impact

### Outputs

* User dashboard

---

## 7. Data Persistence Module

### Purpose

Stores application data locally.

### Features

* Save donated items
* Save requests
* Save user session
* Restore data after restart

### Technology

Hive Local Database
