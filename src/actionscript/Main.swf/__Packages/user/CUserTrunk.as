class user.CUserTrunk
{
   function CUserTrunk(__xml, __owner)
   {
      this.root = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.user_cls = __owner;
      this.dpRooms = new Array();
      this.dpFamiliars = new Array();
      this.dpMoods = new Array();
      this.dpJammers = new Array();
      this._bLabSplash = false;
      this._bTrunkSplash = false;
      this.xTrunk = utils.xml.CXMLUtils.findChildByName(__xml, "trunk", true);
      if(this.xTrunk == null)
      {
         this.xTrunk = this.addNewNode(__xml, "trunk");
         this.addNewNode(this.xTrunk, "items");
         this.addNewNode(this.xTrunk, "familiars");
         this.addNewNode(this.xTrunk, "moods");
         this.addNewNode(this.xTrunk, "jammers");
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
         return;
      }
      var _loc5_ = this.xTrunk.childNodes.length;
      for(var _loc3_ = 0; _loc3_ < _loc5_; _loc3_++)
      {
         _loc2_ = this.xTrunk.childNodes[_loc3_];
         _loc4_ = _loc2_.nodeName.toLowerCase();
         switch(_loc4_)
         {
            case "items":
               this.parseItems(_loc2_);
               break;
            case "familiars":
               this.parseFamiliars(_loc2_);
               break;
            case "jammers":
               this.parseJammers(_loc2_);
               break;
            case "moods":
               this.parseMoods(_loc2_);
               break;
         }
      }
   }
   function createTrunkPlugin(Void)
   {
      this._ArkOne = this.root.ArkOne;
      if(this._TrunkPlugin == null)
      {
         this._TrunkPlugin = new Arkone.Plugins.CTrunkPlugin(this._ArkOne, "h", String(utils.storages.CStaticStorage.getData("ARKONE_TRUNKPLUGINID")), "0", true);
         this._ArkOne.addPlugin(this._TrunkPlugin);
         this._TrunkPlugin.setPingTimeout(0);
         this._TrunkPlugin.onReceiveTransactionError = utils.delegate.DelegateX.create(this, this.onReceiveTransactionError);
         this._TrunkPlugin.onReceiveUserAsset = utils.delegate.DelegateX.create(this, this.onReceiveUserAsset);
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
         this.root.popupMng_mc.openPopup("small", this.root.MsgMng.getMsgById("trunk_error_" + xData.attributes.r), 0);
      }
   }
   function onReceiveUserAsset(xData) /*: 26 24 */
   {
      var _loc2_ = new Array();
      _loc2_.i = new Array();
      _loc2_.r = new Array();
      _loc2_.m = new Array();
      _loc2_.f = new Array();
      _loc2_.j = new Array();
      var _loc23_ = xData.childNodes.length;
      for(var _loc25_ = 0; _loc25_ < _loc23_; _loc25_++)
      {
         _loc11_ = xData.childNodes[_loc25_];
         _loc15_ = _loc11_.nodeName;
         _loc6_ = _loc11_.attributes.id;
         _loc7_ = parseInt(_loc11_.attributes.c);
         _loc12_ = parseInt(_loc11_.attributes.p);
         switch(_loc15_)
         {
            case "i":
               _loc2_.i[_loc6_] = {id: _loc6_, cnt: _loc7_};
               break;
            case "c":
               _loc2_.i[_loc6_] = {id: _loc6_, cnt: _loc7_};
               break;
            case "r":
               _loc2_.r[_loc6_] = {id: _loc6_, cnt: _loc7_};
               break;
            case "m":
               _loc2_.m[_loc6_] = {id: _loc6_, cnt: _loc7_};
               break;
            case "f":
               _loc2_.f[_loc6_] = {id: _loc6_, cnt: _loc7_ * 60, p: _loc12_};
               break;
            case "j":
               _loc2_.j[_loc6_] = {id: _loc6_, cnt: _loc7_, p: _loc12_};
               break;
         }
      }
      for(_loc25_ = 0; _loc25_ < this.dpItems.length; _loc25_++)
      {
         if(_loc2_.i[this.dpItems[_loc25_].id] == null)
         {
            CLogger.trace("CUserTrunk:: trunk asset >>  extra item is found " + this.dpItems[_loc25_].id);
            this.user_cls.itemsDP_cls.removeItem(this.dpItems[_loc25_].id, 1000);
            _loc25_--;
         }
      }
      for(var _loc25_ in _loc2_.i)
      {
         _loc6_ = _loc2_.i[_loc25_].id;
         _loc13_ = this.user_cls._DataMng.getItemData(_loc6_);
         if(_loc13_ != null)
         {
            if(_loc13_.currency != "")
            {
               _loc16_ = utils.xml.CXMLUtils.findChildByName(this.xTrunk, "items", true);
               _loc8_ = utils.xml.CXMLUtils.findChildrenByName(_loc16_, "item", true);
               _loc10_ = _loc2_.i[_loc25_].cnt;
               for(_loc5_ = 0; _loc5_ < _loc8_.length; _loc5_++)
               {
                  if(_loc8_[_loc5_].attributes.id == _loc6_)
                  {
                     _loc10_ = _loc2_.i[_loc25_].cnt - parseInt(_loc8_[_loc5_].attributes.total);
                     break;
                  }
               }
               if(_loc10_ > 0)
               {
                  CLogger.trace("CUserTrunk:: trunk asset >>  add coins " + _loc6_ + "  >> " + _loc10_);
                  this.addItem({id: _loc6_, cnt: _loc10_});
               }
            }
            else
            {
               _loc9_ = this.findItem(_loc6_);
               if(_loc9_ == null)
               {
                  CLogger.trace("CUserTrunk:: trunk asset >>  add item " + _loc6_);
                  this.addItem({id: _loc6_, cnt: _loc2_.i[_loc25_].cnt});
               }
               else if(parseInt(_loc9_.attributes.total) != _loc2_.i[_loc25_].cnt)
               {
                  CLogger.trace("CUserTrunk:: trunk asset >>  fix qnt " + _loc9_.attributes.total + " != " + _loc2_.i[_loc25_].cnt + " for " + _loc6_);
                  _loc9_.attributes.total = _loc2_.i[_loc25_].cnt;
                  if(parseInt(_loc9_.attributes.used) > _loc2_.i[_loc25_].cnt)
                  {
                     _loc9_.attributes.used = _loc2_.i[_loc25_].cnt;
                  }
               }
            }
         }
      }
      for(_loc25_ = 0; _loc25_ < this.dpMoods.length; _loc25_++)
      {
         if(_loc2_.m[this.dpMoods[_loc25_].id] == null)
         {
            CLogger.trace("CUserTrunk:: trunk asset >>  extra mood is found " + this.dpMoods[_loc25_].id);
            this.dpMoods[_loc25_].xml.removeNode();
            this.dpMoods.removeItemAt(_loc25_);
            _loc25_--;
         }
      }
      for(var _loc25_ in _loc2_.m)
      {
         _loc6_ = _loc2_.m[_loc25_].id;
         _loc14_ = this.findMood(_loc6_);
         if(_loc14_ == null)
         {
            CLogger.trace("CUserTrunk:: trunk asset >>  add mood " + _loc6_);
            this.addMood({id: _loc6_, data: this.user_cls._DataMng.getMoodData(_loc6_)});
         }
      }
      var _loc17_ = this.user_cls.getTimeAsMinutes(new Date());
      for(_loc25_ = 0; _loc25_ < this.dpFamiliars.length; _loc25_++)
      {
         if(_loc2_.f[this.dpFamiliars[_loc25_].id] == null)
         {
            CLogger.trace("CUserTrunk:: trunk asset >>  extra familiar is found " + this.dpFamiliars[_loc25_].id);
            this.dpFamiliars[_loc25_].xml.removeNode();
            this.dpFamiliars.removeItemAt(_loc25_);
            _loc25_--;
         }
      }
      for(var _loc25_ in _loc2_.f)
      {
         _loc6_ = _loc2_.f[_loc25_].id;
         _loc4_ = this.findFamiliar(_loc6_);
         if(_loc4_ == null)
         {
            if(_loc2_.f[_loc25_].cnt > 0 && _loc2_.f[_loc25_].p > 0 && _loc2_.f[_loc25_].p < _loc17_ && _loc2_.f[_loc25_].cnt + _loc2_.f[_loc25_].p < _loc17_)
            {
               CLogger.trace("CUserTrunk:: trunk asset >>  missed familiar is expired " + _loc6_);
            }
            else
            {
               CLogger.trace("CUserTrunk:: trunk asset >>  add familiar " + _loc6_);
               this.addFamiliar({id: _loc6_, time: _loc2_.f[_loc25_].cnt, data: this.user_cls._DataMng.getFamiliarData(_loc6_)});
               _loc4_ = this.findFamiliar(_loc6_);
               _loc4_.start = _loc2_.f[_loc25_].p;
               _loc4_.xml.attributes.start = _loc2_.f[_loc25_].p;
            }
         }
         else
         {
            if(_loc2_.f[_loc25_].cnt != _loc4_.time)
            {
               CLogger.trace("CUserTrunk:: trunk asset >>  change familiar time " + _loc4_.time + " != " + _loc2_.f[_loc25_].cnt);
               _loc4_.time = _loc2_.f[_loc25_].cnt;
               _loc4_.xml.attributes.time = _loc2_.f[_loc25_].cnt;
            }
            if(_loc2_.f[_loc25_].p != _loc4_.start)
            {
               CLogger.trace("CUserTrunk:: trunk asset >>  change familiar start " + _loc4_.start + " != " + _loc2_.f[_loc25_].p);
               if(_loc2_.f[_loc25_].p < _loc4_.start)
               {
                  this._TrunkPlugin.sendAssetParam({id: _loc6_, p: _loc4_.start});
               }
               else
               {
                  _loc4_.start = _loc2_.f[_loc25_].p;
                  _loc4_.xml.attributes.start = _loc2_.f[_loc25_].p;
               }
            }
         }
      }
      for(_loc25_ = 0; _loc25_ < this.dpJammers.length; _loc25_++)
      {
         if(_loc2_.j[this.dpJammers[_loc25_].id] == null)
         {
            CLogger.trace("CUserTrunk:: trunk asset >> extra jammer is found " + this.dpJammers[_loc25_].id);
            this.dpJammers[_loc25_].xml.removeNode();
            this.dpJammers.removeItemAt(_loc25_);
            _loc25_--;
         }
      }
      for(var _loc25_ in _loc2_.j)
      {
         _loc6_ = _loc2_.j[_loc25_].id;
         _loc3_ = this.findJammer(_loc6_);
         if(_loc3_ == null)
         {
            CLogger.trace("CUserTrunk:: trunk asset >>  add jammer " + _loc6_ + "  ");
            this.addJammer({id: _loc6_, cnt: _loc2_.j[_loc25_].cnt, data: this.user_cls._DataMng.getJammerData(_loc6_)});
            _loc3_ = this.findJammer(_loc6_);
            _loc3_.used = _loc2_.j[_loc25_].p;
            _loc3_.xml.attributes.used = _loc2_.j[_loc25_].p;
         }
         else
         {
            if(_loc2_.j[_loc25_].cnt != _loc3_.total)
            {
               CLogger.trace("CUserTrunk:: trunk asset >>  change jammer total " + _loc3_.total + " != " + _loc2_.j[_loc25_].cnt);
               _loc3_.total = _loc2_.j[_loc25_].cnt;
               _loc3_.xml.attributes.total = _loc2_.j[_loc25_].cnt;
               if(_loc3_.total < _loc3_.used)
               {
                  _loc3_.used = _loc3_.total;
                  _loc3_.xml.attributes.used = _loc3_.total;
               }
            }
            if(_loc2_.j[_loc25_].p != _loc3_.used)
            {
               CLogger.trace("CUserTrunk:: trunk asset >>  change jammer used " + _loc3_.used + " != " + _loc2_.j[_loc25_].p);
               if(_loc2_.j[_loc25_].p < _loc3_.used)
               {
                  this._TrunkPlugin.sendAssetParam({id: _loc6_, p: _loc3_.used});
               }
               else
               {
                  _loc3_.used = _loc2_.j[_loc25_].p;
                  _loc3_.xml.attributes.used = _loc2_.j[_loc25_].p;
               }
            }
         }
      }
   }
   function parseItems(xData)
   {
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(xData, "item", true);
      var _loc5_ = _loc4_.length;
      for(var _loc2_ = 0; _loc2_ < _loc5_; _loc2_++)
      {
         _loc3_ = this.user_cls._DataMng.getItemData(_loc4_[_loc2_].attributes.id);
         if(_loc3_ != null && _loc3_.currency == "")
         {
            this.user_cls.itemsDP_cls.addItemDp(_loc4_[_loc2_]);
         }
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
         return;
      }
      var _loc6_ = this.user_cls._DataMng.getItemData(oItem.id);
      if(_loc6_ == null)
      {
         return;
      }
      if(_loc6_.currency != "")
      {
         this.user_cls.changeBalance(Number(oItem.cnt), _loc6_.currency);
      }
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(this.xTrunk, "items", true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc7_, "item", true);
      for(var _loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
      {
         if(_loc3_[_loc2_].attributes.id == oItem.id)
         {
            _loc5_ = _loc3_[_loc2_];
            break;
         }
      }
      if(_loc5_ == null)
      {
         _loc5_ = this.addNewNode(_loc7_, "item");
         _loc5_.attributes.id = oItem.id;
         _loc5_.attributes.total = oItem.cnt;
         _loc5_.attributes.used = 0;
         if(_loc6_.currency == "")
         {
            this.user_cls.itemsDP_cls.addItemDp(_loc5_);
         }
      }
      else
      {
         _loc5_.attributes.total = parseInt(_loc5_.attributes.total) + oItem.cnt;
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
         return;
      }
      var _loc2_ = this.findCleaning(oCln.id);
      if(_loc2_ == null)
      {
         _loc4_ = utils.xml.CXMLUtils.findChildByName(this.xTrunk, "items", true);
         _loc2_ = this.addNewNode(_loc4_, "item");
         _loc2_.attributes.id = oCln.id;
         _loc2_.attributes.total = oCln.cnt;
         _loc2_.attributes.used = 0;
         this.user_cls.itemsDP_cls.addItemDp(_loc2_);
      }
      else
      {
         _loc2_.attributes.total = parseInt(_loc2_.attributes.total) + oCln.cnt;
      }
      CLogger.trace("CUserTrunk::addCleaning: xCln=" + _loc2_);
      this.user_cls.forceSaveProfile();
   }
   function parseRooms(xData) /*: 11 10 */
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData, "room", true);
      var _loc9_ = _loc5_.length;
      for(var _loc2_ = 0; _loc2_ < _loc9_; _loc2_++)
      {
         _loc3_ = _loc5_[_loc2_].attributes.id;
         _loc4_ = this.user_cls._DataMng.getCribRoomData(_loc3_);
         this.dpRooms.addItem({id: _loc3_, xml: _loc5_[_loc2_], data: _loc4_});
      }
   }
   function findRoom(id)
   {
      var _loc3_ = this.dpRooms.length;
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         if(this.dpRooms[_loc2_].id == id)
         {
            return this.dpRooms[_loc2_];
         }
      }
   }
   function addRoom(oRoom) /*: 8 2 */
   {
      if(oRoom == null)
      {
         return;
      }
      var _loc3_ = this.findRoom(oRoom.id);
      if(_loc3_ == null)
      {
         _loc4_ = utils.xml.CXMLUtils.findChildByName(this.xTrunk, "rooms", true);
         _loc3_ = this.addNewNode(_loc4_, "room");
         _loc3_.attributes.id = oRoom.id;
         this.dpRooms.addItem({id: oRoom.id, xml: _loc3_, data: oRoom.data});
      }
      this.user_cls.forceSaveProfile();
   }
   function parseFamiliars(xData) /*: 13 12 */
   {
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(xData, "familiar", true);
      var _loc11_ = _loc3_.length;
      for(var _loc2_ = 0; _loc2_ < _loc11_; _loc2_++)
      {
         _loc5_ = _loc3_[_loc2_].attributes.id;
         _loc6_ = parseInt(_loc3_[_loc2_].attributes.time);
         _loc10_ = parseInt(_loc3_[_loc2_].attributes.start);
         _loc4_ = this.user_cls._DataMng.getFamiliarData(_loc5_);
         if(_loc4_ != null)
         {
            this.dpFamiliars.addItem({id: _loc5_, time: _loc6_, start: _loc10_, xml: _loc3_[_loc2_], data: _loc4_});
         }
      }
   }
   function findFamiliar(id)
   {
      var _loc3_ = this.dpFamiliars.length;
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         if(this.dpFamiliars[_loc2_].id == id)
         {
            return this.dpFamiliars[_loc2_];
         }
      }
   }
   function addFamiliar(oFamiliar) /*: 11 3 */
   {
      if(oFamiliar == null)
      {
         return;
      }
      var _loc2_ = this.findFamiliar(oFamiliar.id);
      if(_loc2_ == null)
      {
         _loc5_ = utils.xml.CXMLUtils.findChildByName(this.xTrunk, "familiars", true);
         _loc4_ = this.addNewNode(_loc5_, "familiar");
         _loc4_.attributes.id = oFamiliar.id;
         _loc4_.attributes.start = 0;
         _loc4_.attributes.time = oFamiliar.time;
         this.dpFamiliars.addItem({id: oFamiliar.id, time: oFamiliar.time, start: 0, xml: _loc4_, data: oFamiliar.data});
      }
      else
      {
         _loc2_.time = oFamiliar.time;
         _loc2_.xml.attributes.time = _loc2_.time;
         _loc2_.start = 0;
         _loc2_.xml.attributes.start = 0;
      }
      this.root.toolBar_mc.hlTrunk();
      this.user_cls.forceSaveProfile();
   }
   function checkExpiredFamiliars(Void)
   {
      var _loc3_ = this.user_cls.getTimeAsMinutes(new Date());
      var _loc4_ = false;
      var _loc5_ = this.dpFamiliars.length;
      for(var _loc2_ = 0; _loc2_ < _loc5_; _loc2_++)
      {
         if(this.dpFamiliars[_loc2_].time > 0 && this.dpFamiliars[_loc2_].start > 0 && this.dpFamiliars[_loc2_].start <= _loc3_ && this.dpFamiliars[_loc2_].start + this.dpFamiliars[_loc2_].time < _loc3_)
         {
            if(this.user_cls.hasArtefact("keystone", this.dpFamiliars[_loc2_].id))
            {
               this.user_cls.removeArtefact("keystone", this.dpFamiliars[_loc2_].id);
               _loc4_ = true;
            }
            if(this._oFamiliar != null && this._oFamiliar.id == this.dpFamiliars[_loc2_].id)
            {
               this.setFamiliar(null);
            }
            else
            {
               this.root.screenMng_mc.setFamiliar(this._oFamiliar);
            }
            this.dpFamiliars[_loc2_].xml.removeNode();
            this.dpFamiliars.removeItemAt(_loc2_);
            _loc2_--;
         }
      }
      if(_loc4_)
      {
         this.root.popupMng_mc.getPopupByType("magic_box").content_mc.code_mc.setItems();
         this.root.toolBar_mc.hlMagicBox();
         this.root.toolBar_mc.hlTrunk();
      }
   }
   function setFamiliar(oFamiliar) /*: 8 2 */
   {
      CLogger.trace("CUserTrunk::setFamiliar: " + oFamiliar.id);
      if(this._oFamiliar != null && this._oFamiliar.id == oFamiliar.id)
      {
         return;
      }
      this._oFamiliar = oFamiliar.data;
      CLogger.trace("CUserTrunk::setFamiliar: " + this._oFamiliar);
      if(this._oFamiliar != null)
      {
         if(oFamiliar.start == 0)
         {
            _loc3_ = this.user_cls.getTimeAsMinutes(new Date());
            oFamiliar.start = _loc3_;
            oFamiliar.xml.attributes.start = _loc3_;
            this._TrunkPlugin.sendAssetParam({id: oFamiliar.id, p: _loc3_});
         }
         this.checkSuperDuper();
         _loc4_ = this.user_cls.getStats("familiar", {id: this._oFamiliar.id});
         if(_loc4_ == null)
         {
            this.user_cls.addStats("familiar", {id: this._oFamiliar.id, cnt: 1});
         }
         else
         {
            this.user_cls.updateStats("familiar", {id: this._oFamiliar.id, cnt: parseInt(_loc4_.attributes.cnt) + 1});
         }
      }
      this.root.toolBar_mc.setFamiliar(this._oFamiliar);
      this.root.screenMng_mc.setFamiliar(this._oFamiliar);
   }
   function checkSuperDuper(Void) /*: 8 0 */
   {
      if(this.isSuperDuper())
      {
         if(!this.user_cls.hasArtefact("keystone", this._oFamiliar.id))
         {
            this.user_cls.setArtefact("keystone", this._oFamiliar.id, {rid: "", a: "1"});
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
            _loc2_ = this.user_cls.getStats("keystone", {id: this._oFamiliar.id});
            if(_loc2_ == null)
            {
               this.user_cls.addStats("keystone", {id: this._oFamiliar.id, cnt: 1, used: 0});
            }
            else
            {
               this.user_cls.updateStats("keystone", {id: this._oFamiliar.id, cnt: parseInt(_loc2_.attributes.cnt) + 1, used: _loc2_.attributes.used});
            }
            this.updateActiveObjects();
         }
      }
   }
   function isSuperDuper(Void)
   {
      return this._oFamiliar != null && this._oFamiliar.funkID == this.user_cls._DataMng.getNormalFunkeyByName(this.user_cls.getBittyByte().name).id;
   }
   function parseJammers(xData) /*: 15 14 */
   {
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(xData, "jammer", true);
      var _loc13_ = _loc3_.length;
      for(var _loc2_ = 0; _loc2_ < _loc13_; _loc2_++)
      {
         _loc4_ = _loc3_[_loc2_].attributes.id;
         _loc6_ = parseInt(_loc3_[_loc2_].attributes.total);
         _loc7_ = parseInt(_loc3_[_loc2_].attributes.used);
         _loc5_ = this.user_cls._DataMng.getJammerData(_loc4_);
         if(_loc5_ != null)
         {
            this.dpJammers.addItem({id: _loc4_, total: _loc6_, used: _loc7_, xml: _loc3_[_loc2_], data: _loc5_});
         }
      }
   }
   function findJammer(id)
   {
      var _loc3_ = this.dpJammers.length;
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         if(this.dpJammers[_loc2_].id == id)
         {
            return this.dpJammers[_loc2_];
         }
      }
   }
   function addJammer(oJammer) /*: 11 2 */
   {
      if(oJammer == null)
      {
         return;
      }
      var _loc3_ = this.findJammer(oJammer.id);
      if(_loc3_ == null)
      {
         _loc5_ = utils.xml.CXMLUtils.findChildByName(this.xTrunk, "jammers", true);
         _loc4_ = this.addNewNode(_loc5_, "jammer");
         _loc4_.attributes.id = oJammer.id;
         _loc4_.attributes.total = oJammer.cnt;
         _loc4_.attributes.used = 0;
         this.dpJammers.addItem({id: oJammer.id, total: oJammer.cnt, used: 0, xml: _loc4_, data: oJammer.data});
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
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         if(this.dpJammers[_loc2_].total > this.dpJammers[_loc2_].used)
         {
            return true;
         }
      }
      return false;
   }
   function activateJammer(Void) /*: 8 0 */
   {
      var _loc3_ = undefined;
      var _loc6_ = this.dpJammers.length;
      for(var _loc2_ = 0; _loc2_ < _loc6_; _loc2_++)
      {
         if(this.dpJammers[_loc2_].total > this.dpJammers[_loc2_].used)
         {
            _loc3_ = this.dpJammers[_loc2_];
            break;
         }
      }
      if(_loc3_ != null)
      {
         _loc3_.used++;
         _loc3_.xml.attributes.used = _loc3_.used;
         this._TrunkPlugin.sendAssetParam({id: _loc3_.id, p: _loc3_.used});
         _loc4_ = this.user_cls.getStats("jammer", {id: _loc3_.id});
         if(_loc4_ == null)
         {
            this.user_cls.addStats("jammer", {id: _loc3_.id, cnt: 1});
         }
         else
         {
            this.user_cls.updateStats("jammer", {id: _loc3_.id, cnt: parseInt(_loc4_.attributes.cnt) + 1});
         }
      }
      return _loc3_;
   }
   function parseMoods(xData) /*: 11 10 */
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData, "mood", true);
      var _loc9_ = _loc5_.length;
      for(var _loc2_ = 0; _loc2_ < _loc9_; _loc2_++)
      {
         _loc4_ = _loc5_[_loc2_].attributes.id;
         _loc3_ = this.user_cls._DataMng.getMoodData(_loc4_);
         if(_loc3_ != null)
         {
            this.dpMoods.addItem({id: _loc4_, xml: _loc5_[_loc2_], data: _loc3_});
         }
      }
   }
   function findMood(id)
   {
      var _loc3_ = this.dpMoods.length;
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         if(this.dpMoods[_loc2_].id == id)
         {
            return this.dpMoods[_loc2_];
         }
      }
   }
   function addMood(oMood) /*: 9 2 */
   {
      if(oMood == null)
      {
         return;
      }
      var _loc5_ = this.findMood(oMood.id);
      if(_loc5_ == null)
      {
         _loc4_ = utils.xml.CXMLUtils.findChildByName(this.xTrunk, "moods", true);
         _loc3_ = this.addNewNode(_loc4_, "mood");
         _loc3_.attributes.id = oMood.id;
         this.dpMoods.addItem({id: oMood.id, xml: _loc3_, data: oMood.data});
      }
      this.root.toolBar_mc.hlTrunk();
      this.user_cls.forceSaveProfile();
   }
   function setMood(oMood)
   {
      if(this._oMood != null && this._oMood.id == oMood.id)
      {
         return;
      }
      this._oMood = oMood.data;
      this.root.screenMng_mc.setMood(this._oMood);
   }
   function addNewNode(__xml, __name) /*: 4 3 2 */
   {
      var _loc1_ = new XML("<" + __name + "/>").firstChild;
      __xml.appendChild(_loc1_);
      return _loc1_;
   }
   function updateActiveObjects(Void)
   {
   }
}
