<%@ Page Title="" Language="C#" MasterPageFile="~/Tarea2.Master" AutoEventWireup="true" CodeBehind="Ejercicio6_29-1104-2024.aspx.cs" Inherits="Tarea2_29_1104_2024.Ejercicio6_29_1104_2024" %>

<asp:Content ID="cphHead" ContentPlaceHolderID="cphHead" runat="server">
    <style>
        .center-box1 {
            max-width: 700px;
            margin: 50px auto;
            padding: 20px;
            background-color: #e6f0ff;
            border: 2px solid #1d47ed;
            border-radius: 10px;
            text-align: center;
        }

        .center-box2 {
            max-width: 700px;
            margin: 50px auto;
            padding: 20px;
            background-color: #f9f9f9;
            border: 2px solid #1d47ed;
            border-radius: 10px;
            text-align: center;
        }

        .numbers-grid {
            display: grid;
            grid-template-columns: repeat(5, 1fr);
            gap: 15px;
            justify-items: center;
            margin: 20px 0;
        }

        .num-img {
            width: 60px;
            height: 60px;
            cursor: pointer;
            border: 2px solid transparent;
            border-radius: 5px;
        }

            .num-img:hover {
                border: 2px solid #1d47ed;
                transform: scale(1.1);
                transition: 0.2s;
            }

        .tabla-multi {
            margin-top: 20px;
            padding: 15px;
            background-color: #e6f0ff;
            border-radius: 8px;
            border: 1px solid #1d47ed;
            text-align: left;
            display: inline-block;
        }
    </style>
</asp:Content>
<asp:Content ID="cphPrincipal" ContentPlaceHolderID="cphPrincipal" runat="server">
    <div class="center-box1">
        <h3 class="info-title">Ejercicio 6:</h3>
        <p>Esta tarea consiste en desarrollar un programa en asp.net que muestra en una tabla los números del 1 al 10, los números serán en imágenes, cuando el usuario presione clic sobre una imagen, se debe de mostrar la tabla de multiplicación del número seleccionado.</p>
    </div>
    <div class="center-box2">
        <p>Haz clic en un número para ver su tabla de multiplicar:</p>

        <div class="numbers-grid">
            <asp:Repeater ID="rptNumeros" runat="server">
                <ItemTemplate>
                    <asp:ImageButton ID="imgNumero" runat="server"
                        ImageUrl='<%# "~/Imagenes/" + Container.DataItem + ".png" %>'
                        CommandArgument='<%# Container.DataItem %>'
                        OnCommand="imgNumero_Command"
                        CssClass="num-img" />
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <hr />

        <asp:Panel ID="pnlTabla" runat="server" Visible="false" CssClass="tabla-multi">
            <h3>Tabla de multiplicar del
                <asp:Label ID="lblNumero" runat="server"></asp:Label></h3>
            <asp:BulletedList ID="lstTabla" runat="server"></asp:BulletedList>
        </asp:Panel>
    </div>
</asp:Content>
