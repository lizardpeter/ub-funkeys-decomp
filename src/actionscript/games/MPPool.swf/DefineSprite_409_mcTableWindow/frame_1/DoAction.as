function onRadioClick(sender)
{
   switch(sender.groupName)
   {
      case "styleGroup":
         for(_loc2_ = 1; _loc2_ < 4; _loc2_++)
         {
            this["s" + _loc2_].gotoAndStop(1);
         }
         this["s" + sender.data].gotoAndStop(2);
         break;
      case "colorGroup":
         for(_loc2_ = 4; _loc2_ < 7; _loc2_++)
         {
            this["s" + _loc2_].gotoAndStop(1);
         }
         this["s" + (sender.data + 3)].gotoAndStop(2);
         break;
   }
}
function onMovieClick(sender)
{
   if(sender.data < 4)
   {
      for(_loc2_ = 1; _loc2_ < 4; _loc2_++)
      {
         this["s" + _loc2_].gotoAndStop(1);
      }
      sender.gotoAndStop(2);
      styleGroup.selection = this["b" + sender.data];
   }
   else
   {
      for(_loc2_ = 4; _loc2_ < 7; _loc2_++)
      {
         this["s" + _loc2_].gotoAndStop(1);
      }
      sender.gotoAndStop(2);
      colorGroup.selection = this["t" + (sender.data - 3)];
   }
}
function onOkClick()
{
   for(var i = 1; i <= 3; i++)
   {
      if(eval("b" + i).selected)
      {
         _root.setTableStyle(i);
      }
      if(eval("t" + i).selected)
      {
         _root.setTableColor(i);
      }
   }
   this._parent.removeMovieClip();
}
function onCancelClick()
{
   this._parent.removeMovieClip();
}
winBack.useHandCursor = false;
btnOk.onPress = onOkClick;
btnCancel.onPress = onCancelClick;
