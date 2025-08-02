<?php
session_start();
//Connection 
include "connection.php";

//Signup Form
if(isset($_POST['register'])){
    $name = $_POST['uname'];
    $email = $_POST['uemail'];
    $pass = $_POST['upass'];
    $role = $_POST['role'];

 $query = mysqli_query($con, "SELECT Email FROM login WHERE Email = '$email'");

// echo mysqli_num_rows($query);

    if(mysqli_num_rows($query) >0 ){
        echo "<script>
        alert('Email already Exist!');
        location.assign('signup.php')
        </script>";

    }else{

        $myquery = mysqli_query($con, "INSERT INTO login(Name, Email, Password, Role) VALUES ('$name', '$email', '$pass', '$role')");

        if($myquery){
         echo "<script>
         alert('Data Inserted Successfully');
         location.assign('signup.php')
         </script>";
        }       
     }
    
    }


    // login

    if(isset($_POST['login'])){
    $email = $_POST['uemail'];
    $pass = $_POST['upass'];

    $query = mysqli_query($con, "SELECT * FROM login WHERE Email = '$email' AND Password = '$pass'");

    if(mysqli_num_rows($query) == 1){
        $data = mysqli_fetch_assoc($query);

     
            if($data['Role'] == 'admin'){
                $_SESSION['admin'] = $data['Name'];
                echo "<script>
                alert('Login Successfully');
                location.assign('admin_panel/public.php?index');
                </script>";
            } 
            
            elseif($data['Role'] == 'manager'){
                $_SESSION['manager_id'] = $data['id'];
                $_SESSION['manager_name'] = $data['Name'];
                echo "<script>
                alert('Login Successfully');
                location.assign('prodpublic.php?index');
                </script>";
            } 
            
            
            else {
                $_SESSION['tester_id'] = $data['id'];
                $_SESSION['tester_name'] = $data['Name'];
                echo "<script>
                alert('Login Successfully');
                location.assign('testpublic.php?index');
                </script>";
            }
       
    } else {
        echo "<script>
        alert('Email or password is incorrect');
        location.assign('login.php');
        </script>";
    }
}

//Add Product

if(isset($_POST['add_product'])){

    $pname = $_POST['p_name'];
    $pdescript = $_POST['p_descript'];
    $pqty = $_POST['p_qty'];
    $pprice = $_POST['p_price'];
    $cat_id = $_POST['cat_id'];

    // echo "<pre>";
    // print_r($_FILES);
    // "</pre>";

    $image_name = $_FILES['p_image']['name'];
    $image_size = $_FILES['p_image']['size'];
    $tmp_name = $_FILES['p_image']['tmp_name'];
    $image_type = pathinfo($image_name, PATHINFO_EXTENSION);
    $destination = "image/" . $image_name;

    if($image_size <= 10000000){

        if($image_type == "jpg" || $image_type == "png" || $image_type == "jpeg"){

            if(move_uploaded_file($tmp_name , $destination)){
                $query = mysqli_query( $con,"INSERT INTO add_product( p_name, p_description, p_qty, p_price, cat_id, p_image)VALUES('$pname', '$pdescript', '$pqty', '$pprice', '$cat_id', '$image_name')");

                if($query){
                    echo "<script>
                    alert('Product inserted successfully');
                    location.assign('admin_page/public.php?add_product')
                    </script>";
                }

            }else{
                echo "<script>
                alert('Product not inserted');
                location.assign('admin_page/public.php?add_product')
                </script>";
            }

        }else{
            echo "<script>
            alert('Only allow jpg , png or jpeg file');
            location.assign('admin_page/public.php?add_product')
            </script>";
        }

    }else{
        echo "<script>
        alert('Image size should be less than or equal to 10MB');
        location.assign('admin_page/public.php?add_product')
        </script>";
    }
}

?>