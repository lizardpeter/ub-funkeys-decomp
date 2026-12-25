class CPromotion
{
   var _aEvents;
   var _mcPromoSoundsHolder;
   var addCoin_sfx;
   var addItem_sfx;
   var owner;
   function CPromotion(__owner)
   {
      this.owner = __owner;
      this.init();
   }
   function init(Void)
   {
   }
   function showPromoCodePrize(__xmlProf)
   {
      var _loc10_ = new XML(String(utils.storages.CStaticStorage.getData("OPTIONS")));
      var _loc11_ = utils.xml.CXMLUtils.findChildByName(_loc10_,"options",true);
      var _loc6_ = this.getUsedCode(_loc11_);
      if(_loc6_.length < 1)
      {
         return undefined;
      }
      this._aEvents = new Array();
      var _loc9_ = _loc6_.length;
      var _loc3_ = 0;
      var _loc4_;
      var _loc5_;
      while(_loc3_ < _loc9_)
      {
         _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(_loc6_[_loc3_],"value","").toLowerCase();
         if(this.owner.User.getPromocode(_loc4_) == null)
         {
            _loc5_ = {id:_loc3_,xml:_loc6_[_loc3_]};
            this._aEvents.push(_loc5_);
         }
         _loc3_ = _loc3_ + 1;
      }
      if(this._aEvents.length > 0)
      {
         this._mcPromoSoundsHolder = this.owner.createEmptyMovieClip("mcPromoSoundsHolder",this.owner.getNextHighestDepth());
         this.addItem_sfx = this._mcPromoSoundsHolder.attachMovie("soundfx_mc","addItem_sfx",1);
         this.addItem_sfx.init("rec_item");
         this.addCoin_sfx = this._mcPromoSoundsHolder.attachMovie("soundfx_mc","addCoin_sfx",2);
         this.addCoin_sfx.init("coin_ding");
         _global.setTimeout(this,"showNextPrize",5000);
      }
   }
   function ultimatePromocode(__cnt, __coins)
   {
      this.owner.User.addAllItem(__cnt);
      this.owner.User.changeBalance(__coins,"coins");
      this.owner.popupMng_mc.openPopup("small",this.owner.MsgMng.getMsgById("mm_o_pc_ultimate"),0,this,"showNextPrize",null,"showNextPrize");
      this.owner.User.setPromocode(this._aEvents[0].xml);
      this._aEvents.splice(0,1);
   }
   function getUsedCode(__xml)
   {
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(__xml,"promocodes",true);
      if(_loc2_ == null)
      {
         _loc2_ = this.owner.User.addNewNode(__xml,"promocodes");
      }
      return utils.xml.CXMLUtils.findChildrenByName(_loc2_,"promocode",true);
   }
   function showNextPrize(Void)
   {
      if(this._aEvents[0] == null)
      {
         this._mcPromoSoundsHolder.removeMovieClip();
         this.owner.User.forceSaveProfile();
         return undefined;
      }
      var _loc10_ = utils.xml.CXMLUtils.findChildrenByName(this._aEvents[0].xml,"item",true);
      var _loc11_ = utils.xml.CXMLUtils.findChildrenByName(this._aEvents[0].xml,"coins",true);
      var _loc4_ = 0;
      var _loc8_ = _loc10_.length;
      var _loc5_ = "";
      _loc4_ = 0;
      var _loc2_;
      var _loc3_;
      var _loc9_;
      var _loc7_;
      var _loc6_;
      while(_loc4_ < _loc8_)
      {
         _loc2_ = utils.xml.CXMLUtils.getAttributeAsString(_loc10_[_loc4_],"value","");
         _loc3_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc10_[_loc4_],"cnt",1);
         if(_loc2_ == "*")
         {
            _loc9_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc11_[0],"value",0);
            this.ultimatePromocode(_loc3_,_loc9_);
            return undefined;
         }
         _loc7_ = this.owner.DataMng.getItemData(_loc2_);
         if(_loc7_ == null)
         {
            break;
         }
         _loc6_ = _loc7_.name;
         _loc5_ += " ";
         if(_loc3_ > 1)
         {
            _loc5_ += _loc3_.toString() + " " + _loc6_ + "\'s";
         }
         else
         {
            _loc5_ += _loc6_;
         }
         _loc5_ += _loc4_ != _loc8_ - 1 ? "," : "";
         this.owner.User.addItem(_loc2_,1);
         _loc4_ = _loc4_ + 1;
      }
      _loc4_ = 0;
      _loc8_ = _loc11_.length;
      var _loc12_ = 0;
      _loc4_ = 0;
      while(_loc4_ < _loc8_)
      {
         _loc12_ += utils.xml.CXMLUtils.getAttributeAsNumber(_loc11_[_loc4_],"value",0);
         _loc4_ = _loc4_ + 1;
      }
      if(_loc5_ != "")
      {
         this.addItem_sfx.playSound(1);
      }
      if(_loc12_ > 0)
      {
         this.owner.User.changeBalance(_loc12_,"coins");
         this.addCoin_sfx.playSound(1);
      }
      var _loc14_ = _loc10_.length <= 1 ? "" : ",";
      var _loc16_ = this.owner.Format.triadFormatter(_loc12_);
      var _loc13_ = "\n" + (_loc5_ != "" ? _loc5_ + (_loc12_ <= 0 ? "" : _loc14_ + "\n AND ") : "");
      _loc13_ += _loc12_ <= 0 ? "" : _loc16_ + " " + this.owner.MsgMng.getMsgById("coins");
      var _loc15_ = this.owner.MsgMng.getMsgById("mm_o_pc_view",[_loc13_]);
      this.owner.popupMng_mc.openPopup("small",_loc15_,0,this,"showNextPrize",null,"showNextPrize");
      this.owner.User.setPromocode(this._aEvents[0].xml);
      this._aEvents.splice(0,1);
   }
}
