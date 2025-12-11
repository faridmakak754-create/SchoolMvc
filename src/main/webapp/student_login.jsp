
<%@ include file="header.jsp" %>
<div class="container">
  <div class="row">
    <div class="col-12 col-md-3">
    
    
    </div>
    <div class="col-12 col-md-6">
 
   <form action="StudentLogin" method="post">
  <div class="mb-3">
 	 <p class="text-danger fw-bold mb-2 text-center">${error}</p>
    <label for="exampleInputEmail1" class="form-label">Email address</label>
    <input type="email" class="form-control" placeholder="Enter your email" name="student_email" id="exampleInputEmail1" aria-describedby="emailHelp">
    <div id="emailHelp" class="form-text">We'll never share your email with anyone else.</div>
  </div>
  <div class="mb-3">
    <label for="exampleInputPassword1" class="form-label">Password</label>
    <input type="password" class="form-control" placeholder="Enter your password" name="student_password" id="exampleInputPassword1">
  </div>
  <div class="mb-3 form-check">
    <input type="checkbox" class="form-check-input" id="exampleCheck1">
    <label class="form-check-label" for="exampleCheck1">Check me out</label>
  </div>
  <button type="submit" class="btn btn-primary">Submit</button>
</form>
    
    </div>
     
    <div class="col-12 col-md-3">
       
    </div>
  </div>
</div>

<%@ include file="footer.jsp" %>
