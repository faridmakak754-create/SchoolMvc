<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ include file ="header.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>OTP Verification</title>

    <!-- ✅ Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        .otp-input {
            width: 50px;
            height: 50px;
            text-align: center;
            font-size: 22px;
            margin: 5px;
        }
    </style>
</head>

<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow p-4">
                <h3 class="text-center mb-3">OTP Verification</h3>

                <!-- ✅ Message From Servlet -->
                <p class="text-center text-danger fw-bold">${msg}</p>

                <form action="VerifyOTP" method="post" onsubmit="return submitOtp()">

                    <!-- ✅ 6 OTP Input Boxes -->
                    <div class="d-flex justify-content-center mb-3">
                        <input type="text" class="form-control otp-input" maxlength="1" onkeyup="moveNext(this,0)">
                        <input type="text" class="form-control otp-input" maxlength="1" onkeyup="moveNext(this,1)">
                        <input type="text" class="form-control otp-input" maxlength="1" onkeyup="moveNext(this,2)">
                        <input type="text" class="form-control otp-input" maxlength="1" onkeyup="moveNext(this,3)">
                        <input type="text" class="form-control otp-input" maxlength="1" onkeyup="moveNext(this,4)">
                        <input type="text" class="form-control otp-input" maxlength="1" onkeyup="moveNext(this,5)">
                    </div>

                    <!-- ✅ Hidden OTP Field -->
                    <input type="hidden" name="otp" id="finalOtp">

                    <!-- ✅ Countdown Timer -->
                    <p class="text-center text-success fw-bold" id="timer">02:00</p>

                    <!-- ✅ Verify Button with Spinner -->
                    <div class="d-grid">
                        <button type="submit" id="verifyBtn" class="btn btn-primary">
                            <span id="btnText">Verify OTP</span>
                            <span id="spinner" class="spinner-border spinner-border-sm d-none"></span>
                        </button>
                    </div>

                </form>

                <!-- ✅ Resend OTP -->
                <div class="text-center mt-3">
                    <a id="resendLink" href="#" class="text-decoration-none text-secondary disabled"
                       style="pointer-events:none;">Resend OTP</a>
                </div>

            </div>

        </div>
    </div>
</div>
<%@ include file="footer.jsp" %>

<!-- ✅ JavaScript for All Features -->
<script>
    const inputs = document.querySelectorAll('.otp-input');

    function moveNext(el, index) {
        if (el.value.length === 1 && index < 5) {
            inputs[index + 1].focus();
        }
    }

    function submitOtp() {
        let otp = "";
        inputs.forEach(input => otp += input.value);

        if (otp.length !== 6) {
            alert("Please enter full 6-digit OTP");
            return false;
        }

        document.getElementById("finalOtp").value = otp;

        // ✅ Show Spinner
        document.getElementById("spinner").classList.remove("d-none");
        document.getElementById("btnText").innerText = "Verifying...";

        return true;
    }

    // ✅ 2-Minute Countdown Timer
    let timeLeft = 120;
    const timer = document.getElementById("timer");
    const resendLink = document.getElementById("resendLink");

    const countdown = setInterval(() => {
        let minutes = Math.floor(timeLeft / 60);
        let seconds = timeLeft % 60;

        timer.innerText = 
            (minutes < 10 ? "0" : "") + minutes + ":" + 
            (seconds < 10 ? "0" : "") + seconds;

        timeLeft--;

        if (timeLeft < 0) {
            clearInterval(countdown);
            timer.innerText = "OTP Expired ❌";
            resendLink.classList.remove("disabled");
            resendLink.classList.remove("text-secondary");
            resendLink.classList.add("text-primary");
            resendLink.style.pointerEvents = "auto";
            resendLink.href = "resendOtp";
        }
    }, 1000);
</script>

</body>
</html>
