

$(document).ready(function () {
    $(".group1").colorbox({ rel: 'group1' });
});

var webgatas = angular.module("webgatas", []);

webgatas.controller("imagescontroller", function($scope, $http) {

    $scope.directory = null;
    $scope.imageList = null;
    $scope.errorMsg = null;
    $scope.waitMsg = null;

    $scope.getImages = function () {

        $scope.errorMsg = null;

        if ($scope.directory) {
            $scope.waitMsg = "Aguarde...";
            $http.get('http://localhost:49459/GetImages.aspx?d=' + $scope.directory).
              success(function (data) {
                  $scope.imageList = data;
                  if (!data || data.length == 0) {
                      $scope.errorMsg = 'Nenhum arquivo encontrado!';
                  }
                }).
              error(function (data) {
                  $scope.errorMsg = 'Erro: ' + data;
              }).then(function() {
                $scope.waitMsg = null;
            });
        }
        else 
            $scope.errorMsg = 'O diretório precisa ser informado!';
    }
});