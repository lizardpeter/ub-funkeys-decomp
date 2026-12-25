class controls.popup.ugg.CUggPlayGamePopUp extends controls.popup.CSmallYesNoPopUp
{
   var _MsgMng;
   var _mcPopup;
   var _mcRoot;
   var _mcScreenMng;
   var _mcSmartPopup;
   var _oParams;
   var closePopup;
   function CUggPlayGamePopUp()
   {
      super();
      this._mcPopup.type = "play_ug_game";
   }
   function init(Void)
   {
      super.init();
      var _loc3_ = this._mcSmartPopup.attachMovie("tn_mc","tn_mc",10,{_x:320,_y:170}).init(this._oParams.xml,this,"cf");
   }
   function clickOnYes(Void)
   {
      var _loc2_ = utils.xml.CXMLUtils.getAttributeAsString(this._oParams.xml,"id","0");
      this._mcRoot.Comm.commUgg_cls.getLevel(_loc2_,{owner:this,fun:this.onGetLevel,funE:this.onGetLevelError,arg:[_loc2_,null,this._oParams.args.gid]});
   }
   function onGetLevel(__id, __xml, __gid)
   {
      var _loc2_ = new XML("<level/>").firstChild;
      _loc2_.attributes.id = __id;
      _loc2_.attributes.n = utils.xml.CXMLUtils.getAttributeAsString(this._oParams.xml,"n","");
      _loc2_.attributes.un = utils.xml.CXMLUtils.getAttributeAsString(this._oParams.xml,"un","");
      _loc2_.appendChild(__xml.firstChild);
      CLogger.trace("__gid = " + __gid);
      CLogger.trace("node_xml = " + _loc2_.toString().substr(0,300));
      this._mcScreenMng.openNewScreen("game",{id:__gid,ugmode:"0",ugid:__id,data_xml:_loc2_});
      this.closePopup();
   }
   function onGetLevelError(__num)
   {
      this.closePopup();
   }
   function getMsgById(__id, __params)
   {
      return this._MsgMng.getMsgById(__id,__params);
   }
   function getTriadFormatter(__num)
   {
      return this._mcRoot.Format.triadFormatter(__num);
   }
}
