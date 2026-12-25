this._x = _parent.msgX;
this._y = _parent.msgY;
if(this.getDepth() != 20000)
{
   this.swapDepths(20000);
}
myTextField.myTextField.text = myMsg;
myTextField.myTextField.autoSize = "center";
myTextField.myTextField._y = _parent.msgTextStartHeight - myTextField.myTextField.textHeight / 2;
