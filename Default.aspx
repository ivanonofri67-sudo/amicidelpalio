<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no"/>
<link href="layout/styles/layout.css" rel="stylesheet" type="text/css" media="all"/>
<script src="js/jquery-1.10.2.js"></script>
<script src="https://www.gstatic.com/firebasejs/5.7.0/firebase.js"></script>
    <title>Amici del Palio</title>
</head>
<script type="text/javascript">
    var loginok = false;
    var config = {
    apiKey: "AIzaSyDibmqLtkv_DZwVDOdrKd4Vn-artKi8b_Q",
    authDomain: "amicidelpalioairasca.firebaseapp.com",
    databaseURL: "https://amicidelpalioairasca.firebaseio.com",
    projectId: "amicidelpalioairasca",
    storageBucket: "amicidelpalioairasca.appspot.com",
    messagingSenderId: "248269300710"
    };
    firebase.initializeApp(config);
    var storageRef = firebase.storage().ref();
    $(document).ready(function () {
        if (leggiCookie("utente") != '') {
            loginok = true;
            $("#logattivo").html("admin loggato");
            $("#lilogin").css("display", "none");
            $("#liregister").css("display", "none");
            $("#lilogout").css("display", "inline");
            $("#liconsole").css("display", "inline-block");
        } else {
            loginok = false;
        }

        var Ref = firebase.database().ref('eventi').orderByChild("order");
        var tt = 1;
        Ref.once("value").then(function (snapshot) {
            snapshot.forEach(function (childSnapshot) {
                var value = childSnapshot.val();
                vkey = childSnapshot.key;
                vdata = value.data;
                vdescrizione = value.descrizione;
                vtitolo = value.titolo;
                vtipo = value.tipo;
                //alert("vkey");
                parts = vdata.split("-");
                xvdata = parts[2] + "/" + parts[1] + "/" + parts[0];
                mesistr = new Array( "GEN", "FEB", "MAR","APR","MAG","GIU","LUG","AGO","SET","OTT","NOV","DIC");
                //alert(mesistr[parts[1]-1]);
            
                if (tt <= 3) {
                    $("#eventifigcaption" + tt).html("<time datetime=\"" + parts[0] + "-" + parts[1] + "-" + parts[2] + "T08:15+00:00\"><strong>" + parts[2] + "</strong> <em>" + mesistr[parts[1] - 1] + "</em></time>");
                    $("#eventititolo" + tt).html(vtitolo);
                    $("#eventidescrizione" + tt).html(vdescrizione.substring(0, 50) + "...");

                    parts2 = vtipo.split("-");
                

                    $("#eventitipo" + tt).html("<li>by <a href=\"#\">Admin</a></li><li>in <a href=\"pages/eventi.aspx?key1="+ parts2[0] +"&key2=" + parts2[1] + "\">" + vtipo + "</a></li>")
                    
                                
               
                    eventiimgload(tt, vkey)
                    tt++;
                }
            })
        });
    });
    function eventiimgload(tt,vkey) {
        //alert(tt);
        starsRef = storageRef.child('imgeventi/' + vkey + '.png');
        starsRef.getDownloadURL().then(function (url) {
         //alert(url);

        //var img = document.getElementById("eventifigure" + tt);
        //img.src = url;
        $("#eventifigure" + tt).attr("src", url);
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




    function loginfun(op) {
        if (op == "login") {
            var vlogin = $("#inlogin").val();
            var vpassword = $("#inpassword").val();
            //### controllo login
            if (vlogin = "admin") {
                loginok = true;
                $("#logattivo").html("admin loggato");
                loginbox("close");
                $("#lilogin").css("display", "none");
                $("#liregister").css("display", "none");
                $("#lilogout").css("display", "inline");
                $("#liconsole").css("display", "inline-block");
                scriviCookie('utente','admin',60);
            }
        } else {
            loginok = true;
            $("#logattivo").html("");
            $("#lilogin").css("display", "inline");
            $("#liregister").css("display", "inline");
            $("#lilogout").css("display", "none");
            $("#liconsole").css("display", "none");
            cencellaCookie('utente');
        }
        

    }
    function loginbox(op) {
        if (op == "open") {
            if (!verificaCookie()){ alert("Attenzione cookie non supportati")};
            $("#loginboxx").css("display", "block");
            $("#loginboxx").css("height", "130px");
            $("#btloginok").css("display", "block");
            $("#btloginannulla").css("display", "block");
            $("#inlogin").css("display", "block");
            $("#inpassword").css("display", "block");
            
        } else {
            $("#btloginok").css("display", "none");
            $("#btloginannulla").css("display", "none");
            $("#inlogin").css("display", "none");
            $("#inpassword").css("display", "none");
            $("#loginboxx").css("height", "0px");
            $("#loginboxx").css("display", "none");
        }
    }
    function scriviCookie(nomeCookie,valoreCookie,durataCookie) {
        var scadenza = new Date();
        var adesso = new Date();
        scadenza.setTime(adesso.getTime() + (parseInt(durataCookie) * 60000));
        document.cookie = nomeCookie + '=' + escape(valoreCookie) + '; expires=' + scadenza.toGMTString() + '; path=/';
    }
    function leggiCookie(nomeCookie) {
        if (document.cookie.length > 0) {
            var inizio = document.cookie.indexOf(nomeCookie + "=");
            if (inizio != -1) {
                inizio = inizio + nomeCookie.length + 1;
                var fine = document.cookie.indexOf(";",inizio);
                if (fine == -1) fine = document.cookie.length;
                return unescape(document.cookie.substring(inizio,fine));
            }else{
                return "";
            }
        }
        return "";
    }
    function cencellaCookie(nomeCookie) {
        scriviCookie(nomeCookie,'',-1);
    }
    function verificaCookie() {
        document.cookie = 'verifica_cookie';
        var testcookie = (document.cookie.indexOf('verifica_cookie') != -1) ? true : false;
        return testcookie;
    }
</script>
<body id="top">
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
                        <li><a href="default.aspx"><i class="fa fa-lg fa-home"></i></a></li>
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
                    <h1><img src="images/stendardologo.png" style="margin-right: 20px" /><a href="Default.aspx">Amici del Palio</a><img src="images/stendardologo.png" style="margin-left: 20px" /></h1>
                    <p>ASSOCIAZIONE DI PROMOZIONE SOCIALE E TURISTICA</p>
                    <!-- ################################################################################################ -->
                </div>
                <nav id="mainav" class="clear"> 
                    <!-- ################################################################################################ -->
                    <ul class="clear">
                        <li class="active"><a href="default.aspx">Home</a></li>
                        <li><a class="drop" href="#">Attività</a>
                            <ul>
                                <li><a href="pages/eventi.aspx">Eventi</a></li>
                                <li><a href="pages/eventi.aspx?key1=Palio dei Borghi&key2=Evento principale">Palio dei Borghi-Evento principale</a></li>
                                <li><a href="pages/eventi.aspx?key1=Palio dei Borghi&key2=Eventi inerenti">Palio dei Borghi-Evento inerenti</a></li>
                                <li><a href="pages/eventi.aspx?key1=Eventi culturali&key2=Lotteria del Palio">Eventi culturali-Lotteria del Palio</a></li>
                                <li><a href="pages/eventi.aspx?key1=Eventi culturali&key2=Fiera di Primavera">Eventi culturali-Fiera di Primavera</a></li>
                            </ul>
                        </li>
                        <li><a href="pages/missione.aspx">Missione</a></li>
                        <li><a href="pages/fondatori.aspx">Soci fondatori</a></li>
                        <li><a href="pages/gallery.aspx">Gallery</a></li>
                        <li><a href="http://www.sagweb.it/paliodeiborghi/">Palio dei Borghi</a></li>
                        <li id="liconsole" style="display: none"><a class="drop" href="#">Console</a>
                            <ul>
                                <li><a href="pages/gallery.html">Gestione Utenti</a></li>
                                <li><a href="pages/consoleeventi.aspx">Eventi</a></li>
                                <li><a href="pages/consolegallery.aspx">Gallery</a></li>

                            </ul>
                        </li>
                    </ul>
                    <!-- ################################################################################################ -->
                </nav>
            </header>
        </div>
        <div id="loginboxx" style="padding: 5px; background-color: #CCCCCC; border: 3px solid #ffffff; position: absolute; right: 30px; top:40px; width: 250px; height: 140px; display: none;">
            Login :<input id="inlogin" type="text" style="display: none" />
            Password : <input id="inpassword" type="password" style="display: none" />
            <input id="btloginok" type="button" value="OK" onclick="loginfun('login');" style="float: left; cursor: pointer; display: none;" /><input id="btloginannulla" type="button" value="annulla" onclick="loginbox('close');" style="float: left; margin-left: 10px; cursor: pointer; display: none;" />
        </div>
        <div id="logattivo" style="position: absolute; right: 5px; top:10px; color: #FF0000;"></div>

        <!-- ################################################################################################ -->
        <!-- ################################################################################################ -->
        <!-- ################################################################################################ -->
        <div class="bgded overlay" style="background-image:url('images/backgrounds/01.png');">
            <div id="pageintro" class="hoc clear"> 
            <!-- ################################################################################################ -->
                <div class="flexslider basicslider">
                    <ul class="slides">
                        <li>
                        <article>
                            <p>Associazione di promozione sociale e turistica</p>
                            <h3 class="heading"><img src="images/logos_rev2.png" style="width: 500px;margin-left: 0px;" /></h3>
                            <p>Gli uomini costruiscono troppi muri e mai abbastanza ponti. <br />(SIR ISAAC NEWTON)</p>
                            <footer>
                            <ul class="nospace inline pushright">
                                <li><a class="btn inverse" href="pages/missione.aspx">Missione</a></li>
                                <li><a class="btn inverse" href="pages/fondatori.aspx">Soci Fondatori</a></li>
                            </ul>
                                
                            </footer>
                        </article>
                        </li>
                        <li>
                        <article>
                            <p>L'evento più straordinario di Airasca</p>
                            <h3 class="heading">Palio dei Borghi</h3>
                            <p>Dove amicizia e spensieratezza trovano la loro casa naturale</p>
                            <footer>
                            <ul class="nospace inline pushright">
                                <li><a class="btn inverse" href="http://www.sagweb.it/paliodeiborghi/">Sito</a></li>
                            </ul>
                            </footer>
                        </article>
                        </li>
                        <li>
                        <article>
                            <p>Un paese che evolve</p>
                            <h3 class="heading">Comune di Airasca</h3>
                            <p>Una popolazione che sa unirsi in amicizia a cui nessun sogno è precluso</p>
                            <footer>
                                <ul class="nospace inline pushright">
                                    <li><a class="btn" href="#">Comune</a></li>
                                    <li><a class="btn inverse" href="http://www.comune.airasca.to.it/">Sed lobortis</a></li>
                                </ul>
                            </footer>
                        </article>
                        </li>
                    </ul>
                </div>
                <!-- ################################################################################################ -->
            </div>
        </div>
        <!-- ################################################################################################ -->
        <!-- ################################################################################################ -->
        <!-- ################################################################################################ -->
        <div class="wrapper bgded" style="background-image:url('images/backgrounds/02.png');">
            <div class="hoc split clear">
                <article> 
                    <!-- ################################################################################################ -->
                    <p class="nospace font-xs bold">Associazione di promozione sociale e turistica</p>
                    <h6 class="heading">AMICI DEL PALIO</h6>
                    <p class="btmspace-30">Benvenuti nel sito ufficiale dell'associazione Airaschese nata per organizzare l'evento annuale del Palio dei Borghi ad Airasca e molto altro ancora.</p>
                    <div class="group">
                        <figure class="one_third first"><img src="images/ilgruppo.png" alt="" />
                            <figcaption>Il Gruppo</figcaption>
                        </figure>
                        <figure class="one_third"><img src="images/ilpalio.png" alt="" />
                            <figcaption>Il Palio dei Borghi</figcaption>
                        </figure>
                        <figure class="one_third"><img src="images/ilcomune.png" alt=""/>
                            <figcaption>Il Comune</figcaption>
                        </figure>
                    </div>
                    <footer>
                        <ul class="nospace inline pushright">
                            <li><a class="btn inverse" href="pages/fondatori.aspx">Il gruppo</a></li>
                            <li><a class="btn inverse" href="http://www.sagweb.it/paliodeiborghi/">Palio</a></li>
                            <li><a class="btn inverse" href="http://www.comune.airasca.to.it/">Comune</a></li>
                        </ul>
                    </footer>
                    <!-- ################################################################################################ -->
                </article>
            </div>
        </div>
        <!-- ################################################################################################ -->
        <!-- ################################################################################################ -->
        <!-- ################################################################################################ -->
        <div class="wrapper bgded overlay" style="background-image:url('images/backgrounds/03.png');">
            <div id="cta" class="hoc clear"> 
            <!-- ################################################################################################ -->
                <article>
                    <h2 class="heading">Le nostre Iniziative</h2>
                    <p>I prossimi appuntamenti organizzati e sostenuti</p>
                    <p>L'attività degli Amici del Palio non si limita, esclusivamente, all'organizzazione dello stesso, ma si spinge molto oltre, con eventi di carattere sociale sempre orientati a regalare spensieratezza e divertimento verso la popolazione della nostra ridente comunità Airaschese.</p>
                    <footer><a class="btn inverse" href="pages/eventi.aspx">Calendario</a></footer>
                </article>
                <!-- ################################################################################################ -->
            </div>
        </div>
        <!-- ################################################################################################ -->
        <!-- ################################################################################################ -->
        <!-- ################################################################################################ -->
        <div class="wrapper bgded overlay" style="background-image:url('images/backgrounds/04.png');">
            <main class="hoc container clear"> 
                <!-- main body -->
                <!-- ################################################################################################ -->
                <div class="sectiontitle">
                    <h6 class="heading">Prossimi eventi</h6>
                    <p>Manifesti delle prossime iniziative Airaschesi da noi organizzate o promosse.</p>
                </div>
                <div class="group latest">
                    <article class="one_third first" >
                        <figure><a href="#"><img id="eventifigure1" src="images/demo/320x220.png" alt=""/></a>
                            <figcaption id="eventifigcaption1">
                                <time datetime="2018-11-24T08:15+00:00"><strong>24</strong> <em>Nov</em></time>
                            </figcaption>
                        </figure>
                        <div class="txtwrap">
                            <h4 class="heading" id="eventititolo1">Serata Videostory</h4>
                            <ul id="eventitipo1" class="nospace meta">
                                <li>by <a href="#">Admin</a></li>
                                <li>in <a href="#">Category Name</a></li>
                            </ul>
                            <p id="eventidescrizione1">Serata di rievocazione dell'ultimo Palio dei Borghi di Airasca del 2018. Durante la serata verrà proiettato il video ufficiale dell'evento &hellip;</p>
                            <footer><a href="pages/eventi.aspx">Read More &raquo;</a></footer>
                        </div>
                    </article>
                    <article class="one_third">
                        <figure><a href="#"><img id="eventifigure2"src="images/demo/320x220.png" /></a>
                            <figcaption id="eventifigcaption2">
                                <time datetime="2045-04-05T08:15+00:00"><strong>05</strong> <em>Apr</em></time>
                            </figcaption>
                        </figure>
                        <div class="txtwrap">
                            <h4 class="heading" id="eventititolo2">Nulla molestie efficitur</h4>
                            <ul id="eventitipo2" class="nospace meta">
                                <li>by <a href="#">Admin</a></li>
                                <li>in <a href="#">Category Name</a></li>
                            </ul>
                            <p id="eventidescrizione2">Congue nam mollis elementum erat accumsan rutrum proin viverra ultricies turpis sed blandit fusce quis dui nunc vivamus at&hellip;</p>
                            <footer><a href="pages/eventi.aspx">Read More &raquo;</a></footer>
                        </div>
                    </article>
                    <article class="one_third">
                        <figure><a href="#"><img id="eventifigure3"src="images/demo/320x220.png" alt=""/></a>
                            <figcaption id="eventifigcaption3">
                                <time datetime="2045-04-04T08:15+00:00"><strong>04</strong> <em>Apr</em></time>
                            </figcaption>
                        </figure>
                        <div class="txtwrap">
                            <h4 class="heading" id="eventititolo3">Imperdiet consectetur</h4>
                            <ul id="eventitipo3" class="nospace meta">
                                <li>by <a href="#">Admin</a></li>
                                <li>in <a href="#">Category Name</a></li>
                            </ul>
                            <p  id="eventidescrizione3">Cras egestas quam quis lacinia interdum sed neque turpis blandit id dolor id pretium finibus purus nulla nec orci a libero&hellip;</p>
                            <footer><a href="pages/eventi.aspx">Read More &raquo;</a></footer>
                        </div>
                    </article>
                </div>
                <!-- ################################################################################################ -->
                <!-- / main body -->
                <div class="clear"></div>
            </main>
        </div>
        <!-- ################################################################################################ -->
        <!-- ################################################################################################ -->
        <!-- ################################################################################################ -->
        <div class="wrapper row4" style="display:none;">
            <footer id="footer" class="hoc clear"> 
            <!-- ################################################################################################ -->
                <div class="one_third first">
                <h6 class="heading">Cytocean</h6>
                <nav>
                    <ul class="nospace">
                        <li><a href="index.html"><i class="fa fa-lg fa-home"></i></a></li>
                        <li><a href="#">About</a></li>
                        <li><a href="#">Contact</a></li>
                        <li><a href="#">Terms</a></li>
                        <li><a href="#">Privacy</a></li>
                        <li><a href="#">Cookies</a></li>
                        <li><a href="#">Disclaimer</a></li>
                        <li><a href="#">Online Shop</a></li>
                        <li><a href="#">Sitemap</a></li>
                    </ul>
                </nav>
                <ul class="faico clear">
                    <li><a class="faicon-facebook" href="#"><i class="fa fa-facebook"></i></a></li>
                    <li><a class="faicon-twitter" href="#"><i class="fa fa-twitter"></i></a></li>
                    <li><a class="faicon-dribble" href="#"><i class="fa fa-dribbble"></i></a></li>
                    <li><a class="faicon-linkedin" href="#"><i class="fa fa-linkedin"></i></a></li>
                    <li><a class="faicon-google-plus" href="#"><i class="fa fa-google-plus"></i></a></li>
                    <li><a class="faicon-vk" href="#"><i class="fa fa-vk"></i></a></li>
                </ul>
                </div>
                <div class="one_third">
                <h6 class="heading">Aenean molestie velit</h6>
                <ul class="nospace linklist contact">
                    <li><i class="fa fa-map-marker"></i>
                        <address>Street Name &amp; Number, Town, Postcode/Zip</address>
                    </li>
                    <li><i class="fa fa-phone"></i> +00 (123) 456 7890</li>
                    <li><i class="fa fa-envelope-o"></i> info@domain.com</li>
                </ul>
                </div>
                <div class="one_third">
                <h6 class="heading">Aliquam sit condimentum</h6>
   <!--              <form method="post" action="#"> -->
                    <fieldset>
                        <legend>Newsletter:</legend>
                        <input class="btmspace-15" type="text" value="" placeholder="Name">
                        <input class="btmspace-15" type="text" value="" placeholder="Email">
                        <button type="submit" value="submit">Submit</button>
                    </fieldset>
    <!--    </form>-->
                </div>
                <!-- ################################################################################################ -->
            </footer>
        </div>
        <!-- ################################################################################################ -->
        <!-- ################################################################################################ -->
        <!-- ################################################################################################ -->
        <div class="wrapper row5">
            <div id="copyright" class="hoc clear"> 
                <!-- ################################################################################################ -->
                <p class="fl_left">Copyright &copy; 2019 - All Rights Reserved - <a href="http://www.worklinecomputer.it">Work line computer</a></p>
                <p class="fl_right">Template by <a target="_blank" href="http://www.worklinecomputer.it/" title="Website Templates">Workline template</a></p>
                <!-- ################################################################################################ -->
            </div>
        </div>
        <!-- ################################################################################################ -->
        <!-- ################################################################################################ -->
        <!-- ################################################################################################ -->
        <a id="backtotop" href="#top"><i class="fa fa-chevron-up"></i></a>
        <!-- JAVASCRIPTS -->
        <script src="layout/scripts/jquery.min.js"></script>
        <script src="layout/scripts/jquery.backtotop.js"></script>
        <script src="layout/scripts/jquery.mobilemenu.js"></script>
        <script src="layout/scripts/jquery.flexslider-min.js"></script>


    </form>
</body>

</html>
