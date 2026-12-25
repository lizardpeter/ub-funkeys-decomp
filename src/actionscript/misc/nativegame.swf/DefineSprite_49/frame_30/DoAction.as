this.num -= 3;
if(this.num > 0 && num != null)
{
   this.num_mc._txt.text = String(this.num);
}
else
{
   this._parent._parent._parent.stopCoins();
   this.num_mc._txt.text = "";
   gotoAndStop(1);
}
