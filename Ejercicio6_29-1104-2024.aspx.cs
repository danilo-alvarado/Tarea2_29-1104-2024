using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea2_29_1104_2024
{
    public partial class Ejercicio6_29_1104_2024 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                rptNumeros.DataSource = new List<int> { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 };
                rptNumeros.DataBind();
            }
        }

        protected void imgNumero_Command(object sender, System.Web.UI.WebControls.CommandEventArgs e)
        {
            int numero = Convert.ToInt32(e.CommandArgument);
            lblNumero.Text = numero.ToString();
            lstTabla.Items.Clear();

            for (int i = 1; i <= 10; i++)
            {
                lstTabla.Items.Add($"{numero} x {i} = {numero * i}");
            }

            pnlTabla.Visible = true;
        }
    }
}