class crib.CTrophyRoom extends crib.CCrib
{
   var FG_DEPTH;
   var LAYOUT_DEPTH;
   var WALL_DEPTH;
   var _DataMng;
   var _parent;
   var _visible;
   var arrLayout;
   var bittyStartNode;
   var bitty_mc;
   var container_mc;
   var createEmptyMovieClip;
   var game_txt;
   var gemCity_mc;
   var gemDay_mc;
   var gemIsland_mc;
   var gemLava_mc;
   var gemLeft_btn;
   var gemNight_mc;
   var gemRealm_mc;
   var gemRight_btn;
   var gemSpace_mc;
   var gemWater_mc;
   var gemWhite_mc;
   var gems_mc;
   var grid_mc;
   var isShardGame_arr;
   var layout_mc;
   var loader_mc;
   var message_cl;
   var moveTime_num;
   var move_bln;
   var msg_fmt;
   var numLayoutId;
   var onEnterFrame;
   var owner;
   var podium_mc;
   var room_screen_id;
   var root;
   var sLayout;
   var sType;
   var score_txt;
   var shard_txt;
   var strLayoutUrl;
   var toolBar_mc;
   var trLeft_btn;
   var trRight_btn;
   var trophies_mc;
   var trophy_arr;
   var user_cls;
   var xmlDoors;
   var xmlGrid;
   var xmlProfile;
   var xmlTrophyRoom;
   function CTrophyRoom()
   {
      super(this._parent);
      this.owner = this._parent;
      this.loader_mc = this.podium_mc.loader_mc;
      this.loader_mc.owner = this;
      this.numLayoutId = 0;
      this.LAYOUT_DEPTH = 150;
      this.FG_DEPTH = 500000;
      this.WALL_DEPTH = 300;
      this.room_screen_id = "t";
   }
   function setData(Void)
   {
      super.setData();
      this.arrLayout = utils.xml.CXMLUtils.findChildrenByName(this.xmlTrophyRoom,"layout",true);
      this.xmlGrid = utils.xml.CXMLUtils.findChildByName(this.arrLayout[this.numLayoutId],"grid",true);
      this.xmlDoors = utils.xml.CXMLUtils.findChildByName(this.arrLayout[this.numLayoutId],"doors",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(this.arrLayout[this.numLayoutId],"bitty-start",true);
      this.bittyStartNode = {x:parseInt(_loc3_.attributes.x),y:parseInt(_loc3_.attributes.y)};
      this.init();
   }
   function init(__a)
   {
      super.init();
      this.trophy_arr = new Array();
      this.createRoom();
      this.gameIsShard();
      this.setLayout(this.numLayoutId);
      this.initDoors();
      this.initTrophies();
      this.initGems();
      this.trLeft_btn.onPress = utils.delegate.DelegateX.create(this,this.onScrollTrophy,1);
      this.trRight_btn.onPress = utils.delegate.DelegateX.create(this,this.onScrollTrophy,-1);
      this.gemLeft_btn.onPress = utils.delegate.DelegateX.create(this,this.onScrollGem,1);
      this.gemRight_btn.onPress = utils.delegate.DelegateX.create(this,this.onScrollGem,-1);
      this.trLeft_btn.onRelease = this.trLeft_btn.onReleaseOutside = utils.delegate.DelegateX.create(this,this.onStopScroll);
      this.trRight_btn.onRelease = this.trRight_btn.onReleaseOutside = utils.delegate.DelegateX.create(this,this.onStopScroll);
      this.gemLeft_btn.onRelease = this.gemLeft_btn.onReleaseOutside = utils.delegate.DelegateX.create(this,this.onStopScroll);
      this.gemRight_btn.onRelease = this.gemRight_btn.onReleaseOutside = utils.delegate.DelegateX.create(this,this.onStopScroll);
      this.msg_fmt = this.game_txt.getTextFormat();
      this.msg_fmt.font = "DefFont_bi";
      this.game_txt.setTextFormat(this.msg_fmt);
      this.game_txt.setNewTextFormat(this.msg_fmt);
      this.game_txt.embedFonts = true;
      var _loc3_ = this.score_txt.getTextFormat();
      _loc3_.font = "DefFont_bi";
      this.score_txt.setTextFormat(_loc3_);
      this.score_txt.setNewTextFormat(_loc3_);
      this.score_txt.embedFonts = true;
      _loc3_ = this.shard_txt.getTextFormat();
      _loc3_.font = "DefFont_bi";
      this.shard_txt.setTextFormat(_loc3_);
      this.shard_txt.setNewTextFormat(_loc3_);
      this.shard_txt.embedFonts = true;
      false;
      this.grid_mc.moveToNode(this.bitty_mc,this.bittyStartNode);
   }
   function createRoom(Void)
   {
      super.createRoom();
      this.grid_mc.onTracePathCompleted = utils.delegate.DelegateX.create(this,this.fillRoom);
      this.grid_mc.startTracePaths([this.bittyStartNode]);
      this.podium_mc.swapDepths(this.FG_DEPTH);
   }
   function fillRoom(Void)
   {
      this._parent.checkLoadAllRoom();
   }
   function setLayout(id)
   {
      if(this.sLayout == id.toString())
      {
         return undefined;
      }
      var _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(this.arrLayout[id],"url","");
      this.strLayoutUrl = utils.storages.CStaticStorage.getData("PATH_LAYOUT") + _loc3_;
      this.sLayout = id.toString();
      this.loadLayout();
   }
   function getLayout()
   {
      return this.sLayout;
   }
   function loadLayout(Void)
   {
      if(this.layout_mc == undefined)
      {
         this.layout_mc = this.createEmptyMovieClip("layout_mc",this.LAYOUT_DEPTH);
      }
      if(this.layout_mc.container_mc == undefined)
      {
         this.layout_mc.createEmptyMovieClip("container_mc",100);
      }
      else
      {
         this.layout_mc.container_mc.unloadMovie();
      }
      this.layout_mc.container_mc.loadMovie(this.strLayoutUrl);
   }
   function initDoors(Void)
   {
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(this.xmlDoors,"door",true);
      var _loc3_ = 0;
      var _loc2_;
      var _loc5_;
      var _loc7_;
      var _loc6_;
      while(_loc3_ < _loc4_.length)
      {
         _loc2_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc4_[_loc3_],"id",0);
         _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_[_loc3_],"name","");
         _loc7_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc4_[_loc3_],"x",0);
         _loc6_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc4_[_loc3_],"y",0);
         if(_loc5_ == "enter")
         {
            this.bittyStartNode = {x:_loc7_,y:_loc6_};
         }
         if(this["door" + _loc2_ + "_mc"] != undefined)
         {
            this["door" + _loc2_ + "_mc"].name = _loc5_;
            this["door" + _loc2_ + "_mc"].node = {x:_loc7_,y:_loc6_};
            this["door" + _loc2_ + "_mc"].swapDepths(this.WALL_DEPTH + _loc2_);
            this["door" + _loc2_ + "_mc"]._btn.addHint(this.message_cl.getMsgById("crib_living"));
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function initTrophies(Void)
   {
      this.move_bln = false;
      this.moveTime_num = null;
      var _loc3_ = 0;
      while(_loc3_ < 100)
      {
         this.trophies_mc["trophy_" + _loc3_.toString() + "_mc"].removeMovieClip();
         _loc3_ = _loc3_ + 1;
      }
      this.trophy_arr.splice(0);
      var _loc19_ = !(utils.storages.CStaticStorage.getData("IS_VIEWER") || this.sType == "crib_chat") ? this.user_cls.getData() : this.xmlProfile;
      var _loc18_ = utils.xml.CXMLUtils.findChildByName(_loc19_,"trophies",true);
      var _loc9_ = utils.xml.CXMLUtils.findChildrenByName(_loc18_,"trophy",true);
      var _loc17_ = _loc9_.length;
      _loc3_ = 0;
      var _loc5_;
      var _loc14_;
      var _loc4_;
      var _loc8_;
      var _loc6_;
      var _loc7_;
      var _loc2_;
      var _loc12_;
      while(_loc3_ < _loc17_)
      {
         _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(_loc9_[_loc3_],"id","");
         _loc14_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc9_[_loc3_],"points",0);
         _loc4_ = this._DataMng.getTrophyData(_loc5_);
         _loc8_ = this._DataMng.getGameData(_loc4_.gameid);
         _loc6_ = 50 * _loc3_;
         _loc7_ = _loc3_ % 2 != 0 ? 60 : 0;
         _loc2_ = this.trophies_mc.attachMovie("trophy_mc","trophy_" + _loc3_.toString() + "_mc",_loc3_,{_x:_loc6_,_y:_loc7_,owner_mc:this});
         _loc2_.container_mc.createEmptyMovieClip("loader_mc",1).loadMovie(String(utils.storages.CStaticStorage.getData("PATH_MISC")) + _loc4_.url);
         _loc2_.onEnterFrame = function()
         {
            if(this.container_mc.loader_mc.getBytesLoaded() >= this.container_mc.loader_mc.getBytesTotal() && this.container_mc._width > 0)
            {
               this.container_mc.loader_mc._x = (- this.container_mc.loader_mc._width) * 0.5;
               this.container_mc.loader_mc._y = - this.container_mc.loader_mc._height;
               delete this.onEnterFrame;
            }
         };
         _loc12_ = this.message_cl.getMsgById("game_" + _loc8_.id);
         _loc2_.onRollOver = utils.delegate.DelegateX.create(this,this.onSelectTrophy,{url:String(utils.storages.CStaticStorage.getData("PATH_MISC")) + _loc4_.url,msg:_loc12_,points:_loc14_,has_shard:this.isShardGame_arr[String(Number(_loc5_) + 1)].has_shard});
         _loc2_.onRollOut = utils.delegate.DelegateX.create(this,this.removeTrophyLoaderCont);
         _loc2_.onPress = utils.delegate.DelegateX.create(this,this.removeTrophyLoaderCont);
         _loc2_.onRelease = utils.delegate.DelegateX.create(this,this.removeTrophyLoaderCont);
         _loc2_.onReleaseOutside = utils.delegate.DelegateX.create(this,this.removeTrophyLoaderCont);
         this.trophy_arr.push(_loc2_);
         _loc3_ = _loc3_ + 1;
      }
      this.trophies_mc.min_x = this.trophies_mc._x;
      this.trophies_mc.max_x = 720;
   }
   function gameIsShard(Void)
   {
      var _loc11_ = !(utils.storages.CStaticStorage.getData("IS_VIEWER") || this.sType == "crib_chat") ? this.user_cls.getData() : this.xmlProfile;
      this.isShardGame_arr = new Array();
      var _loc10_ = utils.xml.CXMLUtils.findChildByName(_loc11_,"zones",true);
      var _loc9_ = utils.xml.CXMLUtils.findChildrenByName(_loc10_,"zone",true);
      var _loc4_ = 0;
      var _loc8_;
      var _loc3_;
      var _loc6_;
      var _loc2_;
      while(_loc4_ < _loc9_.length)
      {
         _loc8_ = utils.xml.CXMLUtils.findChildByName(_loc9_[_loc4_],"gem",true);
         _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc8_,"shard",true);
         _loc6_ = _loc3_.length;
         _loc2_ = 0;
         while(_loc2_ < _loc6_)
         {
            this.isShardGame_arr[_loc3_[_loc2_].attributes.game] = {has_shard:_loc3_[_loc2_].attributes.has_shard,score:_loc3_[_loc2_].attributes.score};
            _loc2_ = _loc2_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   function initGems(Void)
   {
      this.gemCity_mc.gotoAndStop(1);
      this.gemLava_mc.gotoAndStop(1);
      this.gemSpace_mc.gotoAndStop(1);
      this.gemWater_mc.gotoAndStop(1);
      this.gemIsland_mc.gotoAndStop(1);
      this.gemNight_mc.gotoAndStop(1);
      this.gemDay_mc.gotoAndStop(1);
      this.gemWhite_mc.gotoAndStop(1);
      this.gemRealm_mc.gotoAndStop(1);
      var _loc11_;
      var _loc4_;
      var _loc2_;
      var _loc6_;
      var _loc3_;
      var _loc7_;
      var _loc8_;
      var _loc5_;
      var _loc9_;
      var _loc10_;
      if(utils.storages.CStaticStorage.getData("IS_VIEWER") || this.sType == "crib_chat")
      {
         _loc11_ = utils.xml.CXMLUtils.findChildByName(this.xmlProfile,"zones",true);
         _loc4_ = utils.xml.CXMLUtils.findChildrenByName(_loc11_,"zone",true);
         _loc2_ = 0;
         while(_loc2_ < _loc4_.length)
         {
            _loc6_ = utils.xml.CXMLUtils.findChildByName(_loc4_[_loc2_],"gem",true);
            _loc3_ = 1;
            if(_loc6_ == null || _loc6_ == "")
            {
               _loc3_ = Number(_loc4_[_loc2_].attributes.cnt) + 1;
            }
            else
            {
               _loc7_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_,"shard",true);
               _loc8_ = _loc7_.length;
               _loc5_ = 0;
               while(_loc5_ < _loc8_)
               {
                  if(_loc7_[_loc5_].attributes.has_shard == "1")
                  {
                     _loc3_ = _loc3_ + 1;
                  }
                  _loc5_ = _loc5_ + 1;
               }
            }
            if(_loc4_[_loc2_].attributes.id == "city")
            {
               this.gemCity_mc.gotoAndStop(_loc3_);
            }
            else if(_loc4_[_loc2_].attributes.id == "lava")
            {
               this.gemLava_mc.gotoAndStop(_loc3_);
            }
            else if(_loc4_[_loc2_].attributes.id == "space")
            {
               this.gemSpace_mc.gotoAndStop(_loc3_);
            }
            else if(_loc4_[_loc2_].attributes.id == "underwater")
            {
               this.gemWater_mc.gotoAndStop(_loc3_);
            }
            else if(_loc4_[_loc2_].attributes.id == "island")
            {
               this.gemIsland_mc.gotoAndStop(_loc3_);
            }
            else if(_loc4_[_loc2_].attributes.id == "night")
            {
               this.gemNight_mc.gotoAndStop(_loc3_);
            }
            else if(_loc4_[_loc2_].attributes.id == "day")
            {
               this.gemDay_mc.gotoAndStop(_loc3_);
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc9_ = utils.xml.CXMLUtils.findChildByName(this.xmlProfile,"artefacts",true);
         _loc10_ = utils.xml.CXMLUtils.findChildrenByName(_loc9_,"gem",true);
         this.initAtrefactsGem(_loc10_);
         return undefined;
      }
      this.gemCity_mc.gotoAndStop(this.user_cls.getShardCount("city") + 1);
      this.gemLava_mc.gotoAndStop(this.user_cls.getShardCount("lava") + 1);
      this.gemSpace_mc.gotoAndStop(this.user_cls.getShardCount("space") + 1);
      this.gemWater_mc.gotoAndStop(this.user_cls.getShardCount("underwater") + 1);
      this.gemIsland_mc.gotoAndStop(this.user_cls.getShardCount("island") + 1);
      this.gemNight_mc.gotoAndStop(this.user_cls.getShardCount("night") + 1);
      this.gemDay_mc.gotoAndStop(this.user_cls.getShardCount("day") + 1);
      this.initAtrefactsGem(this.user_cls.getArtefact("gem"));
   }
   function initAtrefactsGem(__arr)
   {
      var _loc3_ = __arr.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         switch(__arr[_loc2_].attributes.id)
         {
            case "white_gem":
               this.gemWhite_mc.gotoAndStop(2);
               break;
            case "realm_gem":
               this.gemRealm_mc.gotoAndStop(2);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function setVisible(blnFlag)
   {
      super.setVisible(blnFlag);
      this.gameIsShard();
      this.initGems();
      this.initTrophies();
      if(blnFlag)
      {
         this.grid_mc.setNodeBusy(this.bitty_mc.node);
      }
      this._visible = blnFlag;
   }
   function openDoor(door_name)
   {
      super.openDoor(door_name);
      if(door_name == undefined)
      {
         return undefined;
      }
      var _loc0_;
      if((_loc0_ = door_name) === "enter")
      {
         this._parent.showRoom("mcLivingRoom");
         this.bitty_mc.stopWalking();
         this.bitty_mc.rotateTo("stop");
         this.grid_mc.setNodeFree(this.bitty_mc.node);
      }
   }
   function onSelectTrophy(__obj)
   {
      this.toolBar_mc.showMessage(__obj.msg,3);
      this.shard_txt.text = "";
      this.game_txt.setTextFormat(this.msg_fmt);
      this.game_txt.setNewTextFormat(this.msg_fmt);
      this.game_txt.text = __obj.msg;
      this.game_txt._y = 233;
      this.score_txt._y = 254;
      this.shard_txt._y = 271;
      var _loc3_ = this.game_txt.getTextFormat();
      var _loc2_ = _loc3_.size;
      while(_loc2_ >= 8)
      {
         if(this.game_txt.textWidth <= this.game_txt._width - 4)
         {
            break;
         }
         _loc3_.size--;
         this.game_txt.setTextFormat(_loc3_);
         _loc2_ = _loc2_ - 1;
      }
      var _loc6_;
      var _loc5_;
      if(__obj.points > 0)
      {
         _loc6_ = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
         _loc5_ = this.message_cl.getMsgById("crib_trophy_hs") + ": ";
         this.score_txt.text = _loc5_ + _loc6_.Format.triadFormatter(__obj.points);
         if(__obj.has_shard == 1)
         {
            this.shard_txt.text = this.message_cl.getMsgById("crib_trophy_se");
         }
         else
         {
            this.score_txt._y = 264;
         }
         this.game_txt._y = this.score_txt._y - this.game_txt.textHeight;
      }
      else
      {
         this.game_txt._y = 258 - this.game_txt._height / 2;
         if(__obj.has_shard == 1)
         {
            this.shard_txt.text = this.message_cl.getMsgById("crib_trophy_se");
            this.shard_txt._y = 264;
            this.game_txt._y = this.shard_txt._y - this.game_txt.textHeight;
         }
         this.score_txt.text = "";
      }
      var container_mc = this.loader_mc.createEmptyMovieClip("container_mc",1);
      this.loader_mc._visible = false;
      container_mc.loadMovie(__obj.url);
      this.loader_mc.onEnterFrame = function()
      {
         if(this.container_mc.getBytesLoaded() >= this.container_mc.getBytesTotal() && this.container_mc._width > 0)
         {
            this.owner.onTrophyLoaded();
            delete this.onEnterFrame;
         }
      };
   }
   function onTrophyLoaded(Void)
   {
      this.loader_mc.container_mc.gotoAndStop("large");
      this.loader_mc._x = this.podium_mc._width / 2 - this.loader_mc._width / 2 + 3;
      this.loader_mc._visible = true;
   }
   function removeTrophyLoaderCont(Void)
   {
      this.game_txt.text = "";
      this.score_txt.text = "";
      this.shard_txt.text = "";
      this.toolBar_mc.showMessage("");
      this.loader_mc.container_mc.removeMovieClip();
   }
   function clearRoom(Void)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.trophy_arr.length)
      {
         this.trophy_arr[_loc2_].removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
   }
   function clickOnGrid(__crd)
   {
      super.clickOnGrid(__crd);
   }
   function onScrollTrophy(__num)
   {
      if(this.move_bln)
      {
         return undefined;
      }
      this.move_bln = true;
      this.moveContainer(__num,this.trophies_mc);
   }
   function onScrollGem(__num)
   {
      if(this.move_bln)
      {
         return undefined;
      }
      this.move_bln = true;
      this.moveContainer(__num,this.gems_mc);
   }
   function moveContainer(__num, __mc)
   {
      var _loc4_ = __num * 10;
      var _loc5_ = __mc._width - __mc.max_x;
      if(!this.move_bln || _loc5_ < 0 || __mc._x + _loc4_ > __mc.min_x || __mc._x + _loc4_ < - _loc5_)
      {
         _global.clearTimeout(this.moveTime_num);
         this.moveTime_num = null;
         this.move_bln = false;
         return undefined;
      }
      __mc._x += _loc4_;
      this.moveTime_num = _global.setTimeout(this,"moveContainer",50,__num,__mc);
   }
   function onStopScroll(Void)
   {
      this.root.cteateTempFocus();
      this.move_bln = false;
      _global.clearTimeout(this.moveTime_num);
      this.moveTime_num = null;
   }
}
