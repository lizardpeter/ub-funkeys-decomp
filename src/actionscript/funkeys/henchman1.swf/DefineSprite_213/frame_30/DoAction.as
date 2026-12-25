this.num -= 3;
if(this.num > 0)
{
   this.num_mc._txt.text = String(this.num);
}
else
{
   this._parent._parent.stopFight();
   this.num_mc._txt.text = "";
   gotoAndStop(1);
}
