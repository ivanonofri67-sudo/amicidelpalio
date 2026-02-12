<%@ Page Language="C#" AutoEventWireup="true" CodeFile="gallery.aspx.cs" Inherits="pages_gallery" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no"/>
<link href="../layout/styles/layout.css" rel="stylesheet" type="text/css" media="all"/>
<script src="../js/jquery-1.10.2.js"></script>
<script src="https://www.gstatic.com/firebasejs/5.7.0/firebase.js"></script>
    <title>Amici del Palio - Gallery</title>
</head>
<script type="text/javascript">
    var currentpage = getUrlVars()["pag"];
    if (isNaN(currentpage)) { currentpage = 1; };
 
    var countimg = 0;
    var parcountimg = 0;
    var config = {
    apiKey: "AIzaSyDibmqLtkv_DZwVDOdrKd4Vn-artKi8b_Q",
    authDomain: "amicidelpalioairasca.firebaseapp.com",
    databaseURL: "https://amicidelpalioairasca.firebaseio.com",
    projectId: "amicidelpalioairasca",
    storageBucket: "amicidelpalioairasca.appspot.com",
    messagingSenderId: "248269300710"
    };
    firebase.initializeApp(config);
    $("#lifig").html("n");
    var storageRef = firebase.storage().ref();
    var Ref = firebase.database().ref('gallery').orderByChild("data");
    Ref.once("value").then(function (snapshot) {
        snapshot.forEach(function (childSnapshot) {
            var value = childSnapshot.val();
            vkey = childSnapshot.key;
            vdata = value.data;

            countimg++;
            //parcountimg++;

            //parts = vdata.split("-");
            //xvdata = parts[2] + "/" + parts[1] + "/" + parts[0];

            if ((countimg > (currentpage - 1) * 12) && (countimg <= (currentpage) * 12)) {
                galleryimgload(vkey);
            }

            


            //alert($("#lifig").html());

        })
    }).then(function (gg) {
        //currentpage = 1;
        //countimg = 130;
        //alert(countimg)
        pagetot = Math.floor(countimg / 13) + 1;
        puntipre = true;
        puntipost = true;
        strcurr = "";
        if (currentpage == 1) { pageprev = 1 } else { pageprev = (currentpage - 1) }
        if (currentpage == pagetot) { pagenext = pagetot } else {pagenext=(currentpage + 1)}
        strulpagesel = "<li><a href=\"gallery.aspx?pag=" + pageprev + "\">&laquo; Previous</a></li>";
        for (i = 1; i <= pagetot; i++) {
            if (currentpage > 5 && i > 2 && i < currentpage - 1)  {
                if (puntipre) { strulpagesel += "<li><strong>&hellip;</strong></li>"; puntipre = false; }
 
            } else if (currentpage < pagetot-5 && i < pagetot-1 && i > currentpage + 1) {
                if (puntipost) { strulpagesel += "<li><strong>&hellip;</strong></li>";puntipost = false;}
            } else {
                if (currentpage == i) { strcurr = " class=\"current\"" } else { strcurr = "" };
                strulpagesel += "<li" + strcurr + "><a href=\"gallery.aspx?pag=" + i + "\">" + i + "</a></li>"
            }
        }
        strulpagesel += "<li><a href=\"gallery.aspx?pag=" + pagenext + "\">Next &raquo;</a></li>";
        




            //alert(pagetot);
            $("#ulpagesel").html(strulpagesel);
     });

    function galleryimgload(vkey) {

        


        starsRef = storageRef.child('gallery/' + vkey + '.jpg');
        starsRef.getDownloadURL().then(function (url) {
            //alert(url);
            
            parcountimg++;
            if (parcountimg == 5) { parcountimg = 1 };
            if (parcountimg == 1) { strfirst = " first"; } else { strfirst = ""; };
            //alert(strfirst)
            voldhtml = $("#lifig").html();

            $("#lifig").html(voldhtml + "<li class=\"one_quarter" + strfirst + "\"><img src=\"" + url + "\" alt=\"\" onclick=\"clickimage(this)\"></li>");

        }).catch(function (error) {
            switch (error.code) {
                case 'storage/object-not-found':
                    alert("File non esiste");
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


    function clickimage(oj) {
        $("#myModal").css("display","block")
        $("#imgmodal").attr("src",oj.src)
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
                    <li><a href="gallery.aspx">Galleria</a></li>
                </ul>
                <!-- ################################################################################################ -->
            </div>
        </div>

        <div class="wrapper row3">
        <main class="hoc container clear"> 
            <!-- main body -->
            <!-- ################################################################################################ -->
            <div class="content"> 
                <!-- ################################################################################################ -->
                <div id="gallery">
                    <figure>
                        <header class="heading">Galleria fotografica Associazione</header>
                        <ul id="lifig" class="nospace clear">

               
                        </ul>
                        <figcaption>La nostra storia, la nostra amicizia, la nostra ricerca della gioia non è solo un immagine catturata da un obbiettivo, ma è l'essenza dell'anima che scaturisce dal cuore.</figcaption>
                    </figure>
                </div>
                <!-- ################################################################################################ -->
                <!-- ################################################################################################ -->
                <nav class="pagination">
                    <ul id="ulpagesel">
                    </ul>
                </nav>
                <!-- ################################################################################################ -->
            </div>
            <!-- ################################################################################################ -->
            <!-- / main body -->
            <div class="clear"></div>
        </main>
    </div>
    <div id="myModal" class="modal">

        <!-- The Close Button -->
        <span class="close" onclick="$('#myModal').css('display','none')">&times;</span>
        <img class="modal-content" id="imgmodal">
    </div>

    </form>
</body>
</html>
