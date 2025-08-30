<?php
$servername = "localhost";
$username = "root";       // change 'root' if your MySQL user is different
$password = "";           // empty string for no password in XAMPP
$dbname = "yourdbname";   // replace with your actual database name

$conn = new mysqli($servername, $username, $password, $dbname);





// Check connection
if ($conn->connect_error) {
  die("Connection failed: " . $conn->connect_error);
}

$master_id = isset($_POST['master_id']) && $_POST['master_id'] !== '' ? intval($_POST['master_id']) : null;
$name = $conn->real_escape_string($_POST['name']);
$description = $conn->real_escape_string($_POST['description']);
$transaction_id = isset($_POST['transaction_id']) && $_POST['transaction_id'] !== '' ? intval($_POST['transaction_id']) : null;
$amount = floatval($_POST['amount']);
$date = $conn->real_escape_string($_POST['date']);

$conn->autocommit(FALSE);

try {
  // Master table insert or update
  if ($master_id) {
    $sql_master = "UPDATE master SET name='$name', description='$description' WHERE id=$master_id";
    if (!$conn->query($sql_master)) {
      throw new Exception("Error updating master: " . $conn->error);
    }
    $master_insert_id = $master_id;
  } else {
    $sql_master = "INSERT INTO master (name, description) VALUES ('$name', '$description')";
    if (!$conn->query($sql_master)) {
      throw new Exception("Error inserting master: " . $conn->error);
    }
    $master_insert_id = $conn->insert_id;
  }

  // Transaction table insert or update
  if ($transaction_id) {
    $sql_transaction = "UPDATE transaction SET master_id=$master_insert_id, amount=$amount, date='$date' WHERE id=$transaction_id";
    if (!$conn->query($sql_transaction)) {
      throw new Exception("Error updating transaction: " . $conn->error);
    }
  } else {
    $sql_transaction = "INSERT INTO transaction (master_id, amount, date) VALUES ($master_insert_id, $amount, '$date')";
    if (!$conn->query($sql_transaction)) {
      throw new Exception("Error inserting transaction: " . $conn->error);
    }
  }

  $conn->commit();
  echo "Records updated successfully.";

} catch (Exception $e) {
  $conn->rollback();
  echo "Transaction failed: " . $e->getMessage();
}

$conn->close();
?>
