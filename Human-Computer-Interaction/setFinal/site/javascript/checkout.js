var quantity = 1;
var cart = 0;

$(document).ready(function() {
    $("#quantityCheckoutCtrl").val(getCart());
    $("#quantityLabel").text($("#quantityCheckoutCtrl").val() + " X 0.99 €");

    var total = getCart() * 0.99;
    $("#totalPrice").text(total + " €");

    $("#quantityCtrl").bind("input", function() {
        quantity = parseInt($("#quantityCtrl").val());
    });

    $("#quantityCheckoutCtrl").bind("input", function() {
        $("#quantityLabel").text($("#quantityCheckoutCtrl").val() + " X 0.99 €");
        total = $("#quantityCheckoutCtrl").val() * 0.99;
        $("#totalPrice").text(total + " €");
    });

    $("#checkoutBtn").click(function() {
        var str = $("#addressInput").val() + ", " + $("#cityInput").val() + ", " + $("#regionSelect").val();
        $("#deliveryAddress").text(str);
        validateForm('checkoutForm', 'checkoutModal');
    });
});

function addToCart() {
    cart += quantity;
    $("#numofProducts").text("There are " + cart + " products in your cart");
    $(`#buyModal`).modal('show');
}

function getCart() {
    var aarr = window.location.href.split('?cart=');
    //get last value
    var i = parseInt(aarr[aarr.length - 1]);
    return i;
}