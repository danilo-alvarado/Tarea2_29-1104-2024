<%@ Page Title="" Language="C#" MasterPageFile="~/Tarea2.Master" AutoEventWireup="true" CodeBehind="Ejercicio3_29-1104-2024.aspx.cs" Inherits="Tarea2_29_1104_2024.Ejercicio3_29_1104_2024" %>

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
            font-family: Arial, sans-serif;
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
        <h3 class="info-title">SEjercicio 3:</h3>
        <p>Crear un formulario web en asp.net para calcular el valor a pagar por un cliente, si a este se le hacen un descuento de acuerdo a la cantidad de artículos que compre, para calcular el descuento se hace con la siguiente tabla:</p>
        <table class="tabla-descuentos">
            <thead>
                <tr>
                    <th>Cantidad de Articulos</th>
                    <th>Descuento a Aplicar</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>1 hasta 5</td>
                    <td>10% de la compra</td>
                </tr>
                <tr>
                    <td>6 hasta 10</td>
                    <td>20% de la compra</td>
                </tr>
                <tr>
                    <td>11 hasta 15</td>
                    <td>30% de la compra</td>
                </tr>
                <tr>
                    <td>16 hasta 20</td>
                    <td>40% de la compra</td>
                </tr>
                <tr>
                    <td>21 en adelante</td>
                    <td>50% de la compra</td>
                </tr>
            </tbody>
        </table>
    </div>
    <div class="center-box2">
        <label for="txtCantidadArticulos">Cantidad de artículos:</label>
        <asp:TextBox ID="txtCantidadArticulos" runat="server" Height="30px"></asp:TextBox>

        <label for="txtTotalCompra">Total de la compra:</label>
        <asp:TextBox ID="txtTotalCompra" runat="server" Height="30px"></asp:TextBox>

        <asp:Button ID="btnCalcular" runat="server" Text="Calcular Descuento:" CssClass="btn-calcular" OnClick="btnCalcular_Click" Height="61px" />

        <div class="result">
            <asp:Label ID="lblDescuento" runat="server" Text=""></asp:Label><br />
            <asp:Label ID="lblTotalConDescuento" runat="server" Text=""></asp:Label>
        </div>
    </div>
</asp:Content>
