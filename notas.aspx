<%@ Page Title="" Language="C#" MasterPageFile="~/Tarea2.Master" AutoEventWireup="true" CodeBehind="notas.aspx.cs" Inherits="Tarea2_29_1104_2024.notas" %>

<asp:Content ID="cphHead" ContentPlaceHolderID="cphHead" runat="server">
    <style>
        .table-box {
            max-width: 600px;
            margin: 40px auto;
            border-collapse: collapse;
            font-family: Arial, sans-serif;
        }

            .table-box th, .table-box td {
                border: 1px solid #1d47ed;
                padding: 8px;
                text-align: center;
            }

            .table-box th {
                background-color: #1d47ed;
                color: white;
            }

        .highlight {
            font-weight: bold;
            background-color: #e6f0ff;
        }
    </style>
</asp:Content>
<asp:Content ID="cphPrincipal" ContentPlaceHolderID="cphPrincipal" runat="server">
    <table class="table-box">
        <tr>
            <th>Evaluación</th>
            <th>Nota</th>
            <th>Porcentaje</th>
            <th>Puntos Ganados</th>
        </tr>
        <tr>
            <td>E1</td>
            <td>
                <asp:Label ID="lblE1" runat="server"></asp:Label></td>
            <td>20%</td>
            <td>
                <asp:Label ID="lblP1" runat="server"></asp:Label></td>
        </tr>
        <tr>
            <td>E2</td>
            <td>
                <asp:Label ID="lblE2" runat="server"></asp:Label></td>
            <td>15%</td>
            <td>
                <asp:Label ID="lblP2" runat="server"></asp:Label></td>
        </tr>
        <tr>
            <td>E3</td>
            <td>
                <asp:Label ID="lblE3" runat="server"></asp:Label></td>
            <td>25%</td>
            <td>
                <asp:Label ID="lblP3" runat="server"></asp:Label></td>
        </tr>
        <tr>
            <td>E4</td>
            <td>
                <asp:Label ID="lblE4" runat="server"></asp:Label></td>
            <td>10%</td>
            <td>
                <asp:Label ID="lblP4" runat="server"></asp:Label></td>
        </tr>
        <tr>
            <td>E5</td>
            <td>
                <asp:Label ID="lblE5" runat="server"></asp:Label></td>
            <td>30%</td>
            <td>
                <asp:Label ID="lblP5" runat="server"></asp:Label></td>
        </tr>
        <tr class="highlight">
            <td colspan="3">Nota Final</td>
            <td>
                <asp:Label ID="lblFinal" runat="server"></asp:Label></td>
        </tr>
    </table>
</asp:Content>
