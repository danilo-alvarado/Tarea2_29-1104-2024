using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Tarea2_29_1104_2024
{
    public partial class notas : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                decimal e1 = Convert.ToDecimal(Session["E1"]);
                decimal e2 = Convert.ToDecimal(Session["E2"]);
                decimal e3 = Convert.ToDecimal(Session["E3"]);
                decimal e4 = Convert.ToDecimal(Session["E4"]);
                decimal e5 = Convert.ToDecimal(Session["E5"]);

                lblE1.Text = e1.ToString();
                lblE2.Text = e2.ToString();
                lblE3.Text = e3.ToString();
                lblE4.Text = e4.ToString();
                lblE5.Text = e5.ToString();


                decimal p1 = e1 * 0.20m;
                decimal p2 = e2 * 0.15m;
                decimal p3 = e3 * 0.25m;
                decimal p4 = e4 * 0.10m;
                decimal p5 = e5 * 0.30m;

                lblP1.Text = p1.ToString("F2");
                lblP2.Text = p2.ToString("F2");
                lblP3.Text = p3.ToString("F2");
                lblP4.Text = p4.ToString("F2");
                lblP5.Text = p5.ToString("F2");

                decimal notaFinal = p1 + p2 + p3 + p4 + p5;
                lblFinal.Text = notaFinal.ToString("F2");
            }
        }
    }
}
