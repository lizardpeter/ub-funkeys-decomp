class user.CUserStatistics
{
   function CUserStatistics(__xml, __owner)
   {
      this.user_cls = __owner;
      this.owner_mc = this.user_cls.owner;
      this.xStats = utils.xml.CXMLUtils.findChildByName(__xml, "statistics", true);
      if(this.xStats == null)
      {
         this.xStats = this.addNewNode(__xml, "statistics");
         this.xStats.attributes.sessions = 0;
         this.xStats.attributes.days = 0;
         this.xStats.attributes.minutes = 0;
         this.xStats.attributes.date = this.user_cls.sToday;
      }
   }
   function addNewNode(__xml, __name) /*: 4 3 2 */
   {
      var _loc1_ = new XML("<" + __name + "/>").firstChild;
      __xml.appendChild(_loc1_);
      return _loc1_;
   }
   function updatePlayTimer(Void)
   {
      var _loc2_ = this.xStats.attributes.minutes == null ? 1 : parseInt(this.xStats.attributes.minutes) + 1;
      this.xStats.attributes.minutes = _loc2_;
      return _loc2_;
   }
   function startSession(Void)
   {
      var _loc2_ = parseInt(this.xStats.attributes.sessions);
      _loc2_ = isNaN(_loc2_) ? 0 : _loc2_;
      this.xStats.attributes.sessions = _loc2_ + 1;
      if(this.xStats.attributes.date != this.user_cls.sToday)
      {
         _loc3_ = parseInt(this.xStats.attributes.days);
         _loc3_ = isNaN(_loc3_) ? 0 : _loc3_;
         this.xStats.attributes.days = _loc3_ + 1;
         this.xStats.attributes.date = this.user_cls.sToday;
      }
      var _loc4_ = this.xStats.attributes.minutes == null ? 0 : parseInt(this.xStats.attributes.minutes);
      return _loc4_;
   }
   function updateFunkeyStats(oBittyByte) /*: 8 2 */
   {
      var _loc3_ = this.getStats("funkey", {id: oBittyByte.id});
      if(_loc3_ == null)
      {
         this.addStats("funkey", {id: oBittyByte.id, count: 1, t: this.user_cls.getTimeAsString(new Date())});
      }
      else
      {
         this.updateStats("funkey", {id: oBittyByte.id, count: parseInt(_loc3_.attributes.count) + 1});
      }
      var _loc4_ = this.getStats("series", {id: oBittyByte.series});
      if(_loc4_ == null)
      {
         this.addStats("series", {id: oBittyByte.series});
      }
   }
   function addStats(__index, __attr) /*: 7 6 2 */
   {
      if(__index == null || __index == "")
      {
         return;
      }
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(this.xStats, __index + "s", true);
      if(_loc5_ == null)
      {
         _loc5_ = this.addNewNode(this.xStats, __index + "s");
      }
      var _loc3_ = this.addNewNode(_loc5_, __index);
      for(var _loc4_ in __attr)
      {
         _loc3_.attributes[_loc4_] = __attr[_loc4_];
      }
      return _loc3_;
   }
   function getStats(__index, __attr) /*: 9 7 5 */
   {
      if(__index == null || __index == "")
      {
         return null;
      }
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(this.xStats, __index + "s", true);
      if(_loc6_ == null)
      {
         return null;
      }
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_, __index, true);
      if(_loc3_ == null)
      {
         return null;
      }
      var _loc8_ = new Array();
      var _loc4_ = _loc3_.length;
      for(var _loc2_ = 0; _loc2_ < _loc4_; _loc2_++)
      {
         if(_loc3_[_loc2_].attributes.id != null && _loc3_[_loc2_].attributes.id == __attr.id)
         {
            return _loc3_[_loc2_];
         }
      }
      return null;
   }
   function updateStats(__index, __attr) /*: 9 7 3 */
   {
      if(__index == null || __index == "")
      {
         return;
      }
      var _loc8_ = utils.xml.CXMLUtils.findChildByName(this.xStats, __index + "s", true);
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(_loc8_, __index, true);
      var _loc6_ = _loc4_.length;
      for(var _loc2_ = 0; _loc2_ < _loc6_; _loc2_++)
      {
         if(_loc4_[_loc2_].attributes.id == __attr.id)
         {
            for(var _loc5_ in __attr)
            {
               _loc4_[_loc2_].attributes[_loc5_] = __attr[_loc5_];
            }
         }
      }
   }
   function saveCribStats(__localy, __server, __uploaded) /*: 6 5 3 4 */
   {
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this.xStats, "crib", true);
      if(_loc2_ == null)
      {
         _loc2_ = this.addNewNode(this.xStats, "crib");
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
      var _loc2_ = this.getStats("enter_grandstand", {id: __id});
      if(_loc2_ == null)
      {
         this.addStats("enter_grandstand", {id: __id, count: 1});
      }
      else
      {
         _loc5_ = isNaN(parseInt(_loc2_.attributes.count)) ? 0 : parseInt(_loc2_.attributes.count);
         this.updateStats("enter_grandstand", {id: __id, count: _loc5_ + 1});
      }
   }
   function addPortalStats(__from, __to) /*: 9 8 7 */
   {
      var _loc2_ = this.user_cls._DataMng.getZoneData(__from).sAcronym + ":" + this.user_cls._DataMng.getZoneData(__to).sAcronym;
      var _loc3_ = this.getStats("portal", {id: _loc2_});
      if(_loc3_ == null)
      {
         this.addStats("portal", {id: _loc2_, count: 1});
      }
      else
      {
         _loc4_ = isNaN(parseInt(_loc3_.attributes.count)) ? 0 : parseInt(_loc3_.attributes.count);
         this.updateStats("portal", {id: _loc2_, count: _loc4_ + 1});
      }
   }
   function addDistractionStats(__id, __result, __obj) /*: 7 3 6 5 */
   {
      var _loc2_ = this.getStats("distraction", {id: __id});
      if(_loc2_ == null)
      {
         this.addStats("distraction", this.getDistractionObj(_loc2_, __id, __result, __obj));
      }
      else
      {
         this.updateStats("distraction", this.getDistractionObj(_loc2_, __id, __result, __obj));
      }
   }
   function getDistractionObj(__xml, __id, __result, __obj) /*: 12 1 11 8 3 */
   {
      var _loc6_ = isNaN(parseInt(__xml.attributes.won)) ? 0 : parseInt(__xml.attributes.won);
      var _loc7_ = isNaN(parseInt(__xml.attributes.lose)) ? 0 : parseInt(__xml.attributes.lose);
      var _loc10_ = isNaN(parseInt(__xml.attributes.count)) ? 0 : parseInt(__xml.attributes.count);
      var _loc4_ = {id: __id, count: ++_loc10_};
      for(var _loc5_ in __obj)
      {
         _loc2_ = isNaN(parseInt(__xml.attributes[_loc5_])) ? 0 : parseInt(__xml.attributes[_loc5_]);
         _loc4_[_loc5_] = _loc2_ + __obj[_loc5_];
      }
      if(__result != null)
      {
         _loc4_.won = __result ? _loc6_ + 1 : _loc6_;
         _loc4_.lose = !__result ? _loc7_ + 1 : _loc7_;
      }
      return _loc4_;
   }
   function addHenchmanStats(__id, __result)
   {
      var _loc2_ = this.getStats("henchman", {id: __id});
      if(_loc2_ == null)
      {
         this.addStats("henchman", {id: __id, won: __result ? 1 : 0, lose: !__result ? 1 : 0});
      }
      else
      {
         _loc5_ = isNaN(parseInt(_loc2_.attributes.won)) ? 0 : parseInt(_loc2_.attributes.won);
         _loc7_ = isNaN(parseInt(_loc2_.attributes.lose)) ? 0 : parseInt(_loc2_.attributes.lose);
         this.updateStats("henchman", {id: __id, won: __result ? _loc5_ + 1 : _loc5_, lose: !__result ? _loc7_ + 1 : _loc7_});
      }
   }
}
