<%@ Page Title="" Language="C#" MasterPageFile="~/Tarea2.Master" AutoEventWireup="true" CodeBehind="Ejercicio7_29-1104-2024.aspx.cs" Inherits="Tarea2_29_1104_2024.Ejercicio7_29_1104_2024" %>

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
            background-color: #e6f0ff;
            border: 2px solid #1d47ed;
            border-radius: 10px;
            text-align: center;
        }

        .numbers-grid {
            display: grid;
            grid-template-columns: repeat(10, 1fr);
            gap: 5px;
            max-width: 600px;
            margin: 20px auto;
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

        .tabla {
            margin: 20px auto;
            width: 200px;
            background: #f5f5f5;
            border-radius: 8px;
            padding: 10px;
            border: 2px solid #1d47ed;
        }

            .tabla p {
                margin: 3px 0;
                text-align: center;
            }
    </style>
</asp:Content>
<asp:Content ID="cphPrincipal" ContentPlaceHolderID="cphPrincipal" runat="server">
    <div class="center-box1">
        <h3 class="info-title">Ejercicio 7:</h3>
        <p>Esta tarea consiste en desarrollar un programa en asp.net que muestra en una tabla los números del 1 al 100, los números serán en botones, cuando el usuario presione clic sobre un botón, se debe de mostrar la tabla de multiplicación del numero seleccionado.</p>
    </div>
    <div class="center-box2">
        <p>Haz clic en un número para ver su tabla de multiplicar:</p>
        <div class="numbers-grid">
            <asp:Repeater ID="rptNumeros" runat="server">
                <ItemTemplate>
                    <asp:Button ID="btnNumero" runat="server"
                        Text='<%# Container.DataItem %>'
                        CommandName="MostrarTabla"
                        CommandArgument='<%# Container.DataItem %>'
                        OnCommand="btnNumero_Command" />
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <hr />

        <div class="tabla">
            <asp:Literal ID="ltlTabla" runat="server"></asp:Literal>
        </div>
    </div>
</asp:Content>
