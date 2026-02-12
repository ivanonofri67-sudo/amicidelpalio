<%@ Page Language="C#" AutoEventWireup="true" CodeFile="missione.aspx.cs" Inherits="pages_missione" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no"/>
<link href="../layout/styles/layout.css" rel="stylesheet" type="text/css" media="all"/>
<script src="../js/jquery-1.10.2.js"></script>
<script src="https://www.gstatic.com/firebasejs/5.7.0/firebase.js"></script>
    <title>Amici del Palio - Missione</title>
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
                        <li class="active"><a href="missione.aspx">Missione</a></li>
                        <li><a href="fondatori.aspx">Soci fondatori</a></li>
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
                    <li><a href="missione.aspx">Missione</a></li>
                </ul>
                <!-- ################################################################################################ -->
            </div>
        </div>
        <div class="wrapper row3">
            <main class="hoc container clear"> 
                <!-- main body -->
                <!-- ################################################################################################ -->
                <div class="content">
                    <h1>Missione e scopo dell'associazione</h1>
                    <img class="imgr borderedbox inspace-5" src="../images/drappo.png" alt="">
                    <p>L'associazione di promozione sociale e turistica "Amici del Palio", nasce per dare un identità concreta all'organizzazione del Palio dei Borghi di Airasca, manifestazione, quest'ultima, divenuta sempre più una realtà cittadina di spessore sociale e ludico. Una manifestazione che fa del suo contesto un mezzo importante di integrazione e condivisione dei cittadini, unendoli in gare agonistiche e non, sempre con il rispetto e la fratellanza che contraddistingue questa splendida cittadina.</p>
                    <p>Ma l'associazione non si limita esclusivamente alla realizzazione dell'evento principale, essa si prefigge altri orizzonti, sempre mirati allo scopo prioritario che ne ha scaturito la nascita, in particolar modo alla natura di utilità sociale paesana e all'amicizia di ogni cittadino verso ogni suo concittadino.</p>
                    <img class="imgl borderedbox inspace-5" src="../images/gente.png" alt="">

                    <p>Sembrerà una missione troppo utopistica e ottimistica, ma noi, componenti di questa realtà, crediamo veramente molto sulla bellezza di condividere esperienze positive, dove il sorriso, l'abbraccio e la fratellanza, divengono unico mezzo per superare contrasti tra le genti e come antidoto alla depressione che, in alcuni momenti, attanaglia la nostra esistenza. </p>
                    <p>La montagna da scalare è ripida e sconnessa, ma se tutti insieme sapremo aiutarci, il premio della vetta ci regarà un panorama mozzafiato, quello di un paese moderno e unito che sa distinguersi per la sua positività e gioia di vivere.</p>
                    <h1>Grazie Airasca</h1>
                </div>
            </main>
        </div>
    </form>
</body>
</html>
