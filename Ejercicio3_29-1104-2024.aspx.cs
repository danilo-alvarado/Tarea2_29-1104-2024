using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea2_29_1104_2024
{
    public partial class Ejercicio3_29_1104_2024 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCalcular_Click(object sender, EventArgs e)
        {
            if (int.TryParse(txtCantidadArticulos.Text, out int cantidad) &&
               decimal.TryParse(txtTotalCompra.Text, out decimal totalCompra))
            {
                decimal porcentajeDescuento = 0;

                if (cantidad >= 1 && cantidad <= 5)
                    porcentajeDescuento = 0.10m;
                else if (cantidad >= 6 && cantidad <= 10)
                    porcentajeDescuento = 0.20m;
                else if (cantidad >= 11 && cantidad <= 15)
                    porcentajeDescuento = 0.30m;
                else if (cantidad >= 16 && cantidad <= 20)
                    porcentajeDescuento = 0.40m;
                else if (cantidad >= 21)
                    porcentajeDescuento = 0.50m;

                decimal descuento = totalCompra * porcentajeDescuento;
                decimal totalFinal = totalCompra - descuento;

                lblDescuento.Text = "Descuento aplicado: $" + descuento.ToString("F2") + " (" + (porcentajeDescuento * 100) + "%)";
                lblTotalConDescuento.Text = "Total a pagar con descuento: $" + totalFinal.ToString("F2");
            }
            else
            {
                lblDescuento.Text = "Ingrese valores válidos.";
                lblTotalConDescuento.Text = "";
            }
        }
    }
}