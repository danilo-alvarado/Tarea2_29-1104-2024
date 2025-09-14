<%@ Page Title="" Language="C#" MasterPageFile="~/Tarea2.Master" AutoEventWireup="true" CodeBehind="Ejercicio2_29-1104-2024.aspx.cs" Inherits="Tarea2_29_1104_2024.Ejercicio2_29_1104_2024" %>

<asp:Content ID="chpHead" ContentPlaceHolderID="cphHead" runat="server">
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
                width: 80%;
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
            margin-top: 20px;
            font-weight: bold;
            color: #1d47ed;
        }
    </style>
</asp:Content>
<asp:Content ID="cphPrincipal" ContentPlaceHolderID="cphPrincipal" runat="server">
    <div class="center-box1">
        <h3 class="info-title">Ejercicio 2:</h3>
        <p>Crear un formulario web en asp.net para calcular el salario neto que recibirá un empleado si a este se le hacen los siguientes descuentos:</p>
        <table class="tabla-descuentos">
            <thead>
                <tr>
                    <th>Descuento</th>
                    <th>Porcentaje</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>ISSS</td>
                    <td>3% del salario, cuando el salario sea mayor de 657.25</td>
                </tr>
                <tr>
                    <td>Renta</td>
                    <td>10% del salario, cuando el salario sea mayor de 857.15</td>
                </tr>
                <tr>
                    <td>AFP</td>
                    <td>5% del salario, cuando el salario sea mayor de 450.00</td>
                </tr>
                <tr>
                    <td>Seguro</td>
                    <td>4% del salario, cuando sea menor de 1000 y en caso contrario 6%</td>
                </tr>
            </tbody>
        </table>
    </div>
    <div class="center-box2">
        <label for="txtSalario">Ingrese el salario del empleado:</label>
        <asp:TextBox ID="txtSalario" runat="server"></asp:TextBox>

        <asp:Button ID="btnCalcular" runat="server" Text="Calcular Salario Neto"
            CssClass="btn-calcular" OnClick="btnCalcular_Click" />

        <div class="result">
            <asp:Label ID="lblSalarioBruto" runat="server" Text=""></asp:Label><br />
            <asp:Label ID="lblDescuentos" runat="server" Text=""></asp:Label><br />
            <asp:Label ID="lblSalarioNeto" runat="server" Text=""></asp:Label>
        </div>
    </div>
</asp:Content>
