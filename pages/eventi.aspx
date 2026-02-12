<%@ Page Language="C#" AutoEventWireup="true" CodeFile="eventi.aspx.cs" Inherits="pages_eventi" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no"/>
<link href="../layout/styles/layout.css" rel="stylesheet" type="text/css" media="all"/>
<script src="../js/jquery-1.10.2.js"></script>
<script src="https://www.gstatic.com/firebasejs/5.7.0/firebase.js"></script>
    <title>Amici del Palio - Eventi</title>
</head>
<script type="text/javascript">
    var config = {
    apiKey: "AIzaSyDibmqLtkv_DZwVDOdrKd4Vn-artKi8b_Q",
    authDomain: "amicidelpalioairasca.firebaseapp.com",
    databaseURL: "https://amicidelpalioairasca.firebaseio.com",
    projectId: "amicidelpalioairasca",
    storageBucket: "amicidelpalioairasca.appspot.com",
    messagingSenderId: "248269300710"
    };
    firebase.initializeApp(config);
    $(document).ready(function () {
        var key1 = getUrlVars()["key1"];
        var key2 = getUrlVars()["key2"];
        var key1txt = (key1 + "").replace("%20", " ").replace("%20", " ");
        var key2txt = (key2 + "").replace("%20", " ").replace("%20", " ");
        var keyfind = "";
        if (key1) { keyfind = key1txt + "-"; }
        if (key2) { keyfind = keyfind + key2txt; }
        var floimg = "imgl";
        var floDIV = "";
        var evimmcount = 1;
        //alert("keyfind=" + keyfind);
        var mesistr = new Array( "GEN", "FEB", "MAR","APR","MAG","GIU","LUG","AGO","SET","OTT","NOV","DIC");

        var Ref = firebase.database().ref('eventi').orderByChild("data");
        Ref.once("value").then(function (snapshot) {
            snapshot.forEach(function (childSnapshot) {
                var value = childSnapshot.val();
                vkey = childSnapshot.key;
                vdata = value.data;
                vdescrizione = value.descrizione;
                vtitolo = value.titolo;
                vtipo = value.tipo;
                vimagebool = value.imagebool;

                parts = vdata.split("-");
                xvdata = parts[2] + "/" + parts[1] + "/" + parts[0];
                var imgins = "nessuna immagine"
                if (vimagebool == "1") {
                    imgins = "immagine presente"
                }

                voldhtml = ""+ $("#liseventi").html();
                //alert(keyfind + ">>" +vtipo + "bool:" + vtipo.indexOf(keyfind));
                if (floimg == "imgr") { floimg = "imgl"; floDIV = "";} else {floimg = "imgr";floDIV = " evefigcaptionR";}
                if (!(keyfind) || !(vtipo.indexOf(keyfind))) {
                    var imgins ='../images/imgeventi/nd.png';
                    if (vimagebool == "1") {
                        imagepopulate(vkey, "evimm" + evimmcount);
                        
                    }
                    $("#liseventi").html("<div style=\"min-height: 240px;position:relative; \"><img id=\"evimm" + evimmcount + "\" class=\"" + floimg + " borderedbox inspace-5\" src = \"" + imgins + "\" alt = \"\" /><div class=\"evefigcaption evefigcaptionN" + floDIV + "\" >" + parts[2] + "</div><div class=\"evefigcaption evefigcaptionT" + floDIV + "\" >" + mesistr[parts[1] - 1] + "</div><h1>" + vtitolo + "</h1><p>" + vdescrizione + "</p></div>"+""+voldhtml)

                    //$("#liseventi").html("<tr><td><img id=\"evimm" + evimmcount + "\" class=\"" + floimg + " borderedbox inspace-5\" src = \"" + imgins + "\" alt = \"\" /><h1>" + vtitolo + "</h1><p>" + vdescrizione + "</p>" + "</td></tr>" + voldhtml);
                    
                    
                    evimmcount++;
                }
            })
        });
    
        
        var strtipohead = "<ul><li><a href=\"../default.aspx\">Home</a></li><li><a href=\"eventi.aspx\">Eventi</a></li>";
        if (key1) {
            strtipohead = strtipohead + "<li><a href=\"eventi.aspx?key1=" + key1 + "\">" + key1txt + "</a></li>";
        }
        if (key2) {
            strtipohead = strtipohead + "<li><a href=\"eventi.aspx?key1=" + key1 + "&key2=" + key2 + "\">" + key2txt + "</a></li>";
        }
        strtipohead = strtipohead + "</ul>";
        $("#breadcrumb").html(strtipohead);

    });

    function imagepopulate(vkey, oj) {
      
        var storageRef = firebase.storage().ref();
        starsRef = storageRef.child('imgeventi/' + vkey + '.png');
        starsRef.getDownloadURL().then(function (url) {
            $("#"+oj).attr("src", url);
            }).catch(function (error) {
                switch (error.code) {
                    case 'storage/object-not-found':
                        //alert("File non esiste");
                        break;

                    case 'storage/unauthorized':
                        alert("User doesn't have permission to access the object");
                        break;

                    case 'storage/canceled':
                        alert("User canceled the upload");
                        break;

                    case 'storage/unknown':
                        alert("Unknown error occurred, inspect the server response");
                        break;
                        alert(error);
                }
            });
    }

    function getUrlVars()
    {
        var vars = [], hash;
        var hashes = window.location.href.slice(window.location.href.indexOf('?') + 1).split('&');
        for(var i = 0; i < hashes.length; i++)
        {
            hash = hashes[i].split('=');
            vars.push(hash[0]);
            vars[hash[0]] = hash[1];
        }
        return vars;
    }
</script>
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
                        <li class="active"><a class="drop" href="#">Attività</a>
                            <ul>
                                <li><a href="eventi.aspx">Eventi</a></li>
                                <li><a href="eventi.aspx?key1=Palio dei Borghi&key2=Evento principale">Palio dei Borghi-Evento principale</a></li>
                                <li><a href="eventi.aspx?key1=Palio dei Borghi&key2=Eventi inerenti">Palio dei Borghi-Evento inerenti</a></li>
                                <li><a href="eventi.aspx?key1=Eventi culturali&key2=Lotteria del Palio">Eventi culturali-Lotteria del Palio</a></li>
                                <li><a href="eventi.aspx?key1=Eventi culturali&key2=Fiera di Primavera">Eventi culturali-Fiera di Primavera</a></li>
                            </ul>
                        </li>
                        <li><a href="missione.aspx">Missione</a></li>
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
                    <li><a href="eventi.aspx">Eventi</a></li>

                </ul>
                <!-- ################################################################################################ -->
            </div>
        </div>
        <div class="wrapper row3">
            <main class="hoc container clear">
                <!-- main body -->
                <!-- ################################################################################################ -->
                <div class="sidebar one_quarter first">
                    <h6>Tipologia Eventi</h6>
                    <nav class="sdb_holder">
                        <ul>
                            <li><a href="eventi.aspx">Tutti gli eventi</a></li>
                            <li><a href="eventi.aspx?key1=Palio dei Borghi">Palio dei Borghi</a>
                                <ul>
                                    <li><a href="eventi.aspx?key1=Palio dei Borghi&key2=Evento principale">Evento principale</a></li>
                                    <li><a href="eventi.aspx?key1=Palio dei Borghi&key2=Eventi inerenti">Eventi inerenti</a></li>
                                </ul>
                            </li>
                            <li><a href="eventi.aspx?key1=culturali">Eventi culturali</a>
                                <ul>
                                    <li><a href="eventi.aspx?key1=Eventi culturali&key2=Lotteria del Palio">Lotteria del Palio</a></li>
                                    <li><a href="eventi.aspx?key1=Eventi culturali&key2=Fiera di Primavera">Fiera di Primavera</a></li>
                                </ul>
                            </li>
                            
                        </ul>
                    </nav>
                </div>
            
                <!-- ################################################################################################ -->
                <!-- ################################################################################################ -->
                <div id="liseventi" class="content three_quarter">


                </div>
            </main>
        </div>
    </form>
</body>
</html>
