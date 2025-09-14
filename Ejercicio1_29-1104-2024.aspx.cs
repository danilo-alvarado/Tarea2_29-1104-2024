using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea2_29_1104_2024
{
    public partial class Ejercicio1_29_1104_2024 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCalcular_Click(object sender, EventArgs e)
        {
            if (decimal.TryParse(txtCantidad.Text, out decimal compra))
            {
                decimal porcentaje = 0;

                if (compra >= 1 && compra <= 100)
                    porcentaje = 0.10m;
                else if (compra > 100 && compra <= 400)
                    porcentaje = 0.15m;
                else if (compra > 400 && compra <= 600)
                    porcentaje = 0.20m;
                else if (compra > 600)
                    porcentaje = 0.25m;

                decimal descuento = compra * porcentaje;
                decimal total = compra - descuento;

                lblCompra.Text = "Monto comprado: $" + compra.ToString("F2");
                lblPorcentaje.Text = "Porcentaje aplicado: " + (porcentaje * 100) + "%";
                lblDescuento.Text = "Monto de descuento: $" + descuento.ToString("F2");
                lblTotal.Text = "Total a pagar: $" + total.ToString("F2");
            }
            else
            {
                lblCompra.Text = "Ingrese un monto válido.";
                lblPorcentaje.Text = "";
                lblDescuento.Text = "";
                lblTotal.Text = "";
            }
        }
    }
}

