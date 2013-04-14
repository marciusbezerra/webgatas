using System;
using System.Data;
using System.Configuration;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.IO;

public partial class _Default : System.Web.UI.Page 
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        lsLista.DataSource = (Directory.GetFiles(txEndereco.Text, "*.jp*g"));
        lsLista.DataBind();
    }
    protected void lsLista_SelectedIndexChanged(object sender, EventArgs e)
    {
        imFoto.ImageUrl = lsLista.Text;
        imFoto.DataBind();
    }
}
