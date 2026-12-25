function setLabelForMe(__btn, __txt, __state)
{
   var _loc3_ = __txt.getTextFormat();
   _loc3_.font = "DefFont_bi";
   __txt.setTextFormat(_loc3_);
   __txt.setNewTextFormat(_loc3_);
   __txt.embedFonts = true;
   false;
   switch(__btn)
   {
      case this.home_btn:
         __txt.text = this.home_str;
         break;
      case this.friend_btn:
         __txt.text = this.friend_str;
         break;
      case this.random_btn:
         __txt.text = this.random_str;
      default:
         return;
   }
}
back_btn.useHandCursor = false;
this.home_str = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT")).MsgMng.getMsgById("label_vm_home");
this.friend_str = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT")).MsgMng.getMsgById("label_vm_fr_cr");
this.random_str = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT")).MsgMng.getMsgById("label_vm_surp");
