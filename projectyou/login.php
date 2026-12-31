<?php
$conn=mysqli_connect("localhost","root","","you_app_db");
$phonenum=$_POST['phonenum'];

$sql="select * from subscribers where phone_number=$phonenum";
$ruselt=mysqli_query($conn,$sql);

$sql = "SELECT * FROM subscribers s, sim_balances b WHERE s.id = b.subscriber_id 
AND s.phone_number = '$phonenum'";

$ruselt = mysqli_query($conn, $sql);

if (mysqli_num_rows($ruselt) > 0) {
    $data = mysqli_fetch_assoc($ruselt);
    echo json_encode([
        "status" => "success",
        "data" => $data
    ], JSON_UNESCAPED_UNICODE);
} else {
    echo json_encode([
        "status" => "error"
    ]);
}

?>