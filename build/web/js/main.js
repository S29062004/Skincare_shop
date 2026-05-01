/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */
document.addEventListener('DOMContentLoaded', function() {
    console.log('Skincare Shop initialized');
});

function formatCurrency(value) {
    return new Intl.NumberFormat('vi-VN', {
        style: 'currency',
        currency: 'VND'
    }).format(value);
}

function addToCart(productId) {
    const btn = event.target;
    btn.textContent = '✓ Đã thêm';
    btn.disabled = true;
    
    setTimeout(() => {
        btn.textContent = 'Thêm vào giỏ';
        btn.disabled = false;
    }, 2000);
}

function validateEmail(email) {
    const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return re.test(email);
}


