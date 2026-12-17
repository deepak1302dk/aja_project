<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String[][] zFighters = {
        {"Deepak", "Fan of Dragon Ball Z."},
        {"Goku", "The legendary Saiyan hero raised on Earth."},
        {"Vegeta", "The proud Prince of all Saiyans."},
        {"Gohan", "Goku's eldest son with hidden inner power."},
        {"Piccolo", "The wise Namekian warrior and strategist."}
    };
    int powerLevel = 9001;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dragon Ball Z Fan Page</title>
    <style>
        body {
            background-color: #1a1a1a;
            color: #ffffff;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 20px;
            text-align: center;
        }
        header {
            background: linear-gradient(90deg, #ff4e00 0%, #ec9f05 100%);
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(255, 78, 0, 0.4);
        }
        h1 {
            margin: 0;
            font-size: 3rem;
            text-transform: uppercase;
            letter-spacing: 2px;
            text-shadow: 2px 2px #000;
        }
        .container {
            max-width: 800px;
            margin: 30px auto;
            background-color: #262626;
            padding: 20px;
            border-radius: 10px;
            border: 2px solid #ff4e00;
        }
        .series-banner {
            width: 100%;
            max-height: 400px;
            object-fit: cover;
            border-radius: 8px;
            margin: 15px 0;
            border: 1px solid #ec9f05;
        }
        .character-list {
            list-style-type: none;
            padding: 0;
            display: flex;
            justify-content: space-around;
            flex-wrap: wrap;
        }
        .character-card {
            background-color: #333;
            margin: 10px;
            padding: 15px;
            border-radius: 8px;
            width: 150px;
            border-bottom: 4px solid #ec9f05;
        }
        .character-card strong {
            color: #ff4e00;
            display: block;
            margin-bottom: 5px;
        }
        footer {
            margin-top: 5px;
            color: #888;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>

    <header>
        <h1>Dragon Ball Z</h1>
        <p>Welcome to the ultimate Saiyan arena!</p>
    </header>

    <div class="container">
        <h2>About the Series</h2>
        <img class="series-banner" src="https://images8.alphacoders.com/637/thumb-1920-637787.jpg" alt="Goku charging a Spirit Bomb on Namek">

        <p>Dragon Ball Z follows the adventures of the protagonist Goku who, along with his companions, defends the Earth against an assortment of villains ranging from intergalactic space fighters and conquerors, unnaturally powerful androids and nearly indestructible creatures.</p>

        <h2>The Z-Fighters</h2>
        <ul class="character-list">
            <% for (String[] fighter : zFighters) { %>
                <li class="character-card">
                    <strong><%= fighter[0] %></strong>
                    <span><%= fighter[1] %></span>
                </li>
            <% } %>
        </ul>
    </div>

    <footer>
        <p>Power Level: <%= powerLevel %> (Over 9000!!)</p>
        <p>Served from: <%= request.getServerName() %> at <%= new java.util.Date() %></p>
    </footer>

</body>
</html>
