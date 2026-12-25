class airhockey.Main extends arkadium.Main
{
   var _cAppConfigFile;
   var _cEncryptionManager;
   var _cFlashVars;
   var _sFrameworkSetting;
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
         _cInstance = new airhockey.Main();
      }
      return _cInstance;
   }
   function onInitialize(mcStage)
   {
      super.onInitialize(mcStage,true);
      this._smcMyStage = mcStage;
      this._smcMyStage._lockroot = true;
      CLogger.trace("Main called.");
      airhockey.GlobalDataManager.deleteInstance();
      airhockey.SoundController.deleteInstance();
      airhockey.SoundController.getInstance().onInitialize(mcStage);
      mcStage._smcGUIManager.onInitialize();
   }
   function initGDG()
   {
      this._cEncryptionManager = new arkadium.EncryptionManager();
      this._cEncryptionManager.onInitialize(["TEA","MD5"],"TEA");
      this._cFlashVars = new arkadium.FlashVars(this);
      this.initFlashVars();
      this._cAppConfigFile = new arkadium.AppConfigFile(this);
      if(_level0.params != undefined)
      {
         this._cAppConfigFile.setConfigDataFlv(this._cFlashVars);
         this._sFrameworkSetting = "gamecenter";
         this._smcMyStage._smcGUIManager.onInitialize();
      }
      else if(_level0.endURL != undefined)
      {
         this._cAppConfigFile.setConfigDataFlv(this._cFlashVars);
         this._sFrameworkSetting = "gamecenter";
         this._smcMyStage._smcGUIManager.onInitialize();
      }
      else
      {
         this._cAppConfigFile.loadConfigFile(this,this.configFileLoaded,this._cFlashVars.getData("baseURL") + "config_unencrypted.txt");
      }
      trace("blabla" + this._sFrameworkSetting);
      if(this._cAppConfigFile == undefined)
      {
         this._smcMyStage._smcGUIManager.onInitialize();
      }
   }
   function initFlashVars()
   {
      this._cFlashVars.overWriteUndefinedVar("ExternalSoundsURL",this._cFlashVars.getData("baseURL") + "External_Sounds/");
   }
   function configFileLoaded(bSuccess)
   {
      if(bSuccess)
      {
         this._cAppConfigFile.testAndHandleDecryption();
         this._sFrameworkSetting = "config";
         this._smcMyStage._smcGUIManager.onInitialize();
      }
      else
      {
         this._sFrameworkSetting = "stolen";
      }
      trace(this._sFrameworkSetting);
   }
}
