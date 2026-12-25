class ChineseCheckers.Main extends arkadium.Main
{
   var _cAppConfigFile;
   var _cEncryptionManager;
   var _cEventManager;
   var _cFlashVars;
   var _cGUIManager;
   var _cGamePlugin;
   var _cSharedObjectManager;
   var _cSoundManager;
   var _nGameMode;
   var _sFrameworkSetting;
   var _sOpName;
   var _sUserName;
   var _smcMyStage;
   static var _cInstance = null;
   function Main()
   {
      super();
   }
   static function getInstance()
   {
      if(!_cInstance)
      {
         _cInstance = new ChineseCheckers.Main();
      }
      return _cInstance;
   }
   function onInitialize(mcStage)
   {
      this._smcMyStage = mcStage;
      super.onInitialize(this._smcMyStage,true);
      this._cEventManager = new arkadium.EventManager();
      this._cSharedObjectManager = new arkadium.SharedObjectManager();
      this._cSharedObjectManager.onInitialize("chinesecheckers_sharedobject");
      this._cSoundManager = new arkadium.SoundManager();
      this._cSoundManager.onInitialize(this._smcMyStage,this._cEventManager,this._cSharedObjectManager);
      this._cGUIManager = this._smcMyStage._smcGUIManager;
      this._cEncryptionManager = new arkadium.EncryptionManager();
      this._cEncryptionManager.onInitialize(["TEA","MD5"],"TEA");
      this._cFlashVars = new arkadium.FlashVars(this);
      this.initFlashVars();
      this.initSounds();
      this.initArkone();
      if(this._cAppConfigFile == undefined)
      {
         this.startGame();
      }
      if(this._nGameMode == 0)
      {
         this._cEventManager.broadcastMessage("START_GAME");
      }
      else if(this._nGameMode == 1)
      {
         this._cGamePlugin.sendReadyToGame();
      }
   }
   function initArkone()
   {
      this._nGameMode = Number(this._smcMyStage._parent.getGameMode());
      this._cGamePlugin = this._smcMyStage._parent.getGamePlugin();
      this._sUserName = this._smcMyStage._parent.getUserName();
      this._sOpName = this._smcMyStage._parent.getOpponentName();
      if(this._sOpName == "" || this._sOpName == undefined)
      {
         this._sOpName = "UB";
      }
   }
   function initFlashVars()
   {
      this._cFlashVars.overWriteUndefinedVar("ExternalSoundsURL",this._cFlashVars.getData("baseURL") + "External_Sounds/");
   }
   function initSounds()
   {
      this._cSoundManager.attachSoundInLibrary("clickSushi",false,100);
      this._cSoundManager.attachSoundInLibrary("sushiJump",false,100);
      this._cSoundManager.attachSoundInLibrary("sushiSlide",false,100);
      this._cSoundManager.attachSoundInLibrary("timeUp",false,100);
      this._cSoundManager.attachSoundInLibrary("yourTurn",false,100);
   }
   function configFileLoaded(bSuccess)
   {
      if(bSuccess)
      {
         this._cAppConfigFile.testAndHandleDecryption();
         this._smcMyStage._smcGUIManager._smcStatusMessagePanel.hideMessage();
         this._sFrameworkSetting = "config";
         this.startGame();
      }
      else
      {
         this._smcMyStage._smcGUIManager._smcStatusMessagePanel.showSuccessMessage("Fail!");
         this._sFrameworkSetting = "stolen";
      }
   }
   function startGame()
   {
      this._cGUIManager.onInitialize();
   }
}
