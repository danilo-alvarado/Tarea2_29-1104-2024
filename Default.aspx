<%@ Page Title="" Language="C#" MasterPageFile="~/Tarea2.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Tarea2_29_1104_2024.Default_aspx" %>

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
        }

            .center-box h1 {
                color: #1d47ed;
            }

            .center-box p {
                font-size: 16px;
                color: #333;
            }
    </style>
</asp:Content>
<asp:Content ID="cphPrincipal" ContentPlaceHolderID="cphPrincipal" runat="server">
    <div class="center-box">
        <p>Bienvenido a la sección de ejercicios.</p>
        <p>Usa el menú de navegación para entrar a los ejercicios.</p>
    </div>
</asp:Content>
