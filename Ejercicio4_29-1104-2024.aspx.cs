using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea2_29_1104_2024
{
    public partial class Ejercicio4_29_1104_2024 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCalcular_Click(object sender, EventArgs e)
        {
            if (decimal.TryParse(txtCompra.Text, out decimal compra))
            {
                decimal descuento = 0;

                if (compra >= 0.01m && compra <= 1000.00m)
                {
                    descuento = compra * 0.10m;
                }
                else if (compra >= 1000.01m && compra <= 3000.00m)
                {
                    descuento = compra * 0.20m;
                }
                else if (compra > 3000.00m)
                {
                    descuento = compra * 0.30m;
                }

                decimal totalPagar = compra - descuento;

                lblValorDescuento.Text = "Valor a Descontar: $" + descuento.ToString("F2");
                lblTotalPagar.Text = "Total a Pagar: $" + totalPagar.ToString("F2");
            }
            else
            {
                lblValorDescuento.Text = "Ingrese un valor válido.";
                lblTotalPagar.Text = "";
            }
        }
    }
}