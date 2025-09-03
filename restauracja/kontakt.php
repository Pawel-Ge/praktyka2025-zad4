<?php
$conn=mysqli_connect("localhost","root","","restauracja");
if(!$conn)
    {
        echo "UPS coś nie wypaliło";
    }


?>
<!DOCTYPE html>
<html lang="pl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <header>
        <h1>Pizza Glasses</h1>
    </header>
    <nav>
        <table id="tablica_uno">
        <tr>
            <td class="wybór"><h3><a  href ="index.php">  Stronę  Główne</a></h3></td>
            <td  class="wybór"><h3><a  href ="zamówienia.php">Zamówienia</a></h3></td>
            <td   class="wybór"><h3><a  href ="kontakt.php">Kontakty</a></h3></td>
        </tr>
    </table>
    </nav>
    <section id="prawy">

</section>
<section id="srodkowyv2">
<h3>Kontakty:</h3>
<p>Adres e-mail:pizzaglasses@gmail.com</p>
<p>Adres:Gliwice ul Zwycięstawa 25 </p>
<p>Numer telefonu:+48 183 123 853 </p>


</section>
<section  id="lewy">
        

    </section>
    <footer>
        <h4>Stronę wykonał:Paweł Gregarek</h4>
    </footer>
</body>
</html>
<?php
mysqli_close($conn);
?>