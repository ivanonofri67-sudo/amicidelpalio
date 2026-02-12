<%@ Page Language="C#" AutoEventWireup="true" CodeFile="consolegallery.aspx.cs" Inherits="pages_consolegallery" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no"/>
<link href="../layout/styles/layout.css" rel="stylesheet" type="text/css" media="all"/>
<script src="../js/jquery-1.10.2.js"></script>
<script src="https://www.gstatic.com/firebasejs/5.7.0/firebase.js"></script>
    <title>Amici del Palio - console Gallery</title>
</head>
<script type="text/javascript">
    var imgmax = 100;
    var imgsel = "";
    var ojsel = null;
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
    var Ref = firebase.database().ref('parametri');
    var strimgtab = "";

    refreshtbodytab();

    function refreshtbodytab() {
        $("#tbodytab").html("");
        var Ref = firebase.database().ref('gallery').orderByChild("data");
        Ref.once("value").then(function (snapshot) {
        snapshot.forEach(function (childSnapshot) {
            var value = childSnapshot.val();
            vkey = childSnapshot.key;
            vdata = value.data;


                //alert("vkey");
            parts = vdata.split("-");
            xvdata = parts[2] + "/" + parts[1] + "/" + parts[0];

            voldhtml=$("#tbodytab").html();

            $("#tbodytab").html(voldhtml + "<tr class=\"trtable\" onclick=\"btgalleryclicklist(this,'" + vkey + "')\"><td>immagine del " + xvdata + "</td></tr>");
        
        //alert(strimgtab);
        
        })
        });
    }
    function btgalleryclicklist(oj,vkkey) {
        $(ojsel).css('background','#f7f7f7')
        ojsel = oj;
        //$(oj).addClass("trtablesel");
        $(oj).css('background', '#F08714');
        
        //$("#evimage").css("display", "inline");
        //$("#progress").css("display", "inline");
        $("#bteliminaimage").css("display", "inline");
        var imgins = '';
        starsRef = storageRef.child('gallery/' + vkkey + '.jpg');
        starsRef.getDownloadURL().then(function (url) {
            imgins = '<img src="' + url + '" style="width:200px;"/>';
            $("#evimage").html(imgins);
            $("#txtkey").html(vkkey);
            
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

    function btgalleryclick(op) {
        if (op == "eliminaimage") {
            $("#boxopacity").css("display","block");
            $("#boxdialog").css("display", "block");
           
        };
        if (op == "eliminaannulla") {
            $("#boxopacity").css("display","none");
            $("#boxdialog").css("display","none");
        }
        if (op == "eliminaok") {
            $("#boxopacity").css("display","none");
            $("#boxdialog").css("display","none");
            
            firebase.database().ref('gallery/' + imgsel).remove();
            

            storageRef = firebase.storage().ref();
            storageRef.child('gallery/' + imgsel + '.jpg').delete().then(function() {
                alert("eliminazione avvenuta con successo");
                window.location.reload();
            }).catch(function(error) {
                alert("errore eliminazione immagine");
            });
            
        }
    }

    function btuploadclick() {
        var newPostKey = firebase.database().ref().child('gallery').push().key;
        btuploadclicksub(newPostKey);
    }
    function btuploadclicksub(pkk) {
        var storageRef = firebase.storage().ref();
        var filex = $('#fileselect').get(0).files[0];
        var ext = filex.name.substring(filex.name.lastIndexOf('.') + 1);
        //alert((ext == "JPG"));
        var metadata = { contentType: filex.type };
        
        if ((ext == "jpg") || (ext == "JPG")) {

            //var uploadTask = storageRef.child('imgeventi/' + $("#Hikeyselect").val() + ".png").put(filex, metadata);
            var uploadTask = storageRef.child('gallery/' + pkk + ".jpg").put(filex, metadata);
            uploadTask.on('state_changed', function (snapshot) {
                var progress = (snapshot.bytesTransferred / snapshot.totalBytes) * 100;
                $("#progress").html('Upl.' + progress.toFixed(0) + '%');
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
                    
                    btuploadclicksub2(pkk);

                });
                $("#bteliminaimage").css("display","block");
            });
        } else {
            alert("Estenzione immagine non .jpg")
        }

    }
    function btuploadclicksub2(pkk) {
        var d = new Date();
        var strDate = d.getFullYear() + "-" + ((d.getMonth()+1)<10 ? '0' : '') + (d.getMonth()+1) + "-" + (d.getDate()<10 ? '0' : '') + d.getDate();
        //alert(strDate);
        firebase.database().ref('gallery/' + pkk).set({
            data:  strDate
        });
        imgsel = pkk;
        $("#txtkey").html(pkk);
        refreshtbodytab();
    }
</script>
<body>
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
                <div style="float:left;">
                    <div class="content">
                        <h1>Gallery</h1>
                        <div class="scrollable" style="border-style: solid; width:100%; height:400px; overflow:auto;">
                            <table >
                                <thead>
                                    <tr>
                                        <th>File</th>
                                    </tr>
                                </thead>
                                <tbody id="tbodytab">


                                </tbody>
                            </table>
                        </div>
                    </div>

                </div>
                <div style="float:left; margin-left: 30px;">
                    <div id="comments">
                        <h2>gestione immagine</h2>
                        <div id="evimage" style="display:block; border: 2px solid #C0C0C0; width: 200px; height: 139px;float: left; margin-left: 20px;"></div>
                        
                        <div id="grbtupload" style=" margin-left: 20px;width:150px;display:block;float:left; ">
                            <input id="fileselect" type="file" />
                            <input id="btupload" type="button" value="Upload" style="margin-top: 10px; cursor: pointer" onclick="btuploadclick();"/>
                            <div id="progress" style="display:block; ">stato :0%</div>
                            <div id="txtkey" style="font-size: x-small; color: #FF0000"></div>
                        <input id="bteliminaimage" type="button" value="Elimina immagine"  style="display:none; width: 150px; margin-top: 10px; cursor:pointer;" onclick="btgalleryclick('eliminaimage')"/>
                        </div>                           

                </div>

                            </div>
                
                
                
            </main>
        </div>
        <div id="boxopacity" style="position:absolute;display:none; top:0px;left:0px; width:100%;height:100%; background:black; opacity:0.5;"></div>
        <div id="boxdialog" style="padding: 20px; display:none; position:absolute; top:40%; left:40%; width:300px; height:100px; background:white; text-align: center;">
            Vuoi realmente Eliminare?
            <input type="button" value="Conferma" style="width: 100px;float:left; cursor:pointer;" onclick="btgalleryclick('eliminaok');" />
            <input type="button" value="Annulla"  style="width: 100px; float:left;margin-left: 50px; cursor:pointer;" onclick="btgalleryclick('eliminaannulla')"/>
            <input id="Hiconfeope" type="hidden" />
        </div>
    </form>
</body>

</html>
