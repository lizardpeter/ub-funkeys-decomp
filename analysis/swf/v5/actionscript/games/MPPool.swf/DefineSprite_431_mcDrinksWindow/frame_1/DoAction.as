function LoadSideKick()
{
   var _loc5_ = _global.g_User.sidekick_array.length;
   var _loc3_ = 0;
   var _loc4_;
   while(_loc3_ < _loc5_)
   {
      _loc4_ = this["icon" + _loc3_ + "_mc"];
      if(_loc4_ != undefined)
      {
         _loc4_.clip_id = _global.g_User.sidekick_array[_loc3_].name;
         _loc4_._btn.enabled = false;
         _loc4_.container_mc.loadMovie(_global.g_User.sidekick_array[_loc3_].location);
      }
      _loc3_ = _loc3_ + 1;
   }
}
function onRadioClick(sender)
{
   var _loc2_;
   switch(sender.groupName)
   {
      case "drinkGroup":
         _loc2_ = 1;
         while(_loc2_ < 4)
         {
            this["s" + _loc2_].gotoAndStop(1);
            _loc2_ = _loc2_ + 1;
         }
         this["s" + sender.data].gotoAndStop(2);
         break;
      case "packGroup":
         _loc2_ = 4;
         while(_loc2_ < 8)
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
      drinkGroup.selection = this["d" + sender.data];
      trace(drinkGroup.selection);
   }
   else
   {
      _loc2_ = 4;
      while(_loc2_ < 8)
      {
         this["s" + _loc2_].gotoAndStop(1);
         _loc2_ = _loc2_ + 1;
      }
      sender.gotoAndStop(2);
      packGroup.selection = this["p" + (sender.data - 3)];
      trace(packGroup.selection);
   }
}
function onOkClick()
{
   var drink;
   var cigarete;
   var i = 1;
   while(i <= 5)
   {
      if(eval("d" + i).selected)
      {
         drink = _global.g_User.sidekick_array[i - 1].name;
      }
      if(eval("p" + i).selected)
      {
         ciggarete = _global.g_User.sidekick_array[i + 2].name;
      }
      i++;
   }
   _root.selectSideKick(drink);
   _root.selectSideKick(ciggarete);
   _root.UpdateSidekick(drink);
   _root.UpdateSidekick(ciggarete);
   this._parent.removeMovieClip();
}
function onCancelClick()
{
   this._parent.removeMovieClip();
}
winBack.useHandCursor = false;
_global.g_User.sidekick_array.sortOn("type");
LoadSideKick();
btnOk.onPress = onOkClick;
btnCancel.onPress = onCancelClick;
