class controls.popup.fight.CHenchmanPopUp extends CSmartPopup
{
   var _DataMng;
   var _MsgMng;
   var _User;
   var _mcPopup;
   var _mcPopupMng;
   var attachMovie;
   var container_mc;
   var createEmptyMovieClip;
   var gameOver;
   var gameUrl;
   var message_cls;
   var msg_txt;
   var music_mc;
   var popUp_cl;
   var sHenchmanId;
   var user_cls;
   var zone_mc;
   function CHenchmanPopUp()
   {
      super();
      this.initMe();
   }
   function initMe()
   {
      this._mcPopup._visible = true;
      this.popUp_cl = this._mcPopupMng;
      this.message_cls = this._MsgMng;
      this.user_cls = this._User;
      this.zone_mc = this._mcPopup.oParams.zone_mc;
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this.zone_mc.xmlData,"henchman",true);
      this.gameUrl = _loc2_.attributes.game;
      this.gameOver = utils.delegate.DelegateX.create(this,this.fightOver);
      this.sHenchmanId = "henchman";
      if(this.zone_mc.sId == "night")
      {
         this.sHenchmanId = "goya";
      }
      if(this.zone_mc.sId == "day")
      {
         this.sHenchmanId = "dali";
      }
      if(this.zone_mc.sId == "racer")
      {
         this.sHenchmanId = "sr_peril";
      }
      if(this.zone_mc.sId == "realm")
      {
         this.sHenchmanId = "hero";
      }
      if(this.zone_mc.sId == "island")
      {
         this.sHenchmanId = "native";
      }
      if(this.zone_mc.sId == "green")
      {
         this.sHenchmanId = "green";
      }
      this.loadGame();
      this.initSounds();
   }
   function loadGame(Void)
   {
      this.container_mc = this.createEmptyMovieClip("container_mc",105);
      if(this.zone_mc.sId == "realm")
      {
         this.container_mc._x = 125;
         this.container_mc._y = 75;
      }
      this.container_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_MISC","")) + this.gameUrl);
   }
   function fightOver(__score)
   {
      if(this.zone_mc.sId == "racer")
      {
         this.zone_mc.user_cls.addHenchmanStats(this.sHenchmanId,!__score);
         _global.setTimeout(this.zone_mc,"perilIsOver",1000,__score);
         _global.setTimeout(this._mcPopupMng,"closePopup",1000,this._mcPopup);
         return undefined;
      }
      if(this.zone_mc != null)
      {
         this.zone_mc.user_cls.addHenchmanStats(this.sHenchmanId,__score >= 0);
         this.zone_mc.fightIsOver(__score);
      }
      this._mcPopupMng.closePopup(this._mcPopup);
   }
   function getBalance(Void)
   {
      return this.user_cls.getBalance();
   }
   function initCtrls(Void)
   {
      var _loc2_;
      if(this.zone_mc.sId == "racer")
      {
         this.msg_txt = this.container_mc.game_mc.status_txt;
         this.msg_txt.text = this.message_cls.getMsgById("peril_start",[]);
         this.container_mc.lose_s = "\n" + this.message_cls.getMsgById("you_lose",[]);
         this.container_mc.won_s = "\n" + this.message_cls.getMsgById("you_won",[]);
         _loc2_ = this.msg_txt.getTextFormat();
         _loc2_.font = "DefFont_b";
         this.msg_txt.setTextFormat(_loc2_);
         this.msg_txt.setNewTextFormat(_loc2_);
         this.msg_txt.embedFonts = true;
         false;
         this.container_mc.globalSound.setVolume(this.user_cls.getSoundFXVolume());
      }
   }
   function onStartGame(Void)
   {
   }
   function initSounds(Void)
   {
      if(!this.sHenchmanId == "green")
      {
         return undefined;
      }
      this.initMusic();
      this._mcPopupMng.setAnimationActiveTopScreen(false);
   }
   function initMusic(Void)
   {
      this.attachMovie("music_mc","music_mc",200);
      var _loc2_ = this._DataMng.getMusicData(this._mcPopup.type + "_" + this.sHenchmanId);
      if(_loc2_ != null)
      {
         this.music_mc.init(_loc2_.url);
      }
   }
}
