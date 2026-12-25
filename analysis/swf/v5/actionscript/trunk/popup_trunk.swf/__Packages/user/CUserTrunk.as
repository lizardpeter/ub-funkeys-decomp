class user.CUserTrunk
{
   var _ArkOne;
   var _TrunkPlugin;
   var _bLabSplash;
   var _bTrunkSplash;
   var _oFamiliar;
   var _oMood;
   var dpFamiliars;
   var dpItems;
   var dpJammers;
   var dpMoods;
   var dpRooms;
   var root;
   var user_cls;
   var xTrunk;
   function CUserTrunk(__xml, __owner)
   {
      this.root = MovieClip;
      utils.storages.CStaticStorage.getData("APP_ROOT");
      this.user_cls = __owner;
      this.dpRooms = new Array();
      this.dpFamiliars = new Array();
      this.dpMoods = new Array();
      this.dpJammers = new Array();
      this._bLabSplash = false;
      this._bTrunkSplash = false;
      this.xTrunk = utils.xml.CXMLUtils.findChildByName(__xml,"trunk",true);
      if(this.xTrunk == null)
      {
         this.xTrunk = this.addNewNode(__xml,"trunk");
         this.addNewNode(this.xTrunk,"items");
         this.addNewNode(this.xTrunk,"familiars");
         this.addNewNode(this.xTrunk,"moods");
         this.addNewNode(this.xTrunk,"jammers");
      }
      this.init();
   }
   function init(Void)
   {
      this.dpRooms.removeAll();
      this.dpFamiliars.removeAll();
      this.dpMoods.removeAll();
      this.dpJammers.removeAll();
      this.dpItems = this.user_cls.itemsDP_cls.getItemDPByCategory("26");
      if(this.xTrunk == null)
      {
         return undefined;
      }
      var _loc3_ = this.xTrunk.childNodes.length;
      var _loc4_ = 0;
      var _loc5_;
      var _loc6_;
      while(_loc4_ < _loc3_)
      {
         _loc5_ = this.xTrunk.childNodes[_loc4_];
         _loc6_ = _loc5_.nodeName.toLowerCase();
         switch(_loc6_)
         {
            case "items":
               this.parseItems(_loc5_);
               break;
            case "familiars":
               this.parseFamiliars(_loc5_);
               break;
            case "jammers":
               this.parseJammers(_loc5_);
               break;
            case "moods":
               this.parseMoods(_loc5_);
         }
         _loc4_ += 1;
      }
   }
   function createTrunkPlugin(Void)
   {
      this._ArkOne = this.root.ArkOne;
      if(this._TrunkPlugin == null)
      {
         this._TrunkPlugin = new Arkone.Plugins.CTrunkPlugin(this._ArkOne,"h",String(utils.storages.CStaticStorage.getData("ARKONE_TRUNKPLUGINID")),"0",true);
         this._ArkOne.addPlugin(this._TrunkPlugin);
         this._TrunkPlugin.setPingTimeout(0);
         this._TrunkPlugin.onReceiveTransactionError = utils.delegate.DelegateX.create(this,this.onReceiveTransactionError);
         this._TrunkPlugin.onReceiveUserAsset = utils.delegate.DelegateX.create(this,this.onReceiveUserAsset);
      }
   }
   function destroyTrunkPlugin(Void)
   {
      if(this._TrunkPlugin != null)
      {
         this._ArkOne.removePlugin(this._TrunkPlugin);
         delete this._TrunkPlugin;
         this._TrunkPlugin = null;
      }
   }
   function onReceiveTransactionError(xData)
   {
      CLogger.trace("CUserTrunk::onReceiveTransactionError: " + xData);
      if(xData.attributes.r != null && xData.attributes.r != "0")
      {
         this.root.popupMng_mc.openPopup("small",this.root.MsgMng.getMsgById("trunk_error_" + xData.attributes.r),0);
      }
   }
   function onReceiveUserAsset(xData)
   {
      var _loc3_ = new Array();
      _loc3_.i = new Array();
      _loc3_.r = new Array();
      _loc3_.m = new Array();
      _loc3_.f = new Array();
      _loc3_.j = new Array();
      var _loc4_ = xData.childNodes.length;
      var _loc5_ = 0;
      var _loc6_;
      var _loc7_;
      var _loc8_;
      var _loc9_;
      var _loc10_;
      while(_loc5_ < _loc4_)
      {
         _loc6_ = xData.childNodes[_loc5_];
         _loc7_ = _loc6_.nodeName;
         _loc8_ = _loc6_.attributes.id;
         _loc9_ = parseInt(_loc6_.attributes.c);
         _loc10_ = parseInt(_loc6_.attributes.p);
         switch(_loc7_)
         {
            case "i":
               _loc3_.i[_loc8_] = {id:_loc8_,cnt:_loc9_};
               break;
            case "c":
               _loc3_.i[_loc8_] = {id:_loc8_,cnt:_loc9_};
               break;
            case "r":
               _loc3_.r[_loc8_] = {id:_loc8_,cnt:_loc9_};
               break;
            case "m":
               _loc3_.m[_loc8_] = {id:_loc8_,cnt:_loc9_};
               break;
            case "f":
               _loc3_.f[_loc8_] = {id:_loc8_,cnt:_loc9_ * 60,p:_loc10_};
               break;
            case "j":
               _loc3_.j[_loc8_] = {id:_loc8_,cnt:_loc9_,p:_loc10_};
         }
         _loc5_ += 1;
      }
      _loc5_ = 0;
      while(_loc5_ < this.dpItems.length)
      {
         if(_loc3_.i[this.dpItems[_loc5_].id] == null)
         {
            CLogger.trace("CUserTrunk:: trunk asset >>  extra item is found " + this.dpItems[_loc5_].id);
            this.user_cls.itemsDP_cls.removeItem(this.dpItems[_loc5_].id,1000);
            _loc5_ -= 1;
         }
         _loc5_ += 1;
      }
      var _loc11_;
      var _loc12_;
      var _loc13_;
      var _loc14_;
      var _loc15_;
      var _loc16_;
      for(_loc5_ in _loc3_.i)
      {
         _loc8_ = _loc3_.i[_loc5_].id;
         _loc11_ = this.user_cls._DataMng.getItemData(_loc8_);
         if(_loc11_ != null)
         {
            if(_loc11_.currency != "")
            {
               _loc12_ = utils.xml.CXMLUtils.findChildByName(this.xTrunk,"items",true);
               _loc13_ = utils.xml.CXMLUtils.findChildrenByName(_loc12_,"item",true);
               _loc14_ = _loc3_.i[_loc5_].cnt;
               _loc15_ = 0;
               while(_loc15_ < _loc13_.length)
               {
                  if(_loc13_[_loc15_].attributes.id == _loc8_)
                  {
                     _loc14_ = _loc3_.i[_loc5_].cnt - parseInt(_loc13_[_loc15_].attributes.total);
                     break;
                  }
                  _loc15_ += 1;
               }
               if(_loc14_ > 0)
               {
                  CLogger.trace("CUserTrunk:: trunk asset >>  add coins " + _loc8_ + "  >> " + _loc14_);
                  this.addItem({id:_loc8_,cnt:_loc14_});
               }
            }
            else
            {
               _loc16_ = this.findItem(_loc8_);
               if(_loc16_ == null)
               {
                  CLogger.trace("CUserTrunk:: trunk asset >>  add item " + _loc8_);
                  this.addItem({id:_loc8_,cnt:_loc3_.i[_loc5_].cnt});
               }
               else if(parseInt(_loc16_.attributes.total) != _loc3_.i[_loc5_].cnt)
               {
                  CLogger.trace("CUserTrunk:: trunk asset >>  fix qnt " + _loc16_.attributes.total + " != " + _loc3_.i[_loc5_].cnt + " for " + _loc8_);
                  _loc16_.attributes.total = _loc3_.i[_loc5_].cnt;
                  if(parseInt(_loc16_.attributes.used) > _loc3_.i[_loc5_].cnt)
                  {
                     _loc16_.attributes.used = _loc3_.i[_loc5_].cnt;
                  }
               }
            }
         }
      }
      _loc5_ = 0;
      while(_loc5_ < this.dpMoods.length)
      {
         if(_loc3_.m[this.dpMoods[_loc5_].id] == null)
         {
            CLogger.trace("CUserTrunk:: trunk asset >>  extra mood is found " + this.dpMoods[_loc5_].id);
            this.dpMoods[_loc5_].xml.removeNode();
            this.dpMoods.removeItemAt(_loc5_);
            _loc5_ -= 1;
         }
         _loc5_ += 1;
      }
      var _loc17_;
      for(_loc5_ in _loc3_.m)
      {
         _loc8_ = _loc3_.m[_loc5_].id;
         _loc17_ = this.findMood(_loc8_);
         if(_loc17_ == null)
         {
            CLogger.trace("CUserTrunk:: trunk asset >>  add mood " + _loc8_);
            this.addMood({id:_loc8_,data:this.user_cls._DataMng.getMoodData(_loc8_)});
         }
      }
      var _loc18_ = this.user_cls.getTimeAsMinutes(new Date());
      _loc5_ = 0;
      while(_loc5_ < this.dpFamiliars.length)
      {
         if(_loc3_.f[this.dpFamiliars[_loc5_].id] == null)
         {
            CLogger.trace("CUserTrunk:: trunk asset >>  extra familiar is found " + this.dpFamiliars[_loc5_].id);
            this.dpFamiliars[_loc5_].xml.removeNode();
            this.dpFamiliars.removeItemAt(_loc5_);
            _loc5_ -= 1;
         }
         _loc5_ += 1;
      }
      var _loc19_;
      for(_loc5_ in _loc3_.f)
      {
         _loc8_ = _loc3_.f[_loc5_].id;
         _loc19_ = this.findFamiliar(_loc8_);
         if(_loc19_ == null)
         {
            if(_loc3_.f[_loc5_].cnt > 0 && _loc3_.f[_loc5_].p > 0 && _loc3_.f[_loc5_].p < _loc18_ && _loc3_.f[_loc5_].cnt + _loc3_.f[_loc5_].p < _loc18_)
            {
               CLogger.trace("CUserTrunk:: trunk asset >>  missed familiar is expired " + _loc8_);
            }
            else
            {
               CLogger.trace("CUserTrunk:: trunk asset >>  add familiar " + _loc8_);
               this.addFamiliar({id:_loc8_,time:_loc3_.f[_loc5_].cnt,data:this.user_cls._DataMng.getFamiliarData(_loc8_)});
               _loc19_ = this.findFamiliar(_loc8_);
               _loc19_.start = _loc3_.f[_loc5_].p;
               _loc19_.xml.attributes.start = _loc3_.f[_loc5_].p;
            }
         }
         else
         {
            if(_loc3_.f[_loc5_].cnt != _loc19_.time)
            {
               CLogger.trace("CUserTrunk:: trunk asset >>  change familiar time " + _loc19_.time + " != " + _loc3_.f[_loc5_].cnt);
               _loc19_.time = _loc3_.f[_loc5_].cnt;
               _loc19_.xml.attributes.time = _loc3_.f[_loc5_].cnt;
            }
            if(_loc3_.f[_loc5_].p != _loc19_.start)
            {
               CLogger.trace("CUserTrunk:: trunk asset >>  change familiar start " + _loc19_.start + " != " + _loc3_.f[_loc5_].p);
               if(_loc3_.f[_loc5_].p < _loc19_.start)
               {
                  this._TrunkPlugin.sendAssetParam({id:_loc8_,p:_loc19_.start});
               }
               else
               {
                  _loc19_.start = _loc3_.f[_loc5_].p;
                  _loc19_.xml.attributes.start = _loc3_.f[_loc5_].p;
               }
            }
         }
      }
      _loc5_ = 0;
      while(_loc5_ < this.dpJammers.length)
      {
         if(_loc3_.j[this.dpJammers[_loc5_].id] == null)
         {
            CLogger.trace("CUserTrunk:: trunk asset >> extra jammer is found " + this.dpJammers[_loc5_].id);
            this.dpJammers[_loc5_].xml.removeNode();
            this.dpJammers.removeItemAt(_loc5_);
            _loc5_ -= 1;
         }
         _loc5_ += 1;
      }
      var _loc20_;
      for(_loc5_ in _loc3_.j)
      {
         _loc8_ = _loc3_.j[_loc5_].id;
         _loc20_ = this.findJammer(_loc8_);
         if(_loc20_ == null)
         {
            CLogger.trace("CUserTrunk:: trunk asset >>  add jammer " + _loc8_ + "  ");
            this.addJammer({id:_loc8_,cnt:_loc3_.j[_loc5_].cnt,data:this.user_cls._DataMng.getJammerData(_loc8_)});
            _loc20_ = this.findJammer(_loc8_);
            _loc20_.used = _loc3_.j[_loc5_].p;
            _loc20_.xml.attributes.used = _loc3_.j[_loc5_].p;
         }
         else
         {
            if(_loc3_.j[_loc5_].cnt != _loc20_.total)
            {
               CLogger.trace("CUserTrunk:: trunk asset >>  change jammer total " + _loc20_.total + " != " + _loc3_.j[_loc5_].cnt);
               _loc20_.total = _loc3_.j[_loc5_].cnt;
               _loc20_.xml.attributes.total = _loc3_.j[_loc5_].cnt;
               if(_loc20_.total < _loc20_.used)
               {
                  _loc20_.used = _loc20_.total;
                  _loc20_.xml.attributes.used = _loc20_.total;
               }
            }
            if(_loc3_.j[_loc5_].p != _loc20_.used)
            {
               CLogger.trace("CUserTrunk:: trunk asset >>  change jammer used " + _loc20_.used + " != " + _loc3_.j[_loc5_].p);
               if(_loc3_.j[_loc5_].p < _loc20_.used)
               {
                  this._TrunkPlugin.sendAssetParam({id:_loc8_,p:_loc20_.used});
               }
               else
               {
                  _loc20_.used = _loc3_.j[_loc5_].p;
                  _loc20_.xml.attributes.used = _loc3_.j[_loc5_].p;
               }
            }
         }
      }
   }
   function parseItems(xData)
   {
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(xData,"item",true);
      var _loc4_ = _loc3_.length;
      var _loc5_ = 0;
      var _loc6_;
      while(_loc5_ < _loc4_)
      {
         _loc6_ = this.user_cls._DataMng.getItemData(_loc3_[_loc5_].attributes.id);
         if(_loc6_ != null && _loc6_.currency == "")
         {
            this.user_cls.itemsDP_cls.addItemDp(_loc3_[_loc5_]);
         }
         _loc5_ += 1;
      }
   }
   function findItem(id)
   {
      return this.user_cls.itemsDP_cls.findItem(id);
   }
   function addItem(oItem)
   {
      if(oItem == null)
      {
         return undefined;
      }
      var _loc3_ = this.user_cls._DataMng.getItemData(oItem.id);
      if(_loc3_ == null)
      {
         return undefined;
      }
      if(_loc3_.currency != "")
      {
         this.user_cls.changeBalance(Number(oItem.cnt),_loc3_.currency);
      }
      var _loc4_ = utils.xml.CXMLUtils.findChildByName(this.xTrunk,"items",true);
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(_loc4_,"item",true);
      var _loc6_ = 0;
      var _loc7_;
      while(_loc6_ < _loc5_.length)
      {
         if(_loc5_[_loc6_].attributes.id == oItem.id)
         {
            _loc7_ = _loc5_[_loc6_];
            break;
         }
         _loc6_ += 1;
      }
      if(_loc7_ == null)
      {
         _loc7_ = this.addNewNode(_loc4_,"item");
         _loc7_.attributes.id = oItem.id;
         _loc7_.attributes.total = oItem.cnt;
         _loc7_.attributes.used = 0;
         if(_loc3_.currency == "")
         {
            this.user_cls.itemsDP_cls.addItemDp(_loc7_);
         }
      }
      else
      {
         _loc7_.attributes.total = parseInt(_loc7_.attributes.total) + oItem.cnt;
      }
      this.user_cls.forceSaveProfile();
   }
   function findCleaning(id)
   {
      return this.user_cls.itemsDP_cls.findItem(id);
   }
   function addCleaning(oCln)
   {
      CLogger.trace("CUserTrunk::addCleaning: oCln=" + oCln);
      if(oCln == null)
      {
         return undefined;
      }
      var _loc3_ = this.findCleaning(oCln.id);
      var _loc4_;
      if(_loc3_ == null)
      {
         _loc4_ = utils.xml.CXMLUtils.findChildByName(this.xTrunk,"items",true);
         _loc3_ = this.addNewNode(_loc4_,"item");
         _loc3_.attributes.id = oCln.id;
         _loc3_.attributes.total = oCln.cnt;
         _loc3_.attributes.used = 0;
         this.user_cls.itemsDP_cls.addItemDp(_loc3_);
      }
      else
      {
         _loc3_.attributes.total = parseInt(_loc3_.attributes.total) + oCln.cnt;
      }
      CLogger.trace("CUserTrunk::addCleaning: xCln=" + _loc3_);
      this.user_cls.forceSaveProfile();
   }
   function parseRooms(xData)
   {
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(xData,"room",true);
      var _loc4_ = _loc3_.length;
      var _loc5_ = 0;
      var _loc6_;
      var _loc7_;
      while(_loc5_ < _loc4_)
      {
         _loc6_ = _loc3_[_loc5_].attributes.id;
         _loc7_ = this.user_cls._DataMng.getCribRoomData(_loc6_);
         this.dpRooms.addItem({id:_loc6_,xml:_loc3_[_loc5_],data:_loc7_});
         _loc5_ += 1;
      }
   }
   function findRoom(id)
   {
      var _loc3_ = this.dpRooms.length;
      var _loc4_ = 0;
      while(_loc4_ < _loc3_)
      {
         if(this.dpRooms[_loc4_].id == id)
         {
            return this.dpRooms[_loc4_];
         }
         _loc4_ += 1;
      }
   }
   function addRoom(oRoom)
   {
      if(oRoom == null)
      {
         return undefined;
      }
      var _loc3_ = this.findRoom(oRoom.id);
      var _loc4_;
      if(_loc3_ == null)
      {
         _loc4_ = utils.xml.CXMLUtils.findChildByName(this.xTrunk,"rooms",true);
         _loc3_ = this.addNewNode(_loc4_,"room");
         _loc3_.attributes.id = oRoom.id;
         this.dpRooms.addItem({id:oRoom.id,xml:_loc3_,data:oRoom.data});
      }
      this.user_cls.forceSaveProfile();
   }
   function parseFamiliars(xData)
   {
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(xData,"familiar",true);
      var _loc4_ = _loc3_.length;
      var _loc5_ = 0;
      var _loc6_;
      var _loc7_;
      var _loc8_;
      var _loc9_;
      while(_loc5_ < _loc4_)
      {
         _loc6_ = _loc3_[_loc5_].attributes.id;
         _loc7_ = parseInt(_loc3_[_loc5_].attributes.time);
         _loc8_ = parseInt(_loc3_[_loc5_].attributes.start);
         _loc9_ = this.user_cls._DataMng.getFamiliarData(_loc6_);
         if(_loc9_ != null)
         {
            this.dpFamiliars.addItem({id:_loc6_,time:_loc7_,start:_loc8_,xml:_loc3_[_loc5_],data:_loc9_});
            this.addFamiliar({id:_loc6_,time:_loc7_,data:_loc9_});
         }
         _loc5_ += 1;
      }
   }
   function findFamiliar(id)
   {
      var _loc3_ = this.dpFamiliars.length;
      var _loc4_ = 0;
      while(_loc4_ < _loc3_)
      {
         if(this.dpFamiliars[_loc4_].id == id)
         {
            return this.dpFamiliars[_loc4_];
         }
         _loc4_ += 1;
      }
   }
   function addFamiliar(oFamiliar)
   {
      if(oFamiliar == null)
      {
         return undefined;
      }
      var _loc3_ = this.findFamiliar(oFamiliar.id);
      var _loc4_;
      var _loc5_;
      if(_loc3_ == null)
      {
         _loc4_ = utils.xml.CXMLUtils.findChildByName(this.xTrunk,"familiars",true);
         _loc5_ = this.addNewNode(_loc4_,"familiar");
         _loc5_.attributes.id = oFamiliar.id;
         _loc5_.attributes.start = 0;
         _loc5_.attributes.time = oFamiliar.time;
         this.dpFamiliars.addItem({id:oFamiliar.id,time:oFamiliar.time,start:0,xml:_loc5_,data:oFamiliar.data});
      }
      else
      {
         _loc3_.time = oFamiliar.time;
         _loc3_.xml.attributes.time = _loc3_.time;
         _loc3_.start = 0;
         _loc3_.xml.attributes.start = 0;
      }
      this.root.toolBar_mc.hlTrunk();
      this.user_cls.forceSaveProfile();
   }
   function checkExpiredFamiliars(Void)
   {
      var _loc3_ = this.user_cls.getTimeAsMinutes(new Date());
      var _loc4_ = false;
      var _loc5_ = this.dpFamiliars.length;
      var _loc6_ = 0;
      while(_loc6_ < _loc5_)
      {
         if(this.dpFamiliars[_loc6_].time > 0 && this.dpFamiliars[_loc6_].start > 0 && this.dpFamiliars[_loc6_].start <= _loc3_ && this.dpFamiliars[_loc6_].start + this.dpFamiliars[_loc6_].time < _loc3_)
         {
            if(this.user_cls.hasArtefact("keystone",this.dpFamiliars[_loc6_].id))
            {
               this.user_cls.removeArtefact("keystone",this.dpFamiliars[_loc6_].id);
               _loc4_ = true;
            }
            if(this._oFamiliar != null && this._oFamiliar.id == this.dpFamiliars[_loc6_].id)
            {
               this.setFamiliar(null);
            }
            else
            {
               this.root.screenMng_mc.setFamiliar(this._oFamiliar);
            }
            this.dpFamiliars[_loc6_].xml.removeNode();
            this.dpFamiliars.removeItemAt(_loc6_);
            _loc6_ -= 1;
         }
         _loc6_ += 1;
      }
      if(_loc4_)
      {
         this.root.popupMng_mc.getPopupByType("magic_box").content_mc.code_mc.setItems();
         this.root.toolBar_mc.hlMagicBox();
         this.root.toolBar_mc.hlTrunk();
      }
   }
   function setFamiliar(oFamiliar)
   {
      CLogger.trace("CUserTrunk::setFamiliar: " + oFamiliar.id);
      if(this._oFamiliar != null && this._oFamiliar.id == oFamiliar.id)
      {
         return undefined;
      }
      this._oFamiliar = oFamiliar.data;
      CLogger.trace("CUserTrunk::setFamiliar: " + this._oFamiliar);
      var _loc3_;
      var _loc4_;
      if(this._oFamiliar != null)
      {
         if(oFamiliar.start == 0)
         {
            _loc3_ = this.user_cls.getTimeAsMinutes(new Date());
            oFamiliar.start = _loc3_;
            oFamiliar.xml.attributes.start = _loc3_;
            this._TrunkPlugin.sendAssetParam({id:oFamiliar.id,p:_loc3_});
         }
         this.checkSuperDuper();
         _loc4_ = this.user_cls.getStats("familiar",{id:this._oFamiliar.id});
         if(_loc4_ == null)
         {
            this.user_cls.addStats("familiar",{id:this._oFamiliar.id,cnt:1});
         }
         else
         {
            this.user_cls.updateStats("familiar",{id:this._oFamiliar.id,cnt:parseInt(_loc4_.attributes.cnt) + 1});
         }
      }
      this.root.toolBar_mc.setFamiliar(this._oFamiliar);
      this.root.screenMng_mc.setFamiliar(this._oFamiliar);
   }
   function checkSuperDuper(Void)
   {
      var _loc3_;
      if(this.isSuperDuper())
      {
         if(this.user_cls.hasArtefact("keystone",this._oFamiliar.id))
         {
            this.user_cls.setArtefact("keystone",this._oFamiliar.id,{rid:"",a:"1"});
            this.root.popupMng_mc.getPopupByType("magic_box").content_mc.code_mc.setItems();
            this.root.toolBar_mc.hlMagicBox();
            if(this.root.screenMng_mc.getTop().type.indexOf("crib") >= 0)
            {
               this.root.screenMng_mc.getTop().container.container.showSuperDuperAni();
            }
            else
            {
               this.root.screenMng_mc.getTop().container.container.bitty_mc.showSuperDuperAni();
            }
            _loc3_ = this.user_cls.getStats("keystone",{id:this._oFamiliar.id});
            if(_loc3_ == null)
            {
               this.user_cls.addStats("keystone",{id:this._oFamiliar.id,cnt:1,used:0});
            }
            else
            {
               this.user_cls.updateStats("keystone",{id:this._oFamiliar.id,cnt:parseInt(_loc3_.attributes.cnt) + 1,used:_loc3_.attributes.used});
            }
            this.updateActiveObjects();
         }
      }
   }
   function isSuperDuper(Void)
   {
      return this._oFamiliar != null && this._oFamiliar.funkID == this.user_cls._DataMng.getNormalFunkeyByName(this.user_cls.getBittyByte().name).id;
   }
   function parseJammers(xData)
   {
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(xData,"jammer",true);
      var _loc4_ = _loc3_.length;
      var _loc5_ = 0;
      var _loc6_;
      var _loc7_;
      var _loc8_;
      var _loc9_;
      while(_loc5_ < _loc4_)
      {
         _loc6_ = _loc3_[_loc5_].attributes.id;
         _loc7_ = parseInt(_loc3_[_loc5_].attributes.total);
         _loc8_ = parseInt(_loc3_[_loc5_].attributes.used);
         _loc9_ = this.user_cls._DataMng.getJammerData(_loc6_);
         if(_loc9_ != null)
         {
            this.dpJammers.addItem({id:_loc6_,total:_loc7_,used:_loc8_,xml:_loc3_[_loc5_],data:_loc9_});
         }
         _loc5_ += 1;
      }
   }
   function findJammer(id)
   {
      var _loc3_ = this.dpJammers.length;
      var _loc4_ = 0;
      while(_loc4_ < _loc3_)
      {
         if(this.dpJammers[_loc4_].id == id)
         {
            return this.dpJammers[_loc4_];
         }
         _loc4_ += 1;
      }
   }
   function addJammer(oJammer)
   {
      if(oJammer == null)
      {
         return undefined;
      }
      var _loc3_ = this.findJammer(oJammer.id);
      var _loc4_;
      var _loc5_;
      if(_loc3_ == null)
      {
         _loc4_ = utils.xml.CXMLUtils.findChildByName(this.xTrunk,"jammers",true);
         _loc5_ = this.addNewNode(_loc4_,"jammer");
         _loc5_.attributes.id = oJammer.id;
         _loc5_.attributes.total = oJammer.cnt;
         _loc5_.attributes.used = 0;
         this.dpJammers.addItem({id:oJammer.id,total:oJammer.cnt,used:0,xml:_loc5_,data:oJammer.data});
      }
      else
      {
         _loc3_.total += oJammer.cnt;
         _loc3_.xml.total = _loc3_.total;
      }
      this.root.toolBar_mc.hlTrunk();
      this.user_cls.forceSaveProfile();
   }
   function hasJammer(Void)
   {
      var _loc3_ = this.dpJammers.length;
      var _loc4_ = 0;
      while(_loc4_ < _loc3_)
      {
         if(this.dpJammers[_loc4_].total > this.dpJammers[_loc4_].used)
         {
            return true;
         }
         _loc4_ += 1;
      }
      return false;
   }
   function activateJammer(Void)
   {
      var _loc3_;
      var _loc4_ = this.dpJammers.length;
      var _loc5_ = 0;
      while(_loc5_ < _loc4_)
      {
         if(this.dpJammers[_loc5_].total > this.dpJammers[_loc5_].used)
         {
            _loc3_ = this.dpJammers[_loc5_];
            break;
         }
         _loc5_ += 1;
      }
      var _loc6_;
      if(_loc3_ != null)
      {
         _loc3_.used += 1;
         _loc3_.xml.attributes.used = _loc3_.used;
         this._TrunkPlugin.sendAssetParam({id:_loc3_.id,p:_loc3_.used});
         _loc6_ = this.user_cls.getStats("jammer",{id:_loc3_.id});
         if(_loc6_ == null)
         {
            this.user_cls.addStats("jammer",{id:_loc3_.id,cnt:1});
         }
         else
         {
            this.user_cls.updateStats("jammer",{id:_loc3_.id,cnt:parseInt(_loc6_.attributes.cnt) + 1});
         }
      }
      return _loc3_;
   }
   function parseMoods(xData)
   {
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(xData,"mood",true);
      var _loc4_ = _loc3_.length;
      var _loc5_ = 0;
      var _loc6_;
      var _loc7_;
      while(_loc5_ < _loc4_)
      {
         _loc6_ = _loc3_[_loc5_].attributes.id;
         _loc7_ = this.user_cls._DataMng.getMoodData(_loc6_);
         if(_loc7_ != null)
         {
            this.dpMoods.addItem({id:_loc6_,xml:_loc3_[_loc5_],data:_loc7_});
         }
         _loc5_ += 1;
      }
   }
   function findMood(id)
   {
      var _loc3_ = this.dpMoods.length;
      var _loc4_ = 0;
      while(_loc4_ < _loc3_)
      {
         if(this.dpMoods[_loc4_].id == id)
         {
            return this.dpMoods[_loc4_];
         }
         _loc4_ += 1;
      }
   }
   function addMood(oMood)
   {
      if(oMood == null)
      {
         return undefined;
      }
      var _loc3_ = this.findMood(oMood.id);
      var _loc4_;
      var _loc5_;
      if(_loc3_ == null)
      {
         _loc4_ = utils.xml.CXMLUtils.findChildByName(this.xTrunk,"moods",true);
         _loc5_ = this.addNewNode(_loc4_,"mood");
         _loc5_.attributes.id = oMood.id;
         this.dpMoods.addItem({id:oMood.id,xml:_loc5_,data:oMood.data});
      }
      this.root.toolBar_mc.hlTrunk();
      this.user_cls.forceSaveProfile();
   }
   function setMood(oMood)
   {
      if(this._oMood != null && this._oMood.id == oMood.id)
      {
         return undefined;
      }
      this._oMood = oMood.data;
      this.root.screenMng_mc.setMood(this._oMood);
   }
   function addNewNode(__xml, __name)
   {
      var _loc3_ = new XML("<" + __name + "/>");
      _loc3_ = _loc1.firstChild;
      __xml.appendChild(_loc3_);
      return _loc3_;
   }
   function updateActiveObjects(Void)
   {
   }
}
