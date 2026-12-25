class user.CUserStatistics
{
   var owner_mc;
   var user_cls;
   var xStats;
   function CUserStatistics(__xml, __owner)
   {
      this.user_cls = __owner;
      this.owner_mc = this.user_cls.owner;
      this.xStats = utils.xml.CXMLUtils.findChildByName(__xml,"statistics",true);
      if(this.xStats == null)
      {
         this.xStats = this.addNewNode(__xml,"statistics");
         this.xStats.attributes.sessions = 0;
         this.xStats.attributes.days = 0;
         this.xStats.attributes.minutes = 0;
         this.xStats.attributes.date = this.user_cls.sToday;
      }
   }
   function addNewNode(__xml, __name)
   {
      var _loc1_ = new XML("<" + __name + "/>").firstChild;
      __xml.appendChild(_loc1_);
      return _loc1_;
   }
   function updatePlayTimer(Void)
   {
      var _loc2_ = this.xStats.attributes.minutes != null ? parseInt(this.xStats.attributes.minutes) + 1 : 1;
      this.xStats.attributes.minutes = _loc2_;
      return _loc2_;
   }
   function startSession(Void)
   {
      var _loc2_ = parseInt(this.xStats.attributes.sessions);
      _loc2_ = !isNaN(_loc2_) ? _loc2_ : 0;
      this.xStats.attributes.sessions = _loc2_ + 1;
      var _loc3_;
      if(this.xStats.attributes.date != this.user_cls.sToday)
      {
         _loc3_ = parseInt(this.xStats.attributes.days);
         _loc3_ = !isNaN(_loc3_) ? _loc3_ : 0;
         this.xStats.attributes.days = _loc3_ + 1;
         this.xStats.attributes.date = this.user_cls.sToday;
      }
      var _loc4_ = this.xStats.attributes.minutes != null ? parseInt(this.xStats.attributes.minutes) : 0;
      return _loc4_;
   }
   function updateFunkeyStats(oBittyByte)
   {
      var _loc3_ = this.getStats("funkey",{id:oBittyByte.id});
      if(_loc3_ == null)
      {
         this.addStats("funkey",{id:oBittyByte.id,count:1,t:this.user_cls.getTimeAsString(new Date())});
      }
      else
      {
         this.updateStats("funkey",{id:oBittyByte.id,count:parseInt(_loc3_.attributes.count) + 1});
      }
      var _loc4_ = this.getStats("series",{id:oBittyByte.series});
      if(_loc4_ == null)
      {
         this.addStats("series",{id:oBittyByte.series});
      }
   }
   function addStats(__index, __attr)
   {
      if(__index == null || __index == "")
      {
         return undefined;
      }
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(this.xStats,__index + "s",true);
      if(_loc5_ == null)
      {
         _loc5_ = this.addNewNode(this.xStats,__index + "s");
      }
      var _loc3_ = this.addNewNode(_loc5_,__index);
      for(var _loc4_ in __attr)
      {
         _loc3_.attributes[_loc4_] = __attr[_loc4_];
      }
      return _loc3_;
   }
   function getStats(__index, __attr)
   {
      if(__index == null || __index == "")
      {
         return null;
      }
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(this.xStats,__index + "s",true);
      if(_loc6_ == null)
      {
         return null;
      }
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_,__index,true);
      if(_loc3_ == null)
      {
         return null;
      }
      var _loc8_ = new Array();
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(_loc3_[_loc2_].attributes.id != null && _loc3_[_loc2_].attributes.id == __attr.id)
         {
            return _loc3_[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function updateStats(__index, __attr)
   {
      if(__index == null || __index == "")
      {
         return undefined;
      }
      var _loc8_ = utils.xml.CXMLUtils.findChildByName(this.xStats,__index + "s",true);
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(_loc8_,__index,true);
      var _loc6_ = _loc4_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc6_)
      {
         if(_loc4_[_loc2_].attributes.id == __attr.id)
         {
            for(var _loc5_ in __attr)
            {
               _loc4_[_loc2_].attributes[_loc5_] = __attr[_loc5_];
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function saveCribStats(__localy, __server, __uploaded)
   {
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this.xStats,"crib",true);
      if(_loc2_ == null)
      {
         _loc2_ = this.addNewNode(this.xStats,"crib");
         _loc2_.attributes.localy = 0;
         _loc2_.attributes.server = 0;
         _loc2_.attributes.uploaded = 0;
      }
      if(__localy != null && __localy > 0)
      {
         _loc2_.attributes.localy = parseInt(_loc2_.attributes.localy) + __localy;
      }
      if(__server != null && __server > 0)
      {
         _loc2_.attributes.server = parseInt(_loc2_.attributes.server) + __server;
      }
      if(__uploaded != null && __uploaded > 0)
      {
         _loc2_.attributes.uploaded = parseInt(_loc2_.attributes.uploaded) + __uploaded;
      }
   }
   function enterGrandstands(__id)
   {
      var _loc2_ = this.getStats("enter_grandstand",{id:__id});
      var _loc5_;
      if(_loc2_ == null)
      {
         this.addStats("enter_grandstand",{id:__id,count:1});
      }
      else
      {
         _loc5_ = !isNaN(parseInt(_loc2_.attributes.count)) ? parseInt(_loc2_.attributes.count) : 0;
         this.updateStats("enter_grandstand",{id:__id,count:_loc5_ + 1});
      }
   }
   function addPortalStats(__from, __to)
   {
      var _loc2_ = this.user_cls._DataMng.getZoneData(__from).sAcronym + ":" + this.user_cls._DataMng.getZoneData(__to).sAcronym;
      var _loc3_ = this.getStats("portal",{id:_loc2_});
      var _loc4_;
      if(_loc3_ == null)
      {
         this.addStats("portal",{id:_loc2_,count:1});
      }
      else
      {
         _loc4_ = !isNaN(parseInt(_loc3_.attributes.count)) ? parseInt(_loc3_.attributes.count) : 0;
         this.updateStats("portal",{id:_loc2_,count:_loc4_ + 1});
      }
   }
   function addDistractionStats(__id, __result, __obj)
   {
      var _loc2_ = this.getStats("distraction",{id:__id});
      if(_loc2_ == null)
      {
         this.addStats("distraction",this.getDistractionObj(_loc2_,__id,__result,__obj));
      }
      else
      {
         this.updateStats("distraction",this.getDistractionObj(_loc2_,__id,__result,__obj));
      }
   }
   function getDistractionObj(__xml, __id, __result, __obj)
   {
      var _loc6_ = !isNaN(parseInt(__xml.attributes.won)) ? parseInt(__xml.attributes.won) : 0;
      var _loc7_ = !isNaN(parseInt(__xml.attributes.lose)) ? parseInt(__xml.attributes.lose) : 0;
      var _loc10_ = !isNaN(parseInt(__xml.attributes.count)) ? parseInt(__xml.attributes.count) : 0;
      var _loc4_ = {id:__id,count:_loc10_ = _loc10_ + 1};
      var _loc2_;
      for(var _loc5_ in __obj)
      {
         _loc2_ = !isNaN(parseInt(__xml.attributes[_loc5_])) ? parseInt(__xml.attributes[_loc5_]) : 0;
         _loc4_[_loc5_] = _loc2_ + __obj[_loc5_];
      }
      if(__result != null)
      {
         _loc4_.won = !__result ? _loc6_ : _loc6_ + 1;
         _loc4_.lose = __result ? _loc7_ : _loc7_ + 1;
      }
      return _loc4_;
   }
   function addHenchmanStats(__id, __result)
   {
      var _loc2_ = this.getStats("henchman",{id:__id});
      var _loc5_;
      var _loc7_;
      if(_loc2_ == null)
      {
         this.addStats("henchman",{id:__id,won:(!__result ? 0 : 1),lose:(__result ? 0 : 1)});
      }
      else
      {
         _loc5_ = !isNaN(parseInt(_loc2_.attributes.won)) ? parseInt(_loc2_.attributes.won) : 0;
         _loc7_ = !isNaN(parseInt(_loc2_.attributes.lose)) ? parseInt(_loc2_.attributes.lose) : 0;
         this.updateStats("henchman",{id:__id,won:(!__result ? _loc5_ : _loc5_ + 1),lose:(__result ? _loc7_ : _loc7_ + 1)});
      }
   }
}
