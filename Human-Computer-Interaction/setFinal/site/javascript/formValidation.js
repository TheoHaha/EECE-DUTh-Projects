// this script assumes that there's an element with the class required-alert, however it is not a requirement

$(document).ready(function() {
    $(".required-alert").hide();
});

function validateForm(formID, modalID) {
    var form = document.getElementById(formID);
    form.classList.add('was-validated');

    if (form.checkValidity()) {
        $('#' + modalID).modal('show');
        resetForm(form);
    } else {
        $(".required-alert").slideDown();
    }
}

function resetForm(form) {
    form.reset();
    form.classList.remove("was-validated");
    $(".required-alert").fadeOut();
}