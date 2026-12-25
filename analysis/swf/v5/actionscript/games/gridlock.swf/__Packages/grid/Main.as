class grid.Main extends arkadium.Main
{
   var _cAppConfigFile;
   var _cEncryptionManager;
   var _cEventManager;
   var _cFlashVars;
   var _cGUIManager;
   var _cSharedObjectManager;
   var _cSoundManager;
   var _sFrameworkSetting;
   var _smcMyStage;
   var bonus;
   var score;
   var timeBeg;
   var timerTime;
   var toD;
   static var _cInstance = null;
   function Main()
   {
      super();
      trace("MMMMMMMMMMMMMMMMMMMMMMMMMM");
      this.bonus = 0;
      this.score = 0;
      this.timerTime = 0;
      this.timeBeg = 0;
      this.toD = true;
   }
   static function getInstance()
   {
      if(!_cInstance)
      {
         _cInstance = new grid.Main();
      }
      return _cInstance;
   }
   static function removeInstance()
   {
      _cInstance = null;
   }
   function onInitialize(mcStage)
   {
      this._smcMyStage = mcStage;
      super.onInitialize(this._smcMyStage,true);
      this._cEventManager = new arkadium.EventManager();
      this._cSharedObjectManager = new arkadium.SharedObjectManager();
      this._cSharedObjectManager.onInitialize("Gridlock");
      this._cSoundManager = new arkadium.SoundManager();
      this._cSoundManager.onInitialize(this._smcMyStage,this._cEventManager,this._cSharedObjectManager);
      this._cGUIManager = this._smcMyStage._smcGUIManager;
      this._cEncryptionManager = new arkadium.EncryptionManager();
      this._cEncryptionManager.onInitialize(["TEA","MD5"],"TEA");
      this._cFlashVars = new arkadium.FlashVars(this);
      this.initFlashVars();
      if(this._cAppConfigFile == undefined)
      {
         this.startGame();
      }
      this.initSounds();
   }
   function initFlashVars()
   {
      this._cFlashVars.overWriteUndefinedVar("ExternalSoundsURL",this._cFlashVars.getData("baseURL") + "External_Sounds/");
   }
   function initSounds()
   {
      this._cSoundManager.attachSoundInLibrary("Click_Stone",false,30);
      this._cSoundManager.attachSoundInLibrary("Move_Stone_LOOP",false,100);
      this._cSoundManager.attachSoundInLibrary("Stone_Cannot_Move",false,30);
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
      this.score = 0;
      this._cGUIManager.onInitialize();
   }
   function help()
   {
      trace("<<<<<<<<HELP>>>>>>>>>>>");
   }
}
