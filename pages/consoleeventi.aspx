<%@ Page Language="C#" AutoEventWireup="true" CodeFile="consoleeventi.aspx.cs" Inherits="pages_consoleeventi" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no"/>
<link href="../layout/styles/layout.css" rel="stylesheet" type="text/css" media="all"/>
<script src="../js/jquery-1.10.2.js"></script>
<script src="https://www.gstatic.com/firebasejs/5.7.0/firebase.js"></script>
    <title>Amici del Palio - console Eventi</title>
</head>
<script type="text/javascript">
    var loginok = false;
    var ojsel = null;
    var keysel = "";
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
    var Ref = firebase.database().ref('eventi').orderByChild("data");
    Ref.once("value").then(function (snapshot) {
        snapshot.forEach(function (childSnapshot) {
            var value = childSnapshot.val();
            vkey = childSnapshot.key;
            vdata = value.data;
            vdescrizione = value.descrizione;
            vtitolo = value.titolo;
            vtipo = value.tipo;
            if (vtipo) {vtipo = vtipo.replace(" ","_").replace("-"," ");}
            vimagebool = value.imagebool;
                //alert("vkey");
            parts = vdata.split("-");
            xvdata = parts[2] + "/" + parts[1] + "/" + parts[0];
            var imgins = "nessuna immagine"
            if (vimagebool == "1") {
                imgins = "immagine presente"
            }

            voldhtml=$("#tbodytab").html();
            $("#tbodytab").html(voldhtml + "<tr class=\"trtable\" onclick=\"clicktreventi(this,'"+ vkey +"')\"><td>" + xvdata + "</td><td>" + vtitolo + "</td><td>" + vdescrizione + "</td><td>" + vtipo + "</td><td>"+ imgins +"</td></tr>")
        })
    });

    function clicktreventi(oj, key) {
        //$(ojsel).removeClass("trtablesel");
        $(ojsel).css('background','#f7f7f7')
        ojsel = oj;
        //$(oj).addClass("trtablesel");
        $(oj).css('background', '#F08714');
        
        $("#evimage").css("display", "inline");
        $("#progress").css("display", "inline");
        $("#grbtupload").css("display", "inline");

        
        $("#Hikeyselect").val(key);
        var storageRef = firebase.storage().ref();
        var Refedit = firebase.database().ref('eventi/' + key);
        Refedit.once("value").then(function (snapshot) {
            vdata = snapshot.child("data").val();
            vdescrizione = snapshot.child("descrizione").val();
            vtitolo = snapshot.child("titolo").val();
            vtipo = snapshot.child("tipo").val();
            vimagebool = snapshot.child("imagebool").val();
            
            



            //$("#evdata").val(parts[2] + "-" + parts[1] + "-" + parts[0]);
            $("#evdata").val(vdata);
            $("#evdescrizione").val(vdescrizione);
            $("#evtitolo").val(vtitolo);
            $("#evtipo").val(vtipo);
            $("#Hiimagebool").val("0");
            $("#evkey").css("color","#FF0000");
            $("#evkey").html("modifica.:" + key);
            starsRef = storageRef.child('imgeventi/' + key + '.png');
            
            var imgins = '<img src="../images/imgeventi/nd.png" style="width:200px;" />';
            $("#evimage").html(imgins);

            starsRef.getDownloadURL().then(function (url) {
                imgins = '<img src="' + url + '" style="width:200px;"/>';
                $("#Hiimagebool").val("1");
                $("#evimage").html(imgins);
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
            //$("#evimage").html(imgins);

            keysel = key;
            $("#bteliminaevento").css("display","block");
            if (vimagebool=="1") {
                $("#bteliminaimage").css("display","block");
            }
        });

    }

    function btuploadclick() {
        var storageRef = firebase.storage().ref();
        var filex = $('#fileselect').get(0).files[0];
        var ext = filex.name.substring(filex.name.lastIndexOf('.') + 1);
        //alert(ext);
        var metadata = { contentType: filex.type };
        if (ext == "png") {

            //var uploadTask = storageRef.child('imgeventi/' + $("#Hikeyselect").val() + ".png").put(filex, metadata);
            var uploadTask = storageRef.child('imgeventi/' + $("#Hikeyselect").val() + ".png").put(filex, metadata);
            uploadTask.on('state_changed', function (snapshot) {
                var progress = (snapshot.bytesTransferred / snapshot.totalBytes) * 100;
                $("#progress").html('Upl.' + progress + '%');
                switch (snapshot.state) {
                    case firebase.storage.TaskState.PAUSED:
                        $("#progress").html('Upload is paused');
                        break;
                    case firebase.storage.TaskState.RUNNING:
                        break;
                }
            }, function (error) {
                switch (error.code) {
                    case 'storage/unauthorized':
                        alert("User doesn't have permission to access the object");
                        break;
                    case 'storage/canceled':
                        alert("User canceled the upload");
                        break;
                    case 'storage/unknown':
                        alert("Unknown error occurred, inspect error.serverResponse");
                        break;
                }
                }, function () {


                uploadTask.snapshot.ref.getDownloadURL().then(function (downloadURL) { 
                    $("#progress").html('Image ok', downloadURL); 
                    imgins = '<img src="' + downloadURL + '" style="width:200px;"/>';
                        $("#Hiimagebool").val("1");
                        $("#evimage").html(imgins);
                });

                firebase.database().ref('eventi/' + keysel).set({
                    data:  $("#evdata").val(),
                    descrizione: $("#evdescrizione").val(),
                    titolo: $("#evtitolo").val(),
                    tipo: $("#evtipo").val(),
                    imagebool: "1",
                    order: 100000000-1*(""+$("#evdata").val()).replace("-","").replace("-","")
                });
                $("#bteliminaimage").css("display","block");

            });
        } else {
            alert("Estenzione immagine non .PNG")
        }



    }
    function bteventiclick(op) {
        if (op == "conferma") {
            if(keysel!="") {
                firebase.database().ref('eventi/' + keysel).set({
                    data:  $("#evdata").val(),
                    descrizione: $("#evdescrizione").val(),
                    titolo: $("#evtitolo").val(),
                    tipo: $("#evtipo").val(),
                    imagebool: $("#Hiimagebool").val(),
                    order: 100000000-1*(""+$("#evdata").val()).replace("-","").replace("-","")
                });
            } else {
                var newPostKey = firebase.database().ref().child('eventi').push().key;
                firebase.database().ref('eventi/' + newPostKey).set({
                    data: $("#evdata").val(),
                    descrizione: $("#evdescrizione").val(),
                    titolo: $("#evtitolo").val(),
                    tipo: $("#evtipo").val(),
                    imagebool: "0",
                    order: 100000000-1*(""+$("#evdata").val()).replace("-","").replace("-","")
                });
                keysel = newPostKey;
            }
            window.location.reload();
        };
        if ((op == "annulla") || (op=="nuovo")) {
            window.location.reload();
        };
        if ((op == "elimina") || (op == "eliminaimage")) {
            $("#boxopacity").css("display","block");
            $("#boxdialog").css("display", "block");
            $("#Hiconfeope").val(op);
        };
        if (op == "eliminaannulla") {
            $("#boxopacity").css("display","none");
            $("#boxdialog").css("display","none");
        }
        if (op == "eliminaok") {
            $("#boxopacity").css("display","none");
            $("#boxdialog").css("display","none");
            if ($("#Hiconfeope").val() == "elimina") {
                firebase.database().ref('eventi/' + $("#Hikeyselect").val()).remove();
                window.location.reload();
            } else {
                firebase.database().ref('eventi/' + $("#Hikeyselect").val()).set({
                    data:  $("#evdata").val(),
                    descrizione: $("#evdescrizione").val(),
                    titolo: $("#evtitolo").val(),
                    tipo: $("#evtipo").val(),
                    imagebool: "0",
                    order: 100000000-1*(""+$("#evdata").val()).replace("-","").replace("-","")
                });
            }

            storageRef = firebase.storage().ref();
            storageRef.child('imgeventi/' + $("#Hikeyselect").val() + '.png').delete().then(function() {
                alert("eliminazione avvenuta con successo");
                window.location.reload();
            }).catch(function(error) {
                alert("errore eliminazione immagine");
            });
            
        }
        

    }



</script>
<body id="top">
    <form id="form1" runat="server">
        <div class="wrapper row0">
            <div id="topbar" class="hoc clear"> 
                <!-- ################################################################################################ -->
                <div class="fl_left">
                    <ul>
                        <li><i class="fa fa-phone"></i>340 5288641</li>
                        <li><i class="fa fa-envelope-o"></i> segreteria@amicidelpalio.it</li>
                    </ul>
                </div>
                <div class="fl_right">
                    <ul>
                        <li><a href="../default.aspx"><i class="fa fa-lg fa-home"></i></a></li>
                        <li id="lilogout" style="display: inline"><a href="#" onclick="loginfun('logout');">Logout</a></li>
                    </ul>
                </div>
                <!-- ################################################################################################ -->
            </div>
        </div>
        <div id="logattivo" style="position: absolute; right: 5px; top:10px; color: #FF0000;">utente loggato</div>
        <div class="wrapper row3">
            <main class="hoc container clear"> 
                <div id="comments">
                    <h2>Modifica Evento</h2>
                    <div class="one_third first" style="width: 150px;">
                        <label for="evdata">Data evento <span>*</span></label>
                        <input type="date" name="evdata" id="evdata" value="" style="width: 150px;"/>
                    </div>
                    <div class="one_third">
                        <label for="evtitolo">Titolo Evento <span>*</span></label>
                        <input type="text" name="evtitolo" id="evtitolo" value="" size="40" style="width: 300px;"/>
                        
                    </div>
                    <div class="one_third">
                        <label for="evtipo">Tipo Evento <span>*</span></label>
                        <select id="evtipo" name="evtipo">
                            <option selected="selected">Palio dei Borghi-Evento principale</option>
                            <option>Palio dei Borghi-Eventi inerenti</option>
                            <option>Eventi culturali-Lotteria del Palio</option>
                            <option>Eventi culturali-Fiera di Primavera</option>
                        </select>
                        
                    </div>
                    
                    <div class="block clear">
                        <label for="evdescrizione">Descrizione Evento</label>
                        <textarea name="evdescrizione" id="evdescrizione" cols="25" rows="10" style="float: left; width: 550px;"></textarea>
                        <div id="evimage" style="display:none; border: 2px solid #C0C0C0; width: 200px; height: 139px;float: left; margin-left: 20px;"></div>
                        <div id="progress" style="display:none; ">stato :0%</div>
                        <div id="grbtupload" style=" float: left; margin-left: 20px;width:150px;display:none; ">
                            <input id="fileselect" type="file" />
                            <input id="btupload" type="button" value="Upload" style="margin-top: 10px; cursor: pointer" onclick="btuploadclick();"/>
                            <input id="bteliminaimage" type="button" value="Elimina immagine"  style="display:none; width: 150px; margin-top: 10px; cursor:pointer;" onclick="bteventiclick('eliminaimage')"/>

                        </div>
                        
                    </div><div id="evkey" style="color: #008000; font-size: x-small; margin-left: 20px">Nuovo</div>
                    <input id="Hikeyselect" type="hidden" />
                    <input id="Hiimagebool" type="hidden" />
                    <div>
                        <input type="button" value="Conferma" style="width: 100px; float:left;  cursor:pointer;" onclick="bteventiclick('conferma');" />
                        <input type="button" value="Annulla"  style="width: 100px; float:left; margin-left: 50px; cursor:pointer;" onclick="bteventiclick('annulla')"/>

                        <input id="bteliminaevento" type="button" value="Elimina evento"  style="width: 150px; margin-left: 150px;float:left; cursor:pointer; display:none;" onclick="bteventiclick('elimina')"/>
                        <input type="button" value="Nuovo evento"  style=" width: 150px; margin-left: 150px; cursor:pointer;" onclick="bteventiclick('nuovo')"/>

                   </div>
                </div>
                <div class="content">
                    <h1>Eventi</h1>
                    <div class="scrollable">
                        <table>
                            <thead>
                                <tr>
                                    <th>Data</th>
                                    <th>Titolo</th>
                                    <th>Descrizione</th>
                                    <th>Tipo</th>
                                    <th>Foto</th>
                                </tr>
                            </thead>
                            <tbody id="tbodytab">


                            </tbody>
                        </table>
                    </div>
                </div>
                
            </main>
        </div>
        <div id="boxopacity" style="position:absolute;display:none; top:0px;left:0px; width:100%;height:100%; background:black; opacity:0.5;"></div>
        <div id="boxdialog" style="padding: 20px; display:none; position:absolute; top:40%; left:40%; width:300px; height:100px; background:white; text-align: center;">
            Vuoi realmente Eliminare?
            <input type="button" value="Conferma" style="width: 100px;float:left; cursor:pointer;" onclick="bteventiclick('eliminaok');" />
            <input type="button" value="Annulla"  style="width: 100px; float:left;margin-left: 50px; cursor:pointer;" onclick="bteventiclick('eliminaannulla')"/>
            <input id="Hiconfeope" type="hidden" />
        </div>
    </form>
</body>
</html>
