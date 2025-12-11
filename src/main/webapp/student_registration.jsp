<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ include file="header.jsp" %>

    <div class="container">
      <div class="row">
        <div class="col-12 col-md-2"></div>
        <div class="col-12 col-md-8">
          <h2>Student Registrations</h2>
          <form class="row g-3 needs-validation" action="StudentRegistration" method="Post" novalidate>

            <!-- First Name -->
            <div class="col-md-8 position-relative">
              <label for="validationTooltip01" class="form-label">Full name</label>
              <input type="text" name="student_name" class="form-control" id="validationTooltip01" required>
              <div class="valid-tooltip">Looks good!</div>
            </div>
            
               <!-- Student Email -->
            <div class="col-md-4 position-relative">
              <label for="validationTooltipEmail" class="form-label">Email</label>
              <div class="input-group has-validation">
                <span class="input-group-text">@</span>
                <input type="email" name="student_email" class="form-control" id="validationTooltipEmail" required>
                <div class="invalid-tooltip">
                  Please enter a valid email address.
                </div>
              </div>
            </div>
            
               <!-- phone -->
            <div class="col-md-4 position-relative">
              <label for="validationTooltipPhone" class="form-label">Phone Number</label>
              <div class="input-group has-validation">
                <span class="input-group-text">+91</span>
                <input type="tel" name="student_phone" class="form-control" id="validationTooltipPhone"
                  pattern="[0-9]{10}" maxlength="10" required placeholder="Enter 10-digit number">
                <div class="invalid-tooltip">
                  Please enter a valid 10-digit mobile number.
                </div>
              </div>
            </div>

            <!-- Student Standard -->
            <div class="col-md-4 position-relative">
              <label for="validationTooltipStandard" class="form-label">Standard</label>
              <select name="student_standard" class="form-select" id="validationTooltipStandard" required>
                <option selected disabled value="">Choose...</option>
                <option>Class 6</option>
                <option>Class 7</option>
                <option>Class 8</option>
                <option>Class 9</option>
                <option>Class 10</option>
                <option>Class 11</option>
                <option>Class 12</option>
              </select>
              <div class="invalid-tooltip">
                Please select a standard.
              </div>
            </div>


         
            
            
            <!-- Address -->
            <div class="col-md-4 position-relative">
              <label for="validationTooltip05" class="form-label">Address</label>
              <input type="text" name="student_address" class="form-control" id="validationTooltip05" required>
              <div class="invalid-tooltip">Please fill your Address.</div>
            </div>

         

            <!-- Password -->
            <div class="col-md-4 position-relative">
              <label for="validationTooltip06" class="form-label">Password</label>
              <input type="password" name="student_password" class="form-control" id="validationTooltip06" required
                minlength="6">
              <div class="invalid-tooltip">
                Password must be at least 6 characters long.
              </div>
            </div>

            <!-- Confirm Password -->
            <div class="col-md-4 position-relative">
              <label for="validationTooltip07" class="form-label">Confirm Password</label>
              <input type="password" class="form-control" id="validationTooltip07" required>
              <div class="invalid-tooltip">
                Password does not match.
              </div>
            </div>



            <!-- Submit Button -->
            <div class="col-12">
              <button class="btn btn-primary" type="submit">Submit form</button>
            </div>

          </form>


        </div>
        <div class="col-12 col-md-2"></div>
      </div>
    </div>


    <script>
      (() => {
        'use strict';

        const forms = document.querySelectorAll('.needs-validation');

        Array.from(forms).forEach(form => {
          form.addEventListener('submit', event => {

            const password = document.getElementById('validationTooltip06');
            const confirmPassword = document.getElementById('validationTooltip07');

            if (password.value !== confirmPassword.value) {
              confirmPassword.setCustomValidity("Passwords do not match");
            } else {
              confirmPassword.setCustomValidity("");
            }

            if (!form.checkValidity()) {
              event.preventDefault();
              event.stopPropagation();
            }

            form.classList.add('was-validated');
          }, false);
        });
      })();
    </script>

    <%@ include file="footer.jsp" %>