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
            <section id="srodkowyv3">
                <h3>Zamów Pizze</h3>
                <form action="zamówienia.php" method="POST">
                    <label>Imię<input type="text" name="imie"></label>
                    <br>
                    <br>
                    <label>Nazwisko<input type="text" name="nazwisko"></label>
                    <br>
                    <br>
                    <label>Pizza 
                        <select name="jedzenie">
                            <?php
    $zap=mysqli_query($conn,"SELECT `nazwa` FROM `menu`");
    while($row=mysqli_fetch_row($zap))
        {
            echo "<option>".$row[0]."</option>";
        }
        ?> 
</select>
</label>

<br>
<br>
<label>nr_Telefonu<input type="tel" name="telefon"></label>
<br>
<br>
<label>Miejscowość<input type="text" name="miejscowosc"></label>
<label>Ulica<input type="text" name="ulica"></label>
<br>
<br>

<button type="submit">Zamów</button>
</form>
<?php
 $imie = $_POST["imie"];
 $nazwisko = $_POST["nazwisko"];
 $telefon = $_POST["telefon"];
 $miejscowosc = $_POST["miejscowosc"];
 $ulica = $_POST["ulica"];
 $jedzenie = $_POST["jedzenie"];
 $zap2 = mysqli_query($conn,"INSERT INTO `zamowienia` (`nazwa_jedzenia`, `miejscowosc`, `ulica`) VALUES ('$jedzenie','$miejscowosc','$ulica')");
 
 
 ?>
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