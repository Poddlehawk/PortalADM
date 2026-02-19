<%@ Page Title="" Language="C#" MasterPageFile="~/Default.Master" AutoEventWireup="true" CodeBehind="wfrReporte.aspx.cs" Inherits="NtLinkAdministracion.wfrReporte" %>
<%@ Register TagPrefix="asp" Namespace="AjaxControlToolkit" Assembly="AjaxControlToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
<link href="Styles/StyleBoton.css" rel="stylesheet" type="text/css" />
	<style type="text/css">
	.mpeBack
	{
		background-color: Gray;
		filter: alpha(opacity=70);
		opacity: 0.7;
	}
	</style>
	<h1>Anular la cancelación</h1>
	<p>
		<asp:Label runat="server" ID="lblError" ForeColor="Red" />
	</p>
   

	<div style="clear: both"></div>
	<table style="width:50%;">
		<tr>
			
			<td>UUID:</td>
			<td colspan="4"><asp:TextBox runat="server" ID="txtTexto" Style="width:100%;" /></td>
			
		</tr>

		<tr>
		
			<td>
			</td>
            	<td>
			</td>
			<td>
			</td>
			<td />
			<td style="text-align: right;"><asp:Button runat="server" ID="btnBuscar" Text="Buscar" class="btn btn-primary"
			 onclick="btnBuscar_Click" /></td>
     	</tr>
	</table>
     <div style="height: 950%; overflow-y: scroll" >
        <asp:HiddenField runat="server" ID="hidSel" Value="Sel"/>
        <asp:GridView ShowFooter="True" runat="server" ID="gvFacturas" 
            AutoGenerateColumns="False" DataKeyNames="Guid,IdCliente,idventa"
		onrowcommand="gvFacturas_RowCommand" AllowPaging="True" PageSize="6" Width="95%"
	onrowdatabound="gvFacturas_RowDataBound" style="margin-top: 0px">
		<PagerSettings Position="Bottom" Visible="true" />
	    <FooterStyle BackColor="GreenYellow" Font-Bold="True" />
		<Columns>
			<asp:BoundField HeaderText="Folio" DataField="folio" />
			<asp:BoundField HeaderText="Folio Fiscal" DataField="Guid" />
			<asp:BoundField HeaderText="Fecha" DataField="fecha" DataFormatString="{0:d}" />
			<asp:BoundField HeaderText="Cliente" DataField="Cliente" />
            <asp:BoundField HeaderText="RFC" DataField="Rfc" />
			<asp:BoundField HeaderText="% I.V.A." DataField="PorcentajeIva" DataFormatString="{0:F2}" ItemStyle-HorizontalAlign="Right" />
			<asp:BoundField HeaderText="SubTotal" DataField="Subtotal" DataFormatString="{0:C}" ItemStyle-HorizontalAlign="Right" />
			<asp:BoundField HeaderText="I.V.A." DataField="IVA" DataFormatString="{0:C}" ItemStyle-HorizontalAlign="Right" />
            <asp:BoundField HeaderText="Retención I.V.A." DataField="RetIva" DataFormatString="{0:C}" ItemStyle-HorizontalAlign="Right" />
            <asp:BoundField HeaderText="Retención I.S.R." DataField="RetIsr" DataFormatString="{0:C}" ItemStyle-HorizontalAlign="Right" />
            <asp:BoundField HeaderText="I.E.P.S." DataField="Ieps" DataFormatString="{0:C}" ItemStyle-HorizontalAlign="Right" />

			<asp:BoundField HeaderText="Total" DataField="Total" DataFormatString="{0:C}" ItemStyle-HorizontalAlign="Right" />
            <asp:BoundField HeaderText="Usuario" DataField="Usuario"/>
			<asp:BoundField HeaderText="Status" DataField="StatusFactura"/>
		<%--	<asp:ButtonField ButtonType="Link" Text="Pagar" CommandName="Pagar" />
			<asp:ButtonField ButtonType="Link" Text="XML" CommandName="DescargarXml" />
			<asp:ButtonField ButtonType="Link" Text="PDF" CommandName="DescargarPdf" />
			<asp:ButtonField ButtonType="Link" Text="Enviar Email" CommandName="EnviarEmail" />
        --%>    <asp:TemplateField  HeaderText="Anular">
                <ItemTemplate>
                    <asp:Button runat="server" Text='<%#  "Cancelar"  %>'  CommandName='<%#  "Cancelar"  %>' ID="btnCancelarf" CommandArgument='<%#Eval("idventa") %>' />
                    <asp:ConfirmButtonExtender ID="ConfirmButtonExtender1" runat="server" TargetControlID="btnCancelarf" ConfirmText="¿ Anular Cancelar?" Enabled='<%# (short)Eval("Cancelado") != 1  %>' />
                </ItemTemplate>
            </asp:TemplateField>
          <%--  <asp:TemplateField  HeaderText="Seleccionar">
                <HeaderTemplate>
                    <asp:Button runat="server" ID="btnSelectAll" Text='<%# this.SelText %>' CommandName="SelectAll" />
                </HeaderTemplate>
                <ItemTemplate>
                    
                    <asp:CheckBox ID="cbChecked" runat="server" Checked='<%# (bool)Eval("Seleccionar") %>'/>
                </ItemTemplate>
            </asp:TemplateField>--%>
		</Columns>
	</asp:GridView> 
    </div>
	
   

    <asp:ModalPopupExtender runat="server" ID="mpeCancelar" TargetControlID="btnCancelarDummy" BackgroundCssClass="mpeBack"
	 CancelControlID="btnCerrarCancelar" PopupControlID="pnlCancelar" />
	<asp:Panel runat="server" ID="pnlCancelar" style="text-align: center;" CssClass="page3"  BackColor="White">
		<h1>Cancelar CFDI</h1>
		
        <table class="table" align="center">
         <tr>
		<td>
        	Motivo: <asp:Label runat="server" ID="txtMotivo" />
             <asp:DropDownList runat="server" ID="ddlMotivo" style="margin-left: 0px"  CssClass="form-control2"  Width="250px">
                         <asp:ListItem runat="server" Value="01" Text="Comprobante emitido con errores con relación" ></asp:ListItem>
                         <asp:ListItem runat="server" Value="02" Text="Comprobante emitido con errores sin relación" ></asp:ListItem>
                         <asp:ListItem runat="server" Value="03" Text="No se llevó a cabo la operación" ></asp:ListItem>
                         <asp:ListItem runat="server" Value="04" Text="Operación nominativa relacionada en la factura global" ></asp:ListItem>
                    </asp:DropDownList>   
		</td>
        </tr>
		
			<tr>
        <td>
			FolioSustituto:
			<asp:TextBox runat="server" ID="txtFolioSustituto" CssClass="form-control0" 
                 />
		</td>
		</tr>
		<tr>
        <td><asp:Button runat="server" ID="btnCancelarSAT" Text="Cancelar" onclick="btnCancelarSAT_Click"  class="btn btn-primary"/>&nbsp;&nbsp;
		<asp:Button runat="server" ID="btnCerrarCancelar" Text="Salir" class="btn btn-primary"/>
        </td>
        </tr>
        </table>
	</asp:Panel>


	<asp:Button runat="server" ID="btnEmailDummy" style="display: none;"/>
	<asp:Button runat="server" ID="btnPagarDummy" style="display: none;"/>
    <asp:Button runat="server" ID="btnCancelarDummy" style="display: none;" class="btn btn-primary"/>
 
</asp:Content>
