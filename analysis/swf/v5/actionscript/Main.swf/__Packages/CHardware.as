class CHardware
{
   var hardware_mc;
   var owner;
   function CHardware(__owner)
   {
      this.owner = __owner;
      this.init();
   }
   function init(Void)
   {
   }
   function checkNewFunkey(Void)
   {
      CLogger.trace("CHardware::checkNewFunkey: " + utils.storages.CStaticStorage.getData("current_bitty"));
      var _loc2_ = utils.storages.CStaticStorage.getData("current_bitty");
      if(_loc2_ != null)
      {
         this.checkConnectedFunkey(_loc2_.mCode,_loc2_.bCode);
      }
   }
   function checkConnectedFunkey(__mCode, __bCode)
   {
      CLogger.trace("CHardware::checkConnectedFunkey: " + __mCode + ":" + __bCode);
      if(__mCode == null || __bCode == null)
      {
         return undefined;
      }
      if(Boolean(utils.storages.CStaticStorage.getData("playing_game")) || this.owner.gameUpdate || this.owner.update_mc != null)
      {
         if(utils.storages.CStaticStorage.getData("playing_ug_game") == 0)
         {
            return undefined;
         }
      }
      if(__bCode == "00000000")
      {
         if(__mCode == "00000000")
         {
            CLogger.trace("CHardware::showCheckingHardware: " + __mCode + ":" + __bCode);
            this.showCheckingHardware("Make sure that U.B. Funkey is connected","ch_2");
         }
         else if(__mCode == "FFFFFFFF")
         {
            CLogger.trace("CHardware::showCheckingHardware: " + __mCode + ":" + __bCode);
            this.showCheckingHardware("Somethings wrong with U.B. Funkey Can you check it for me?","ch_3");
         }
         else
         {
            this.funkeyIsConnected(__mCode,"mega");
         }
      }
      else if(__bCode == "FFFFFFFF")
      {
         CLogger.trace("CHardware::showCheckingHardware: " + __mCode + ":" + __bCode);
         this.showCheckingHardware("Somethings wrong with U.B. Funkey Can you check it for me?","ch_3");
      }
      else
      {
         this.funkeyIsConnected(__bCode,"bitty");
      }
   }
   function showCheckingHardware(__msg, __id)
   {
      var _loc2_ = this.owner.MsgMng.getMsgById(__id);
      if(_loc2_ == null || _loc2_ == "")
      {
         _loc2_ = __msg.toUpperCase();
      }
      if(this.hardware_mc == null)
      {
         this.hardware_mc = this.owner.attachMovie("hardware_mc","hardware_mc",99999);
         this.hardware_mc.mes_id = __id;
      }
      this.hardware_mc.refreshBtn();
      this.hardware_mc.msg_txt.text = _loc2_;
      CLogger.trace("CHardware::showCheckingHardware: mes " + _loc2_);
   }
   function funkeyIsConnected(__code, __type)
   {
      this.hardware_mc.removeMovieClip();
      this.hardware_mc = null;
      if(this.owner.User.setBittyByte(__code))
      {
         if(Boolean(utils.storages.CStaticStorage.getData("mainmenu_loaded")) == false || this.owner.screenMng_mc.getScreenByType("main_menu") != null)
         {
            return undefined;
         }
         utils.storages.CStaticStorage.setData("current_bitty",null);
         if(Boolean(utils.storages.CStaticStorage.getData("load_game")) && Number(utils.storages.CStaticStorage.getData("OPTIONS_CHECKUPDATE")) > 0)
         {
            this.owner.startUpdate("cu_1",this.owner.getUpdateType());
            utils.storages.CStaticStorage.setData("load_game",false);
         }
         else
         {
            this.owner.endUpdate();
         }
      }
      else if(this.owner.DataMng._nFunkeysNumber > 0)
      {
         this.owner.popUpUnknownFunkey_mc.removeMovieClip();
         this.owner.popUpUnknownFunkey_mc = this.owner.popupMng_mc.openPopup("small",this.owner.MsgMng.getMsgById("update_new_funkey"),0,this.owner,"onStartUpdate",null,"showDefaultUB");
      }
   }
}
