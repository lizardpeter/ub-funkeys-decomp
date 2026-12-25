this._x = _root.msgX;
this._y = _root.msgY;
if(this.getDepth() != 20000)
{
   this.swapDepths(20000);
}
myTextField.myTextField.text = myMsg;
myTextField.myTextField.autoSize = "center";
myTextField.myTextField._y = _root.msgTextStartHeight - myTextField.myTextField.textHeight / 2;
