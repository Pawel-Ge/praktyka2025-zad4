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
<section id="srodkowy">
    <h2>MENU PIZZE</h2>
    <?php
    $zap=mysqli_query($conn,"SELECT `nazwa`,`Cena`,`Opis`,`zdjecie` FROM `menu`")
    ?>
        <table id="menu">
    <?php
        echo"<tr>";
    while($row=mysqli_fetch_array($zap))
        {

            echo "<td><img src='".$row[3]."' id='zdjecia'> <br><p>Nazwa:".$row[0]." <p>Cena:".$row[1]."</p> <p>Opis:<br>".$row[2]."</td>";
            
        }
        echo"</tr>";
         ?>  
        </table>
    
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