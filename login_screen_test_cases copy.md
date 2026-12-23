# Login Screen Test Cases

## TC-LOGIN-001: Successful login

**Preconditions**
- The application is running and the login screen is available.
- A valid registered username and password exist.

**Test Data**
- Username: valid registered username
- Password: valid password

**Steps**
1. Open the login screen.
2. Enter the valid username.
3. Enter the valid password.
4. Select the Login button.

**Expected Result**
- The user is authenticated and redirected to the application dashboard.
- The session is created successfully.

## TC-LOGIN-002: Invalid password

**Preconditions**
- The login screen is available.
- A valid registered username exists.

**Test Data**
- Username: valid registered username
- Password: invalid password

**Steps**
1. Open the login screen.
2. Enter the valid username.
3. Enter an invalid password.
4. Select the Login button.

**Expected Result**
- Login is not successful.
- An appropriate error message is displayed.
- The user remains on the login screen.

## TC-LOGIN-003: Empty username and password

**Preconditions**
- The login screen is available.

**Steps**
1. Open the login screen.
2. Leave the username and password fields empty.
3. Select the Login button.

**Expected Result**
- Login is not successful.
- Required-field validation is displayed for username and password.

## TC-LOGIN-004: Unregistered username

**Preconditions**
- The login screen is available.

**Test Data**
- Username: unregistered username
- Password: any password

**Steps**
1. Open the login screen.
2. Enter an unregistered username.
3. Enter a password.
4. Select the Login button.

**Expected Result**
- Login is not successful.
- An appropriate invalid-credentials message is displayed.
- The user remains on the login screen.

## TC-LOGIN-005: Password visibility toggle

**Preconditions**
- The login screen is available.

**Steps**
1. Open the login screen.
2. Enter a password.
3. Select the password visibility toggle.

**Expected Result**
- The password changes from masked to visible, or vice versa.
- Selecting the toggle again restores the previous state.
