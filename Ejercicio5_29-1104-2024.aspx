<%@ Page Title="" Language="C#" MasterPageFile="~/Tarea2.Master" AutoEventWireup="true" CodeBehind="Ejercicio5_29-1104-2024.aspx.cs" Inherits="Tarea2_29_1104_2024.Ejercicio5_29_1104_2024" %>

<asp:Content ID="cphHead" ContentPlaceHolderID="cphHead" runat="server">
    <style>
        .center-box1 {
            max-width: 600px;
            margin: 50px auto;
            padding: 30px;
            background-color: #e6f0ff;
            border: 2px solid #1d47ed;
            border-radius: 10px;
            text-align: center;
            font-family: Arial, sans-serif;
        }

        .center-box2 {
            max-width: 500px;
            margin: 50px auto;
            padding: 30px;
            background-color: #e6f0ff;
            border: 2px solid #1d47ed;
            border-radius: 10px;
            text-align: center;
            font-family: Arial, sans-serif;
        }

        .btn-nav {
            display: inline-block;
            padding: 10px 20px;
            background-color: #1d47ed;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
        }

            .btn-nav:hover {
                background-color: #1541b0;
            }
    </style>
</asp:Content>
<asp:Content ID="cphPrincipal" ContentPlaceHolderID="cphPrincipal" runat="server">
    <div class="center-box1">
        <h3 class="info-title">Ejercicio 5:</h3>
        <p>Crear una formulario en asp.net para capturar los datos generales del alumno, este archivo tendrá el nombre de leernotas.aspx la estructura del documento es el siguiente:</p>
    </div>
    <div class="center-box2">
        <p>Ingresa primero las notas y luego selecciona ver resultados:</p>

        <asp:HyperLink ID="lnkLeerNotas" runat="server" NavigateUrl="~/leernotas.aspx" CssClass="btn-nav">Ingresar Notas</asp:HyperLink>
        <br />
        <br />
        <asp:HyperLink ID="lnkVerNotas" runat="server" NavigateUrl="~/notas.aspx" CssClass="btn-nav">Ver Resultados</asp:HyperLink>
    </div>
</asp:Content>