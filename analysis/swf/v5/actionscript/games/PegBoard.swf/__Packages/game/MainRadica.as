class game.MainRadica extends arkadium.MainRadica
{
   var _cAppConfigFile;
   var _cAppGameDataFile;
   var _cEncryptionManager;
   var _cEventManager;
   var _cGUIManager;
   var _cSharedObjectManager;
   var _cSoundManager;
   var _sFrameworkSetting;
   var _smcMyStage;
   static var _cInstance = null;
   function MainRadica()
   {
      super();
   }
   static function getInstance()
   {
      if(!_cInstance)
      {
         _cInstance = new game.MainRadica();
         initXml();
      }
      return _cInstance;
   }
   static function initXml()
   {
   }
   function onInitialize(mcStage)
   {
      this._smcMyStage = mcStage;
      super.onInitialize(this._smcMyStage,true);
      this._cEventManager = new arkadium.EventManager();
      this._cSharedObjectManager = new arkadium.SharedObjectManager();
      this._cSharedObjectManager.onInitialize("pegBoard_ShObject");
      this._cSoundManager = new arkadium.SoundManager();
      this._cSoundManager.onInitialize(this._smcMyStage,this._cEventManager,this._cSharedObjectManager);
      this._cGUIManager = this._smcMyStage._smcGUIManager;
      this.initSounds();
      this._cEncryptionManager = new arkadium.EncryptionManager();
      this._cEncryptionManager.onInitialize(["TEA","MD5"],"TEA");
      this._cAppGameDataFile = new arkadium.AppConfigFiles(this);
      this._cAppGameDataFile.loadConfigFile(this,this.gameDataFileLoaded," settings.xml");
      this._cAppConfigFile = new arkadium.AppConfigFiles(this);
      game.StatusMessagePanel.getInstance().showLoadingMessage("Loading Config File");
      Trace.info("StatusMessagePanel " + game.StatusMessagePanel.getInstance());
      this._cAppConfigFile.loadConfigFile(this,this.configFileLoaded,"config_unencrypted.txt");
   }
   function initSounds()
   {
      this._cSoundManager.attachSoundInLibrary("_sndBuggleMusic1",true,100);
      this._cSoundManager.attachSoundInLibrary("_sndBuggleMusic2",true,100);
      this._cSoundManager.attachSoundInLibrary("_sndBallInSock",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndBallMosquito",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndBeeBuzz",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndBeeHit",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndBonus01",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndBonus02",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndBonus03",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndCanonFire02",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndRollyHit",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndGauge2X",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndGauge4X",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndGauge7X",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndGaugeCrazy",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndGaugeCrying",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndGaugeElectricity",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndLevelComplete",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndMainButtonPress",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndMainButtonRoll",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndMosquitoBuzz",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndOptionButtonPress",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndOptionButtonRoll",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndPegExplode00",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndPegHit",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndPegHitSpecial",false,100);
      this._cSoundManager.attachSoundInLibrary("_sndPegExplodeSpecial",false,100);
   }
   function gameDataFileLoaded(bSuccess)
   {
      Trace.info("gameDataFileLoaded " + bSuccess);
      this._cAppGameDataFile.testAndHandleDecryption();
   }
   function configFileLoaded(bSuccess)
   {
      this._cAppConfigFile.testAndHandleDecryption();
      game.StatusMessagePanel.getInstance().hideMessage();
      this._sFrameworkSetting = "config";
      this._cGUIManager.onInitialize();
   }
   function pauseGame(_flag)
   {
      Trace.info("PEGBOARD :: PAUSE " + _flag);
      if(_flag)
      {
         this._cEventManager.broadcastMessage("PAUSE_GAME");
      }
      else
      {
         this._cEventManager.broadcastMessage("UNPAUSE_GAME");
      }
   }
}
