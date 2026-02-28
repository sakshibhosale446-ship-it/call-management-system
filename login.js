function validateLogin() {
    

    var role = document.getElementById("role").value;
    var username = document.getElementById("username").value;
    var password = document.getElementById("password").value;

    if (role === "") {
        alert("Please select a role");
        return false;
    }

    if (username === "") {
        alert("Enter username");
        return false;
    }

    if (password === "") {
        alert("Enter password");
        return false;
    }

    alert("Form validated successfully");
    return true;
}
