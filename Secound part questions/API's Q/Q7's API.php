<?php
$conn = mysqli_connect("localhost", "root", "", "Question7");
header("Content-Type: application/json; charset=UTF-8");
if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
}

if ($_SERVER['REQUEST_METHOD'] === 'POST'){
    $decode = json_decode(file_get_contents('php://input'), true);

    $sql = "INSERT INTO Employees (name, email, salary, hire_date) VALUES(?, ?, ?, ?)";
    
    $name = $decode['name'] ?? '';
    $email = $decode['email'] ?? '';
    $salary = $decode['salary'] ?? '';
    $hire_date = $decode['hire_date'] ?? '';

    if ($name === "" || $email === "" || $salary === "" || $hire_date === "" )
    {
        http_response_code(400);
        exit("Error: Al fields are required!!");
    }

    $stmt = mysqli_prepare($conn, $sql);
    mysqli_stmt_bind_param($stmt, 'ssss',
    $name,
    $email,
    $salary,
    $hire_date
    );
    mysqli_stmt_execute($stmt);

    echo json_encode([
        "Succes!!" => "Employee added successfully",
        "employee_id" => mysqli_insert_id($conn)
    ]);
       exit;
}