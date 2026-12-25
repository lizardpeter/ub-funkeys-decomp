function LoadSideKick()
{
   var _loc5_ = _global.g_User.sidekick_array.length;
   for(var _loc3_ = 0; _loc3_ < _loc5_; _loc3_++)
   {
      _loc4_ = this["icon" + _loc3_ + "_mc"];
      if(_loc4_ != undefined)
      {
         _loc4_.clip_id = _global.g_User.sidekick_array[_loc3_].name;
         _loc4_._btn.enabled = false;
         _loc4_.container_mc.loadMovie(_global.g_User.sidekick_array[_loc3_].location);
      }
   }
}
function onRadioClick(sender)
{
   switch(sender.groupName)
   {
      case "drinkGroup":
         for(_loc2_ = 1; _loc2_ < 4; _loc2_++)
         {
            this["s" + _loc2_].gotoAndStop(1);
         }
         this["s" + sender.data].gotoAndStop(2);
         break;
      case "packGroup":
         for(_loc2_ = 4; _loc2_ < 8; _loc2_++)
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
      drinkGroup.selection = this["d" + sender.data];
      trace(drinkGroup.selection);
   }
   else
   {
      for(_loc2_ = 4; _loc2_ < 8; _loc2_++)
      {
         this["s" + _loc2_].gotoAndStop(1);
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
   for(var i = 1; i <= 5; i++)
   {
      if(eval("d" + i).selected)
      {
         drink = _global.g_User.sidekick_array[i - 1].name;
      }
      if(eval("p" + i).selected)
      {
         ciggarete = _global.g_User.sidekick_array[i + 2].name;
      }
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
