<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Select Genre</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f2f2f2;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .genre-box {
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            width: 90%;
            max-width: 400px;
            text-align: center;
        }
        h2 {
            margin-bottom: 25px;
        }
        select, input[type="submit"] {
            padding: 12px;
            margin-top: 15px;
            width: 100%;
            border-radius: 8px;
            border: 1px solid #ccc;
        }
        input[type="submit"] {
            background-color: #2575fc;
            color: white;
            font-weight: bold;
            border: none;
        }
        input[type="submit"]:hover {
            background-color: #1a5edb;
        }
    </style>
</head>
<body>
    <form class="genre-box" action="recommend" method="post">
        <h2>Select Your Preferred Genre</h2>
        <select name="genre" required>
            <option value="">-- Choose Genre --</option>
            <option value="Poetry">Poetry</option>
            <option value="Adventure">Adventure</option>
            <option value="Fiction">Fiction</option>
            <option value="Philosophical">Philosophical</option>
            <option value="Social Realism">Social Realism</option>
        </select>
        <input type="submit" value="Get Recommendations" />
    </form>
</body>
</html>
