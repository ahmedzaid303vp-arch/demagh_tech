<?php
ini_set('display_errors', 1);
error_reporting(E_ALL);

header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");

require_once 'db.php';

$category = isset($_GET['category']) ? strtolower(trim($_GET['category'])) : '';

if (!empty($category)) {
    // مرونة في المسميات (مفرد أو جمع)
    if ($category === 'accessory' || $category === 'accessories') {
        $stmt = $conn->prepare("SELECT id, name, price, description, image, is_new AS isNew FROM products WHERE LOWER(category) IN ('accessory', 'accessories')");
    } elseif ($category === 'smartphone' || $category === 'smartphones') {
        $stmt = $conn->prepare("SELECT id, name, price, description, image, is_new AS isNew FROM products WHERE LOWER(category) IN ('smartphone', 'smartphones')");
    } else {
        $stmt = $conn->prepare("SELECT id, name, price, description, image, is_new AS isNew FROM products WHERE LOWER(category) = ?");
        $stmt->bind_param("s", $category);
    }
    
    $stmt->execute();
    $result = $stmt->get_result();
} else {
    $result = $conn->query("SELECT id, name, price, description, image, is_new AS isNew FROM products");
}

$products = array();

if ($result) {
    while ($row = $result->fetch_assoc()) {
        $row['description'] = !empty($row['description']) ? strip_tags($row['description']) : '';
        
        // لو مفيش صورة حط الصورة الافتراضية
        if (empty($row['image'])) {
            $row['image'] = 'img/default.png';
        }
        
        $row['price'] = (float)$row['price'];
        $row['isNew'] = (bool)$row['isNew'];
        
        $products[] = $row;
    }
}

echo json_encode($products, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
$conn->close();
?>