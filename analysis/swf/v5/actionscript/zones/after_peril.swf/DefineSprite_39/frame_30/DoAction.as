this.num -= 3;
if(this.num > 0)
{
   this.num_mc._txt.text = String(this.num);
}
else
{
   this.num_mc._txt.text = "";
   gotoAndStop(1);
}
