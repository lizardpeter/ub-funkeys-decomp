function onRadioClick(sender)
{
   var _loc2_;
   switch(sender.groupName)
   {
      case "styleGroup":
         _loc2_ = 1;
         while(_loc2_ < 4)
         {
            this["s" + _loc2_].gotoAndStop(1);
            _loc2_ = _loc2_ + 1;
         }
         this["s" + sender.data].gotoAndStop(2);
         break;
      case "colorGroup":
         _loc2_ = 4;
         while(_loc2_ < 7)
         {
            this["s" + _loc2_].gotoAndStop(1);
            _loc2_ = _loc2_ + 1;
         }
         this["s" + (sender.data + 3)].gotoAndStop(2);
      default:
         return;
   }
}
function onMovieClick(sender)
{
   var _loc2_;
   if(sender.data < 4)
   {
      _loc2_ = 1;
      while(_loc2_ < 4)
      {
         this["s" + _loc2_].gotoAndStop(1);
         _loc2_ = _loc2_ + 1;
      }
      sender.gotoAndStop(2);
      styleGroup.selection = this["b" + sender.data];
   }
   else
   {
      _loc2_ = 4;
      while(_loc2_ < 7)
      {
         this["s" + _loc2_].gotoAndStop(1);
         _loc2_ = _loc2_ + 1;
      }
      sender.gotoAndStop(2);
      colorGroup.selection = this["t" + (sender.data - 3)];
   }
}
function onOkClick()
{
   var i = 1;
   while(i <= 3)
   {
      if(eval("b" + i).selected)
      {
         _root.setTableStyle(i);
      }
      if(eval("t" + i).selected)
      {
         _root.setTableColor(i);
      }
      i++;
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
