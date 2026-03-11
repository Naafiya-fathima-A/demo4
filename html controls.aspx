<html>
<body>
  <form id="form1" runat="server">
    <div>
      Name: <input type="text" id="txtName" runat="server" /><br /><br />
      Age: <input type="number" id="txtAge" runat="server" /><br /><br />
      <input type="submit" value="Submit" onclick="handleSubmit()" />
      <br /><br />
      <span id="lblOutput" style="color:blue;"></span>
    </div>
  </form>

  <script>
    function handleSubmit() {
      let name = document.getElementById('txtName').value;
      let age = document.getElementById('txtAge').value;
      alert(`Name: ${name}, Age: ${age}`);
      document.getElementById('lblOutput').innerText = `Hello, ${name}`;
    }
  </script>
</body>
</html>
