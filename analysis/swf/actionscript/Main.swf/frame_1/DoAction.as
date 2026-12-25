function mainIsLoaded(Void)
{
   var _loc2_;
   if(this.isLoaded == false)
   {
      CLogger.trace("Main::mainIsLoaded: " + getTimer());
      _loc2_ = this.MsgMng.getMsgById("ch_1");
      this.gCheckingHardware(!(_loc2_ == null || _loc2_ == "") ? _loc2_ : "Please wait\nwhile I check your\nU.B. ...");
      this.Comm.sendLoaded();
      this.Comm.loadData("system","options");
      this.Comm.loadData("system","users");
      this.Comm.loadData("system","voc");
      this.Comm.loadData("system","guide");
      this.Comm.loadData("system","profile");
      this.Comm.loadData("system","crib");
      this.isLoaded = true;
   }
}
function openIntro(Void)
{
   this.attachMovie("intro_mc","intro_mc",969969);
   this.intro_mc.container_mc.loadMovie("misc/splash.swf");
}
function closeIntro(Void)
{
   this.intro_mc.removeMovieClip();
}
function openMainMenu(Void)
{
   this.screenMng_mc.closeAll();
   this.User.init();
   this.toolBar_mc._visible = false;
   this.screenMng_mc.openScreen("mainMenu_mc",utils.storages.CStaticStorage.getData("PATH_MISC") + "MainMenu.swf");
}
function checkNewBitty()
{
   var _loc2_ = utils.storages.CStaticStorage.getData("current_bitty");
   if(_loc2_ != null)
   {
      this.checkConnectHardware(_loc2_.mCode,_loc2_.bCode);
   }
}
function checkConnectHardware(__mCode, __bCode)
{
   if(__mCode == null || __bCode == null)
   {
      return undefined;
   }
   if(!utils.storages.CStaticStorage.getData("GAME_DATA").isComplited() || Boolean(utils.storages.CStaticStorage.getData("playing_game")) || this.gameUpdate)
   {
      return undefined;
   }
   CLogger.trace("OK");
   var _loc4_;
   if(__bCode == "00000000")
   {
      if(__mCode == "00000000")
      {
         _loc4_ = this.MsgMng.getMsgById("ch_2");
         this.gCheckingHardware(_loc4_ != "" ? _loc4_ : "Make sure that U.B. Funkey is connected");
      }
      else if(__mCode == "FFFFFFFF")
      {
         _loc4_ = this.MsgMng.getMsgById("ch_3");
         this.gCheckingHardware(_loc4_ != "" ? _loc4_ : "Somethings wrong with U.B. Funkey Can you check it for me?");
      }
      else
      {
         this.funkeyIsConnected(__mCode,"mega");
      }
   }
   else if(__bCode == "FFFFFFFF")
   {
      _loc4_ = this.MsgMng.getMsgById("ch_3");
      this.gCheckingHardware(_loc4_ != "" ? _loc4_ : "Somethings wrong with U.B. Funkey Can you check it for me?");
   }
   else
   {
      this.funkeyIsConnected(__bCode,"bitty");
   }
}
function gCheckingHardware(__msg)
{
   if(this.hardware_mc == undefined)
   {
      this.attachMovie("hardware_mc","hardware_mc",99999);
   }
   this.hardware_mc.msg_txt.htmlText = __msg;
}
function funkeyIsConnected(__code, __type)
{
   this.hardware_mc.removeMovieClip();
   if(this.User.setBittyByte(__code))
   {
      if(Boolean(utils.storages.CStaticStorage.getData("load_game")) && Number(utils.storages.CStaticStorage.getData("OPTIONS_CHECKUPDATE")) > 0)
      {
         this.startUpdate("cu_1",this.isUpdateType());
         utils.storages.CStaticStorage.setData("load_game",false);
      }
      utils.storages.CStaticStorage.setData("current_bitty",null);
      return undefined;
   }
   this.gameUpdate = true;
   this.startUpdate("","full");
   this.screenMng_mc.getTop().setActive(false);
}
function startUpdate(__mesId, __type)
{
   if(__type == null)
   {
      return undefined;
   }
   var _loc2_ = this.MsgMng.getMsgById(__mesId);
   this.gCheckingUpdate(_loc2_ != "" ? _loc2_ : "Let me check to see if there\'s anything new in Terrapinia...",__type);
}
function gCheckingUpdate(__mes, __type)
{
   if(this.update_mc == undefined)
   {
      this.attachMovie("update_mc","update_mc",99998);
      Comm.sendCheckUpdate(__type);
   }
   this.update_mc.msg_txt.htmlText = __mes;
   this.update_mc.msg_txt.htmlText = __mes;
}
function gCloseUpdate(__mes, __error)
{
   this.update_mc.removeMovieClip();
   if(this.gameUpdate && __error != null)
   {
      if(__error == "e")
      {
         this.popupMng_mc.openPopup("big","Please check your internet connection. Our Funkey technicians need to connect to the internet in order to bring a new portal on-line! Please call 1-800-803-9611 if you need further assistance.",0,this,"endGameUpdate",null,"endGameUpdate");
      }
      else if(__error == "s")
      {
         this.popupMng_mc.openPopup("big","An error has occurred while our Funkey technicians were bringing the new portal on-line! Please remove and re-attach the Funkey from the U.B. hub. If this does not work, Please call 1-800-803-9611 so that we can complete repairs on the portal",0,this,"endGameUpdate",null,"endGameUpdate");
      }
   }
}
function endGameUpdate(Void)
{
   this.gameUpdate = false;
   this.screenMng_mc.getTop().setActive(true);
   this.checkNewBitty();
}
function startGame(Void)
{
   this.screenMng_mc.openZone("city");
   this.screenMng_mc.closeScreen(this.screenMng_mc.mainMenu_mc);
}
function setInstId(__id)
{
   sInstId = __id != null ? __id : "";
   var _loc3_ = XMLNode(utils.storages.CStaticStorage.getData("OPTIONS"));
   var _loc2_ = utils.xml.CXMLUtils.findChildByName(_loc3_,"installationid",true);
   if(_loc2_ != null && _loc2_.attributes.value != sInstId)
   {
      _loc2_.attributes.value = sInstId;
      this.Comm.saveOptions(_loc3_);
   }
}
function isUpdateType(Void)
{
   var _loc4_ = XMLNode(utils.storages.CStaticStorage.getData("OPTIONS"));
   var _loc7_ = utils.xml.CXMLUtils.findChildByName(_loc4_,"full_date",true);
   var _loc5_ = utils.xml.CXMLUtils.findChildByName(_loc4_,"fast_date",true);
   var _loc6_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc7_,"value",0);
   var _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(_loc5_,"value","").split("/");
   var _loc1_ = new Date();
   var _loc2_ = new Array(_loc1_.getFullYear(),_loc1_.getMonth(),_loc1_.getDate());
   var _loc8_ = new Date(_loc1_.getFullYear(),_loc1_.getMonth(),_loc1_.getDate()).valueOf();
   if(_loc8_ - _loc6_ >= 604800000)
   {
      return "full";
   }
   if(_loc2_[0] != _loc3_[0] || _loc2_[1] != _loc3_[1] || _loc2_[2] != _loc3_[2])
   {
      return "fast";
   }
   return null;
}
function setUpdateDate(Void)
{
   var _loc7_ = String(utils.storages.CStaticStorage.getData("update_type"));
   if(_loc7_ == null)
   {
      return undefined;
   }
   var _loc3_ = XMLNode(utils.storages.CStaticStorage.getData("OPTIONS"));
   var _loc6_ = utils.xml.CXMLUtils.findChildByName(_loc3_,"full_date",true);
   var _loc5_ = utils.xml.CXMLUtils.findChildByName(_loc3_,"fast_date",true);
   var _loc2_ = new Date();
   var _loc4_ = new Array(_loc2_.getFullYear(),_loc2_.getMonth(),_loc2_.getDate());
   var _loc8_ = new Date(_loc2_.getFullYear(),_loc2_.getMonth(),_loc2_.getDate()).valueOf();
   if(_loc7_ == "full")
   {
      if(_loc6_ == null)
      {
         _loc6_ = this.User.addNewNode(_loc3_,"full_date");
      }
      _loc6_.attributes.value = _loc8_;
   }
   if(_loc5_ == null)
   {
      _loc5_ = this.User.addNewNode(_loc3_,"fast_date");
   }
   _loc5_.attributes.value = _loc4_[0] + "/" + _loc4_[1] + "/" + _loc4_[2];
   this.Comm.saveOptions(_loc3_);
}
function getInstId(Void)
{
   return sInstId;
}
function showPromoCodePrize(__xmlProf)
{
   var _loc7_ = XMLNode(utils.storages.CStaticStorage.getData("OPTIONS"));
   var _loc5_ = this.getUsedCode(_loc7_);
   if(_loc5_.length < 1)
   {
      return undefined;
   }
   this.objDataSet = utils.storages.CStaticStorage.getData("GAME_DATA");
   this.evetn_arr = new Array();
   var _loc6_ = _loc5_.length;
   var _loc3_ = 0;
   var _loc4_;
   while(_loc3_ < _loc6_)
   {
      _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(_loc5_[_loc3_],"value","").toLowerCase();
      if(this.User.getPromocode(_loc4_) == null)
      {
         this.evetn_arr.push(_loc5_[_loc3_]);
      }
      _loc3_ = _loc3_ + 1;
   }
   if(this.evetn_arr.length < 1)
   {
      return undefined;
   }
   this.attachMovie("soundfx_mc","addItem_sfx",this.getNextHighestDepth());
   this.attachMovie("soundfx_mc","addCoin_sfx",this.getNextHighestDepth());
   this.addItem_sfx.init("rec_item");
   this.addCoin_sfx.init("coin_ding");
   _global.setTimeout(this,"showNextPrize",7000);
}
function showNextPrize(Void)
{
   if(this.evetn_arr[0] == null)
   {
      this.User.forceSaveProfile();
      return undefined;
   }
   var _loc8_ = utils.xml.CXMLUtils.findChildrenByName(evetn_arr[0],"item",true);
   var _loc10_ = utils.xml.CXMLUtils.findChildrenByName(evetn_arr[0],"coins",true);
   var _loc2_ = 0;
   var _loc11_ = _loc8_.length;
   var _loc3_ = "";
   _loc2_ = 0;
   var _loc4_;
   var _loc6_;
   var _loc7_;
   var _loc5_;
   while(_loc2_ < _loc11_)
   {
      _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(_loc8_[_loc2_],"value","");
      _loc6_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc8_[_loc2_],"cnt",1);
      _loc7_ = this.objDataSet.getStaffDataByIndex(_loc4_);
      if(_loc7_ == null)
      {
         break;
      }
      _loc5_ = _loc7_.name;
      _loc3_ += " ";
      if(_loc6_ > 1)
      {
         _loc3_ += _loc6_.toString() + " " + _loc5_ + "\'s";
      }
      else
      {
         _loc3_ += _loc5_;
      }
      _loc3_ += _loc2_ != _loc11_ - 1 ? "," : "";
      this.User.addItem(_loc4_,1);
      _loc2_ = _loc2_ + 1;
   }
   _loc2_ = 0;
   _loc11_ = _loc10_.length;
   var _loc9_ = 0;
   _loc2_ = 0;
   while(_loc2_ < _loc11_)
   {
      _loc9_ += utils.xml.CXMLUtils.getAttributeAsNumber(_loc10_[_loc2_],"value",0);
      _loc2_ = _loc2_ + 1;
   }
   if(_loc3_ != "")
   {
      this.addItem_sfx.playSound(1);
   }
   if(_loc9_ > 0)
   {
      this.User.changeBalance(_loc9_);
      this.addCoin_sfx.playSound(1);
   }
   var _loc14_ = Format.triadFormatter(_loc9_);
   var _loc12_ = _loc3_ != "" ? _loc3_ + (_loc9_ <= 0 ? "" : ",\n and ") : "";
   _loc12_ += _loc9_ <= 0 ? "" : _loc14_ + " coins";
   var _loc13_ = this.MsgMng.getMsgById("mm_o_pc_view",[_loc12_]);
   popupMng_mc.openPopup("small",_loc13_,0,this,"showNextPrize",null,"showNextPrize");
   this.User.setPromocode(this.evetn_arr[0]);
   this.evetn_arr.splice(0,1);
}
function getUsedCode(__xml)
{
   var _loc2_ = utils.xml.CXMLUtils.findChildByName(__xml,"promocodes",true);
   if(_loc2_ == null)
   {
      _loc2_ = this.User.addNewNode(__xml,"promocodes");
   }
   return utils.xml.CXMLUtils.findChildrenByName(_loc2_,"promocode",true);
}
function cteateTempFocus()
{
   var _loc2_ = this.createTextField("temp_txt",this.root.getNextHighestDepth(),-10,-10,5,5);
   Selection.setFocus(_loc2_);
   this.temp_txt.removeTextField();
}
function showLog(obj)
{
   CLogger.trace(obj);
}
function onQuitGameClick()
{
   CLogger.trace("Main::onQuitGameClick");
   this.User.saveProfile();
   _global.setTimeout(this.Comm,"sendRadicaClose",500);
}
stop();
_focusrect = false;
XML.prototype.ignoreWhite = true;
var isLoaded = false;
var nStartLoading = getTimer();
this.openIntro();
var Comm = new CCommunicator(this);
var Parser = new CParser(this);
var Format = new controls.formators.CFormat(this);
var MsgMng = new CMessageMng(this);
var messages_array = new Array();
var msg = "";
this.watch("msg",Comm.onMsgReceive,Comm);
utils.storages.CStaticStorage.setData("APP_ROOT",this);
utils.storages.CStaticStorage.setData("PATH_CRIB","misc/");
utils.storages.CStaticStorage.setData("PATH_ITEMS","items/");
utils.storages.CStaticStorage.setData("PATH_MISC","misc/");
utils.storages.CStaticStorage.setData("PATH_MILESTONE","misc/");
utils.storages.CStaticStorage.setData("PATH_ITEMS_PAINT_CAN","paint_can.swf");
utils.storages.CStaticStorage.setData("PATH_STATION","misc/");
utils.storages.CStaticStorage.setData("PATH_BITTY","funkeys/");
utils.storages.CStaticStorage.setData("PATH_ZONE","zones/");
utils.storages.CStaticStorage.setData("PATH_GAME","games/");
utils.storages.CStaticStorage.setData("PATH_STORE","stores/");
utils.storages.CStaticStorage.setData("PATH_MUSIC","music/");
utils.storages.CStaticStorage.setData("PATH_SOUND","soundfx/");
utils.storages.CStaticStorage.setData("PATH_VOICE","voice/");
utils.storages.CStaticStorage.setData("defaultEncoding","<?xml version=\"1.0\" encoding=\"UTF-8\"?>");
utils.storages.CStaticStorage.setData("mcAlert",mcAlert);
utils.storages.CStaticStorage.setData("load_game",true);
utils.storages.CStaticStorage.setData("playing_game",false);
_global.style.setStyle("color",26265);
_global.style.setStyle("themeColor","haloGreen");
_global.style.setStyle("fontSize",14);
_global.style.setStyle("fontFamily","Kid Kosmic");
_global.style.setStyle("fontWeight","bold");
_global.style.setStyle("embedFonts",true);
if(_global.styles.ComboBox == undefined)
{
   _global.styles.ComboBox = new mx.styles.CSSStyleDeclaration();
}
_global.styles.ComboBox.setStyle("backgroundColor",16777215);
_global.styles.ComboBox.setStyle("selectionColor",13158);
_global.styles.ComboBox.setStyle("rollOverColor",4810366);
_global.styles.ComboBox.setStyle("borderStyle","solid");
_global.styles.ComboBox.setStyle("borderColor",2704996);
if(_global.styles.Label == undefined)
{
   _global.styles.Label = new mx.styles.CSSStyleDeclaration();
}
_global.styles.Label = new mx.styles.CSSStyleDeclaration();
_global.styles.Label.setStyle("disabledColor",6710886);
if(_global.styles.List == undefined)
{
   _global.styles.List = new mx.styles.CSSStyleDeclaration();
}
_global.styles.List.setStyle("selectionColor",5050130);
_global.styles.List.setStyle("selectionDisabledColor",false);
_global.styles.List.setStyle("borderStyle","solid");
_global.styles.List.setStyle("borderColor",16777215);
if(_global.styles.TextArea == undefined)
{
   _global.styles.TextArea = new mx.styles.CSSStyleDeclaration();
}
var users_array = new Array();
var User = new CUser(this);
var sInstId = "";
CHintHud.init();
cursor_mc.init(this,this.getNextHighestDepth());
cursor_mc.setCursor("passive");
cursor_mc.setActive(true);
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() == this.getBytesTotal())
   {
      this.mainIsLoaded();
      if(this.intro_mc.container_mc._currentframe >= 90)
      {
         this.closeIntro();
         this.onEnterFrame = null;
      }
   }
};
