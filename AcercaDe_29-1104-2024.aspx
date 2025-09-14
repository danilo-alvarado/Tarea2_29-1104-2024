<%@ Page Title="" Language="C#" MasterPageFile="~/Tarea2.Master" AutoEventWireup="true" CodeBehind="AcercaDe_29-1104-2024.aspx.cs" Inherits="Tarea2_29_1104_2024.AcercaDe" %>

<asp:Content ID="cphHead" ContentPlaceHolderID="cphHead" runat="server">
    <style>
        .center-box {
            max-width: 500px;
            margin: 50px auto;
            padding: 30px;
            background-color: #e6f0ff;
            border: 2px solid #1d47ed;
            border-radius: 10px;
            text-align: center;
            font-family: Arial, sans-serif;
        }

        .numbers-grid input[type="submit"] {
            width: 50px;
            height: 40px;
            background-color: #1d47ed;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
            transition: background-color 0.3s;
        }

            .numbers-grid input[type="submit"]:hover {
                background-color: #1536b7;
            }



        .card {
            width: 600px;
            border: 1px solid #ddd;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            background: white;
        }

        .card-header {
            background-color: #1d47ed;
            color: white;
            padding: 15px;
            border-radius: 8px 8px 0 0;
            text-align: center;
        }

        .info-title {
            margin: 0;
            font-size: 20px;
            font-weight: 600;
        }

        .card-body {
            padding: 20px;
        }

        .row-info {
            display: flex;
            padding: 8px 0;
            border-bottom: 1px solid #eee;
        }

            .row-info:last-child {
                border-bottom: none;
            }

        .info-label {
            font-weight: 600;
            color: #333;
        }

        .col-6 {
            flex: 1;
        }
    </style>
</asp:Content>
<asp:Content ID="cphPrincipal" ContentPlaceHolderID="cphPrincipal" runat="server">
    <div class="center-box">
        <h3>Información del Proyecto</h3>
        <div class="row row-info">
            <div class="col-6 info-label">Carnet:</div>
            <div class="col-6">29-1104-2024</div>
        </div>
        <div class="row row-info">
            <div class="col-6 info-label">Nombre del Alumno:</div>
            <div class="col-6">Elvin Danilo Alvarado Dueñas</div>
        </div>
        <div class="row row-info">
            <div class="col-6 info-label">Materia:</div>
            <div class="col-6">Programación 2</div>
        </div>
        <div class="row row-info">
            <div class="col-6 info-label">Sección:</div>
            <div class="col-6">02</div>
        </div>
        <div class="row row-info">
            <div class="col-6 info-label">Ciclo:</div>
            <div class="col-6">02-2025</div>
        </div>
        <div class="row row-info">
            <div class="col-6 info-label">Docente:</div>
            <div class="col-6">Ing. Hugo Joel Ortiz</div>
        </div>
    </div>
</asp:Content>
