<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<%@ Import Namespace="System.IO" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Web Gatas!</title>
    <script src="Scripts/jquery-1.9.1.min.js"></script>
    <link href="Content/bootstrap.css" rel="stylesheet" />
    <script src="Scripts/bootstrap.min.js"></script>
    <script src="Scripts/angular.js"></script>
    <script src="Scripts/webgatas.js"></script>
    <link href="Content/Site.css" rel="stylesheet" />
    <link href="Scripts/colorbox/colorbox.css" rel="stylesheet" />
    <script src="Scripts/colorbox/jquery.colorbox.js"></script>
</head>
<body ng-app="webgatas" ng-controller="imagescontroller">
    <div class="alert alert-danger" ng-show="errorMsg" role="alert">{{ errorMsg }}</div>
    <div class="alert alert-info" ng-show="waitMsg" role="alert">{{ waitMsg }}</div>
    <form id="form1" runat="server" class="form-inline">
        <h1>SUPER GATAS!! 2007</h1>
        <div class="form-group">
            <label for="directory" class="sr-only">Diretório:</label>
            <input type="text" class="form-control" ng-model="directory" id="directory" placeholder="Diretório">
        </div>
        <button onclick="return false;" class="btn btn-default" ng-enabled="!waitMsg" ng-click="getImages()">Listar gatas!</button>
    </form>
    <a ng-repeat='item in imageList' href='Image.aspx?p={{ item.Filename }}' class="group1 cboxElement" title="{{ item.Description }}">
        <img src='Image.aspx?p={{ item.Filename }}' />
    </a>

</body>

</html>
