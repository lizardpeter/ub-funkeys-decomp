class mummy_3d_match.game.Main extends mummy_3d_match.common.Main
{
   var _cAppConfigFile;
   var _cDataManager;
   var _cEncryptionManager;
   var _cEventManager;
   var _cFlashVars;
   var _cGUIManager;
   var _cSharedObjectManager;
   var _cSoundManager;
   var _sFrameworkSetting;
   var _smcMyStage;
   var _xXMLFile;
   static var _cInstance = null;
   function Main()
   {
      super();
      this._cDataManager = mummy_3d_match.game.DataManager.getInstance();
   }
   static function getInstance()
   {
      if(!_cInstance)
      {
         _cInstance = new mummy_3d_match.game.Main();
      }
      return _cInstance;
   }
   function onInitialize(mcStage)
   {
      this._smcMyStage = mcStage;
      super.onInitialize(this._smcMyStage,true);
      _parent._smcMyStage.gameStart();
      this._cEventManager = new mummy_3d_match.common.EventManager();
      this._cSharedObjectManager = new mummy_3d_match.common.SharedObjectManager();
      this._cSharedObjectManager.onInitialize("template_sharedobject");
      this._cSoundManager = new mummy_3d_match.common.SoundManager();
      this._cSoundManager.onInitialize(this._smcMyStage,this._cEventManager,this._cSharedObjectManager);
      this._cGUIManager = this._smcMyStage._smcGUIManager;
      this._cEncryptionManager = new mummy_3d_match.common.EncryptionManager();
      this._cEncryptionManager.onInitialize(["TEA","MD5"],"TEA");
      this._cFlashVars = new mummy_3d_match.common.FlashVars(this);
      this.initFlashVars();
      if(this._cAppConfigFile == undefined)
      {
         this._cGUIManager.onInitialize();
         this.loadXmlPuzzleFile();
      }
      this.initSounds();
   }
   function initFlashVars()
   {
      this._cFlashVars.overWriteUndefinedVar("ExternalSoundsURL",this._cFlashVars.getData("baseURL") + "External_Sounds/");
   }
   function initSounds()
   {
      this._cSoundManager.attachSoundInLibrary("clickSound",false,100);
      this._cSoundManager.attachSoundInLibrary("rolloverSound",false,100);
      this._cSoundManager.attachSoundInLibrary("chooseStone",false,100);
      this._cSoundManager.attachSoundInLibrary("levelComplete",false,100);
      this._cSoundManager.attachSoundInLibrary("correctChoice",false,100);
      this._cSoundManager.attachSoundInLibrary("incorrectChoice",false,100);
      this._cSoundManager.attachSoundInLibrary("findEye",false,100);
      this._cSoundManager.attachSoundInLibrary("timeOut",false,100);
      this._cSoundManager.attachSoundInLibrary("rolloverSound",false,100);
      this._cSoundManager.attachSoundInLibrary("timeWarningSound",false,100);
   }
   function configFileLoaded(bSuccess)
   {
      if(bSuccess)
      {
         this._cAppConfigFile.testAndHandleDecryption();
         mummy_3d_match.game.StatusMessagePanel.getInstance().hideMessage();
         this._sFrameworkSetting = "config";
         this._cGUIManager.onInitialize();
      }
      else
      {
         mummy_3d_match.game.StatusMessagePanel.getInstance().showSuccessMessage("Fail!");
         this._sFrameworkSetting = "stolen";
      }
      this._cGUIManager.hidePanel("STATUS_MESSAGE_PANEL");
      this.loadXmlPuzzleFile();
   }
   function tellParentGameOver(nScore)
   {
      this._smcMyStage._parent.gameOver(nScore);
   }
   function loadXmlPuzzleFile()
   {
      this._xXMLFile = new mummy_3d_match.common.XMLFile("<ignoreMeContainer><_bLockMouseOnAnimate type=\'Boolean\'>1</_bLockMouseOnAnimate ><LevelContainer><_nTime type=\'Number\'>100</_nTime><_nPointVal type=\'Number\'>10</_nPointVal><_nXOffset type=\'Number\'>300</_nXOffset><_nYOffset type=\'Number\'>200</_nYOffset><_sLayout>AABBABCABDABDBBDCBDDBCDBBDBADBACBABBBBBCBBCCBBCBBBCCBCDBCDCCCCCBCCBDCCDCDDCCCDCBDBBDBCD</_sLayout></LevelContainer><LevelContainer><_nTime type=\'Number\'>160</_nTime><_nPointVal type=\'Number\'>10</_nPointVal><_nXOffset type=\'Number\'>300</_nXOffset><_nYOffset type=\'Number\'>200</_nYOffset><_sLayout>AABBABCABDABDBBDCBDDBCDBBDBADBACBABBBBBCBBCCBBCBBBCCBCDBCDCCCCCBCCBDCCDCDDCCCDCBDBBDBCDEABEBBECBEDBEEBDEBCEBBEBAEBBECCECDECEECEDCECCEBCDBDDCDDDDCDDBDDCCEDCEDDECDE</_sLayout></LevelContainer><LevelContainer><_nTime type=\'Number\'>280</_nTime><_nPointVal type=\'Number\'>10</_nPointVal><_nXOffset type=\'Number\'>300</_nXOffset><_nYOffset type=\'Number\'>200</_nYOffset><_sLayout>AABBABCABDABDBBDCBDDBCDBBDBADBACBABBBBBCBBCCBBCBBBCCBCDBCDCCCCCBCCBDCCDCDDCCCDCBDBBDBCDEABEBBECBEDBEEBDEBCEBBEBAEBBECCECDECEECEDCECCEBCDBDDCDDDDCDDBDDCCEDCEDDECDEFABFBBFCBFDBFEBFFBEFBDFBCFBBFBAFBBFCCFCDFCEFCFFCFECFDCFCCFBCEBDECDEDDEEDDEDCEDBEDECEEDEEEEDEECEECCFDCFDDFCDF</_sLayout></LevelContainer><LevelContainer><_nTime type=\'Number\'>220</_nTime><_nPointVal type=\'Number\'>10</_nPointVal><_nXOffset type=\'Number\'>300</_nXOffset><_nYOffset type=\'Number\'>200</_nYOffset><_sLayout>AABBABCABDABDBBDCBDDBCDBBDBADBACBABBBBBCBBCCBBCBBBCCBCDBCDCCCCCBCCBDCCDCDDCCCDCBDBBDBCDEABEBBECBEDBEEBDEBCEBBEBAEBBECCECDECEECEDCECCEBCDBDDCDDDDCDDBDDCCEDCEDDECDEFABFBBFCBFDBFEBFFBEFBDFBCFBBFBAFBBFCCFCDFCEFCFFCFECFDCFCCFBCEBDECDEDDEEDDEDCEDBEDECEEDEEEEDEECEECCFDCFDDFCDF</_sLayout></LevelContainer><LevelContainer><_nTime type=\'Number\'>190</_nTime><_nPointVal type=\'Number\'>10</_nPointVal><_nXOffset type=\'Number\'>300</_nXOffset><_nYOffset type=\'Number\'>200</_nYOffset><_sLayout>AABBABCABDABDBBDCBDDBCDBBDBADBACBABBBBBCBBCCBBCBBBCCBCDBCDCCCCCBCCBDCCDCDDCCCDCBDBBDBCDEABEBBECBEDBEEBDEBCEBBEBAEBBECCECDECEECEDCECCEBCDBDDCDDDDCDDBDDCCEDCEDDECDEFABFBBFCBFDBFEBFFBEFBDFBCFBBFBAFBBFCCFCDFCEFCFFCFECFDCFCCFBCEBDECDEDDEEDDEDCEDBEDECEEDEEEEDEECEECCFDCFDDFCDF</_sLayout></LevelContainer></ignoreMeContainer>");
      this._xXMLFile.ignoreWhite = true;
      this.XMLFileLoaded(new XML(),true);
   }
   function XMLFileLoaded(xXML, bSuccess)
   {
      if(bSuccess)
      {
         this._cDataManager = mummy_3d_match.game.DataManager.getInstance();
         this._xXMLFile.parseVarsToNewObjects(this._cDataManager);
         this._cDataManager.xmlLoaded();
      }
   }
}
