<?php
class CRUD {
    private $conn;

    // Constructor to initialize database connection
    public function __construct() {
        $this->conn = new mysqli("localhost", "root", "", "enrollment_db");
        if ($this->conn->connect_error) {
            die("Connection failed: " . $this->conn->connect_error);
        }
    }

    // Function to remove school year from database
    public function remove_school_year($id) {
        $sql = "DELETE FROM school_years WHERE id = ?";
        $stmt = $this->conn->prepare($sql);
        $stmt->bind_param("i", $id);
        if ($stmt->execute()) {
            $stmt->close();
            return true; // Return true if deletion is successful
        } else {
            return false; // Return false if deletion fails
        }
    }

    // Other CRUD functions go here...

    // Destructor to close database connection
    public function __destruct() {
        $this->conn->close();
    }
}
?>