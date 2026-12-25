class whackmouse.Main extends _arkadium_eek.Main
{
   static var _cInstance = null;
   function Main()
   {
      super();
   }
   static function getInstance()
   {
      if(!whackmouse.Main._cInstance)
      {
         whackmouse.Main._cInstance = new whackmouse.Main();
      }
      return whackmouse.Main._cInstance;
   }
   function onInitialize(mcStage)
   {
      trace("main onInitialize");
      super.onInitialize(mcStage, true);
      this._smcMyStage = mcStage;
      MovieClip.prototype.tabEnabled = false;
      Button.prototype.tabEnabled = false;
      mcStage._parent.loaded();
      mcStage._parent.ready();
      this.root = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT", ""));
      this.root.toolBar_mc._visible = false;
      this.initGame();
      this.initMusic();
   }
   function initMusic(Void)
   {
      var _loc2_ = this._smcMyStage.attachMovie("music_mc", "music_mc", 2364532);
      var _loc3_ = this.root.User._DataMng.getMusicData("ssl");
      _loc2_.init(_loc3_.url);
      _loc2_.startMusic();
      _loc2_.setVolume(this.root.User.getMusicVolume());
   }
   function initGame()
   {
      whackmouse.SoundController.getInstance().onInitialize(this._smcMyStage);
      whackmouse.DataManager.getInstance().onInitialize();
      this._smcMyStage._smcGUIManager.onInitialize();
   }
   function MainRESET()
   {
      trace("delete main");
      delete whackmouse.Main._cInstance;
   }
}
