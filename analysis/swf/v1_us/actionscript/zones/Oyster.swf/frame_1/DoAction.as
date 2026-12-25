function startAnimation(bShowPearl)
{
   this.clam_mc.gotoAndPlay("start");
   if(bShowPearl == true)
   {
      this.pearl_mc.gotoAndPlay("start");
   }
}
var mode = "lever";
var pearl_node = null;
