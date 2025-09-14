<%@ Page Title="" Language="C#" MasterPageFile="~/Tarea2.Master" AutoEventWireup="true" CodeBehind="Ejercicio1_29-1104-2024.aspx.cs" Inherits="Tarea2_29_1104_2024.Ejercicio1_29_1104_2024" %>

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

        .tabla-descuentos-container {
            display: flex;
            justify-content: center;
            margin: 30px 0;
        }

        .tabla-descuentos {
            width: 50%;
            margin: 30px auto;
            border-collapse: collapse;
            text-align: center;
            font-family: Arial, sans-serif;
        }

            .tabla-descuentos th, .tabla-descuentos td {
                border: 1px solid #1d47ed;
                padding: 10px 15px;
            }

            .tabla-descuentos th {
                background-color: #1d47ed;
                color: white;
            }

            .tabla-descuentos tr:nth-child(even) {
                background-color: #f5f5f5;
            }

            .tabla-descuentos tr:hover {
                background-color: #d0d9ff;
            }

        .center-box2 {
            max-width: 400px;
            margin: 50px auto;
            padding: 30px;
            background-color: #e6f0ff;
            border: 2px solid #1d47ed;
            border-radius: 10px;
            text-align: center;
            font-family: Arial, sans-serif;
        }

            .center-box2 input,
            .center-box2 select,
            .center-box2 button {
                display: block;
                margin: 10px auto;
                padding: 8px;
                font-size: 16px;
            }

        .btn-calcular {
            background-color: #1d47ed;
            color: white;
            border: none;
            border-radius: 5px;
            font-weight: bold;
            cursor: pointer;
        }

            .btn-calcular:hover {
                background-color: #1541b0;
            }

        .result {
            margin-top: 15px;
            font-weight: bold;
            color: #1d47ed;
        }
    </style>
</asp:Content>
<asp:Content ID="cphPrincipal" ContentPlaceHolderID="cphPrincipal" runat="server">
    <div class="center-box1">
        <h3 class="info-title">Ejercicio 1:</h3>
        <p>Realizar un programa en asp.net para calcular el descuento que un cliente recibirá por su compra realizada ,para aplicarle el descuento al cliente se hace con la siguiente tabla:</p>
        <table class="tabla-descuentos">
            <thead>
                <tr>
                    <th>Monto</th>
                    <th>Porcentaje</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>1 - 100</td>
                    <td>10%</td>
                </tr>
                <tr>
                    <td>100.01 - 400</td>
                    <td>15%</td>
                </tr>
                <tr>
                    <td>400.01 - 600</td>
                    <td>20%</td>
                </tr>
                <tr>
                    <td>600.01 en adelante</td>
                    <td>25%</td>
                </tr>
            </tbody>
        </table>
    </div>
    <div class="center-box2">
        <label for="txtCantidad">Ingrese el monto de la compra:</label>
        <asp:TextBox ID="txtCantidad" runat="server" CssClass="input-box"></asp:TextBox>
        <asp:Button ID="btnCalcular" runat="server" Text="Calcular Descuento" CssClass="btn-calcular" OnClick="btnCalcular_Click" Height="72px" />
        <div class="result">
            <asp:Label ID="lblCompra" runat="server" Text=""></asp:Label><br />
            <asp:Label ID="lblPorcentaje" runat="server" Text=""></asp:Label><br />
            <asp:Label ID="lblDescuento" runat="server" Text=""></asp:Label><br />
            <asp:Label ID="lblTotal" runat="server" Text=""></asp:Label>
        </div>
    </div>
</asp:Content>
