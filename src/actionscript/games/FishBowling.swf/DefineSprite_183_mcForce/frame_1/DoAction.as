stop();
this.onEnterFrame = function()
{
   if(txtPower.text == "")
   {
      txtPower.text = _parent.pwrText;
      _parent.resizeThisTextField(txtPower, 130, 10, 20, 140);
   }
};
