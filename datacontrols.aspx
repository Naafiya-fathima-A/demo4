<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="datacontrols.aspx.cs" Inherits="demo4.datacontrols" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
          <h2>Student Controls Example</h2>
<div style="border:2px solid black; padding:15px; width:300px; background-color:blanchedalmond">
Department (DropDownList)
<br/><br/>
<asp:DropDownList ID="DropDownList1"
runat="server">
</asp:DropDownList>
<br/><br/>
Students (ListBox)
    <br/><br/>
<asp:ListBox ID="ListBox1"
runat="server"
Width="200px"
Height="80px">
</asp:ListBox>
<br/><br/> 
</div>
<div style="border:2px solid black; padding:15px; width:300px; background-color:ghostwhite">
Students Table - GridView
<br/><br/>
<asp:GridView ID="GridView1"
runat="server"
AutoGenerateColumns="true">
</asp:GridView>
<br/><br/> 
Students Display - DataList
<asp:DataList ID="DataList1"
runat="server"
RepeatColumns="1"
CellPadding="10"
CellSpacing="10" OnSelectedIndexChanged="DataList1_SelectedIndexChanged">
<ItemTemplate>
<div style="border:1px solid gray; padding:10px; width:220px; background-color:#f7d7f7">
<b>ID : </b><%# Eval("id") %> <br/>
<b>Name :</b> <%# Eval("name") %> <br/>
<b>Department :</b> <%# Eval("department") %>
</div>
<hr/>
</ItemTemplate>
</asp:DataList>
   </div>

        <div>
        </div>
    </form>
</body>
</html>
