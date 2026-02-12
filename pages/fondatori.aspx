<%@ Page Language="C#" AutoEventWireup="true" CodeFile="fondatori.aspx.cs" Inherits="pages_fondatori" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no"/>
<link href="../layout/styles/layout.css" rel="stylesheet" type="text/css" media="all"/>
<script src="../js/jquery-1.10.2.js"></script>
<script src="https://www.gstatic.com/firebasejs/5.7.0/firebase.js"></script>
    <title>Amici del Palio - Soci fondatori</title>
</head>
<body>
    <form id="form1" runat="server">
        <div class="wrapper row0">
            <div id="topbar" class="hoc clear"> 
                <!-- ################################################################################################ -->
                <div class="fl_left">
                    <ul>
                        <li><i class="fa fa-phone"></i>+39 339 232 3345</li>
                        <li><i class="fa fa-envelope-o"></i> segreteria@amicidelpalio.it</li>
                    </ul>
                </div>
                <div class="fl_right">
                    <ul>
                        <li><a href="../default.aspx"><i class="fa fa-lg fa-home"></i></a></li>
                        <li id="lilogin"><a href="#" onclick="loginbox('open');">Login</a></li>
                        <li id="liregister"><a href="#">Register</a></li>
                        <li id="lilogout" style="display: none"><a href="#" onclick="loginfun('logout');">Logout</a></li>
                    </ul>
                </div>
                <!-- ################################################################################################ -->
            </div>
        </div>
        <!-- ################################################################################################ -->
        <!-- ################################################################################################ -->
        <!-- ################################################################################################ -->
        <div class="wrapper row1">
            <header id="header" class="hoc clear">
                <div id="logo"> 
                    <!-- ################################################################################################ -->
                    <h1><img src="../images/stendardologo.png" style="margin-right: 20px" /><a href="Default.aspx">Amici del Palio</a><img src="../images/stendardologo.png" style="margin-left: 20px" /></h1>
                    <p>ASSOCIAZIONE DI PROMOZIONE SOCIALE E TURISTICA</p>
                    <!-- ################################################################################################ -->
                </div>
                <nav id="mainav" class="clear"> 
                    <!-- ################################################################################################ -->
                    <ul class="clear">
                        <li><a href="../default.aspx">Home</a></li>
                        <li><a class="drop" href="#">Attività</a>
                            <ul>
                                <li><a href="eventi.aspx">Eventi</a></li>
                                <li><a href="eventi.aspx?key1=Palio dei Borghi&key2=Evento principale">Palio dei Borghi-Evento principale</a></li>
                                <li><a href="eventi.aspx?key1=Palio dei Borghi&key2=Eventi inerenti">Palio dei Borghi-Evento inerenti</a></li>
                                <li><a href="eventi.aspx?key1=Eventi culturali&key2=Lotteria del Palio">Eventi culturali-Lotteria del Palio</a></li>
                                <li><a href="eventi.aspx?key1=Eventi culturali&key2=Fiera di Primavera">Eventi culturali-Fiera di Primavera</a></li>
                            </ul>
                        </li>
                        <li><a href="missione.aspx">Missione</a></li>
                        <li class="active"><a href="fondatori.aspx">Soci fondatori</a></li>
                        <li><a href="gallery.aspx">Gallery</a></li>
                        <li><a href="http://www.sagweb.it/paliodeiborghi/">Palio dei Borghi</a></li>
                        <li id="liconsole" style="display: none"><a class="drop" href="#">Console</a>
                            <ul>
                                <li><a href="pages/gallery.html">Gestione Utenti</a></li>
                                <li><a href="pages/consoleeventi.aspx">Eventi</a></li>
                                <li><a href="pages/sidebar-left.html">Iniziative</a></li>

                            </ul>
                        </li>
                    </ul>
                    <!-- ################################################################################################ -->
                </nav>
            </header>
        </div>
        <div class="wrapper row2">
            <div id="breadcrumb" class="hoc clear"> 
            <!-- ################################################################################################ -->
                <ul>
                    <li><a href="../default.aspx">Home</a></li>
                    <li><a href="fondatori.aspx">Soci Fondatori</a></li>
                </ul>
                <!-- ################################################################################################ -->
            </div>
        </div>
        <div class="wrapper row3">
            <main class="hoc container clear"> 
                <!-- main body -->
                <!-- ################################################################################################ -->
                <div class="content">
                    <h1>Soci Fondatori</h1>
                    <br /><br />
                    <img class="imgl borderedbox inspace-5" src="../images/gianni_tondo.png" alt="">
                    <h1>Presidente - Gianni Napoletano</h1>
                    <p>Personaggio mitico dell'associazione, esempio perenne di dedizione alla causa, instancabile assaggiatore di Prosecco, dote questa, che ne dipinge un Leader esigente, sì, ma gioviale e imprescindibile. </p>
                    <br /><br /><br /><br /><br />
                    <img class="imgr borderedbox inspace-5" src="../images/francesco_tondo.png" alt="">
                    <h1>Vice Presidente - Francesco Stola</h1>
                    <p>Abile fotografo di fama internazionale, si divide tra la cellulosa e la sua grande passione dall'aroma sublime, il grigliatore. Elemento insostituibile per il suo impegno, degno vassallo del regnante Gianni.</p>
                    <br /><br /><br /><br /><br />
                    <img class="imgl borderedbox inspace-5" src="../images/ivan_tondo.png" alt="">
                    <h1>Segretario - Ivan Onofri</h1>
                    <p>Figura di spessore e, soprattutto di peso, si distingue sempre per le sue battute sarcastiche che, aimè, non sempre incontrano il favore del despota in carica. Prima sua mancanza: il proporre sempre l'odiato "service audio" al presidente furioso.</p>
                    <br /><br /><br /><br /><br />
                    <img class="imgr borderedbox inspace-5" src="../images/betta_tondo.png" alt="">
                    <h1>Tesoriere - Elisabetta Onesto Pascuzzi</h1>
                    <p>Instancabile e onnipresente nella vita associativa e non, fidata nelle mansioni burocratiche che svolge con passione colorando il tutto con epigrafi graffianti.</p>
                    <br /><br /><br /><br /><br />
                    <img class="imgl borderedbox inspace-5" src="../images/mirko_tondo.png" alt="">
                    <h1>Consigliere - Mirko Rossato</h1>
                    <p>Esponente di spicco della società Airaschese, partecipa attivamente alle decisioni associative grazie anche al suo mezzo automobilistico (Fiat A 112 - 'Euro -4'), che gli permette di spostarsi con dinamismo per le vie cittadine. Ottimo intenditore di prodotti esplosivi privi di prolvere da sparo.</p>

                </div>
            </main>
        </div>
    </form>
</body>
</html>
