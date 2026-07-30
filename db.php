<?php
// بيانات الاتصال الخاصة بسيرفر XAMPP المحلي
$host     = "localhost";
$user     = "root";
$password = ""; // في XAMPP يكون الباسورد فارغاً افتراضياً
$database = "demagh_tech"; // اسم قاعدة البيانات local

// إنشاء الاتصال
$conn = new mysqli($host, $user, $password, $database);

// التحقق من وجود أخطاء في الاتصال
if ($conn->connect_error) {
    die("فشل الاتصال بقاعدة البيانات: " . $conn->connect_error);
}

// ضبط ترميز اللغة العربية والأحرف الخاصة
$conn->set_charset("utf8mb4");
?>