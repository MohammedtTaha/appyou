<?php
// 1. الاتصال بقاعدة البيانات
$conn = mysqli_connect("localhost", "root", "", "you_app_db");
mysqli_set_charset($conn, "utf8mb4");

// 2. استقبال البيانات القادمة من تطبيق Flutter
$sender_phone   = $_POST['sender_phone'];
$receiver_phone = $_POST['receiver_phone'];
$amount         = $_POST['amount'];

// التأكد أن المستخدم لا يحول لنفس الرقم
if ($sender_phone == $receiver_phone) {
    echo json_encode(["status" => "error", "message" => "لا يمكن التحويل لنفس الرقم"]);
    exit();
}

// 3. جلب رقم (id) المرسل ورصيده الحالي
$sql1 = "SELECT subscribers.id, sim_balances.main_balance 
         FROM subscribers, sim_balances 
         WHERE subscribers.id = sim_balances.subscriber_id 
         AND subscribers.phone_number = '$sender_phone'";
$res1 = mysqli_query($conn, $sql1);
$sender = mysqli_fetch_assoc($res1);

// التأكد أن الرصيد يكفي للتحويل
if ($sender['main_balance'] < $amount) {
    echo json_encode(["status" => "error", "message" => "الرصيد غير كافٍ"]);
    exit();
}

// 4. جلب رقم (id) المستلم والتأكد أنه موجود في قاعدة البيانات
$sql2 = "SELECT id FROM subscribers WHERE phone_number = '$receiver_phone'";
$res2 = mysqli_query($conn, $sql2);

if (mysqli_num_rows($res2) == 0) {
    echo json_encode(["status" => "error", "message" => "الرقم المرسل إليه غير موجود"]);
    exit();
}
$receiver = mysqli_fetch_assoc($res2);

// 5. تنفيذ الخصم من المرسل والإضافة للمستلم
$sender_id   = $sender['id'];
$receiver_id = $receiver['id'];

mysqli_query($conn, "UPDATE sim_balances SET main_balance = main_balance - $amount WHERE subscriber_id = $sender_id");
mysqli_query($conn, "UPDATE sim_balances SET main_balance = main_balance + $amount WHERE subscriber_id = $receiver_id");

// 6. حساب الرصيد الجديد وإرساله لـ Flutter لتحديث الشاشة
$new_balance = $sender['main_balance'] - $amount;

echo json_encode([
    "status"      => "success",
    "message"     => "تم التحويل بنجاح",
    "new_balance" => $new_balance
]);
?>