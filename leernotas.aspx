<%@ Page Title="" Language="C#" MasterPageFile="~/Tarea2.Master" AutoEventWireup="true" CodeBehind="leernotas.aspx.cs" Inherits="Tarea2_29_1104_2024.leernotas" %>

<asp:Content ID="cphHead" ContentPlaceHolderID="cphHead" runat="server">
    <style>
        .form-box {
            max-width: 400px;
            margin: 50px auto;
            padding: 20px;
            background-color: #e6f0ff;
            border: 2px solid #1d47ed;
            border-radius: 10px;
            font-family: Arial, sans-serif;
        }

            .form-box label {
                display: inline-block;
                width: 80px;
                font-weight: bold;
            }

            .form-box input {
                margin: 5px 0;
                padding: 5px;
                width: 200px;
            }

        .btn {
            background-color: #1d47ed;
            color: white;
            border: none;
            border-radius: 5px;
            padding: 10px;
            margin-top: 10px;
            cursor: pointer;
            font-weight: bold;
        }

            .btn:hover {
                background-color: #1541b0;
            }
    </style>
</asp:Content>
<asp:Content ID="cphPrincipal" ContentPlaceHolderID="cphPrincipal" runat="server">
    <div class="form-box">
        <label>Alumno:</label>
        <asp:TextBox ID="txtAlumno" runat="server"></asp:TextBox><br />

        <label>E1:</label><asp:TextBox ID="txtE1" runat="server"></asp:TextBox><br />
        <label>E2:</label><asp:TextBox ID="txtE2" runat="server"></asp:TextBox><br />
        <label>E3:</label><asp:TextBox ID="txtE3" runat="server"></asp:TextBox><br />
        <label>E4:</label><asp:TextBox ID="txtE4" runat="server"></asp:TextBox><br />
        <label>E5:</label><asp:TextBox ID="txtE5" runat="server"></asp:TextBox><br />

        <asp:Button ID="btnCalcular" runat="server" Text="Calcular" CssClass="btn" OnClick="btnCalcular_Click" />
    </div>

</asp:Content>