<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <%@ include file="header.jsp" %>

    <div class="container">
      <div class="row">
        <div class="col-12 col-md-2"></div>
        <div class="col-12 col-md-8">
          <h2 class="text-danger">Admin Registrations </h2>
          <form class="row g-3 needs-validation" action="AdminRegister" method="Post" novalidate>

            <!-- Admin Name -->
            <div class="col-md-8 position-relative">
              <label for="validationTooltip01" class="form-label">Full name</label>
              <input type="text" name="admin_name" class="form-control" id="validationTooltip01" required>
              <div class="valid-tooltip">Looks good!</div>
            </div>
            
               <!-- Admin Email -->
            <div class="col-md-4 position-relative">
              <label for="validationTooltipEmail" class="form-label">Email</label>
              <div class="input-group has-validation">
                <span class="input-group-text">@</span>
                <input type="email" name="admin_email" class="form-control" id="validationTooltipEmail" required>
                <div class="invalid-tooltip">
                  Please enter a valid email address.
                </div>
              </div>
            </div>
            
               <!-- Admin phone -->
            <div class="col-md-4 position-relative">
              <label for="validationTooltipPhone" class="form-label">Phone Number</label>
              <div class="input-group has-validation">
                <span class="input-group-text">+91</span>
                <input type="tel" name="admin_phone" class="form-control" id="validationTooltipPhone"
                  pattern="[0-9]{10}" maxlength="10" required placeholder="Enter 10-digit number">
                <div class="invalid-tooltip">
                  Please enter a valid 10-digit mobile number.
                </div>
              </div>
            </div>

       
            
            <!-- Address -->
            <div class="col-md-4 position-relative">
              <label for="validationTooltip05" class="form-label">Address</label>
              <input type="text" name="admin_address" class="form-control" id="validationTooltip05" required>
              <div class="invalid-tooltip">Please fill your Address.</div>
            </div>

         

            <!-- Password -->
            <div class="col-md-4 position-relative">
              <label for="validationTooltip06" class="form-label">Password</label>
              <input type="password" name="admin_password" class="form-control" id="validationTooltip06" required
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