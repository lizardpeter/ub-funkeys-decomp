class user.CUserTrunk
{
   function CUserTrunk(__xml, __owner)
   {
      this.user_cls = __owner;
      this.owner_mc = this.user_cls.owner;
      this.dpFamiliars = new Array();
      this.dpMoods = new Array();
      this.dpJammers = new Array();
      this.xTrunk = utils.xml.CXMLUtils.findChildByName(__xml, "trunk", true);
      if(this.xTrunk == null)
      {
         this.xTrunk = this.addNewNode(__xml, "trunk");
         this.addNewNode(this.xTrunk, "items");
         this.addNewNode(this.xTrunk, "familiars");
         this.addNewNode(this.xTrunk, "moods");
         this.addNewNode(this.xTrunk, "jammers");
      }
      this.setData(this.xTrunk);
   }
   function setData(xData)
   {
      this.dpFamiliars.removeAll();
      this.dpMoods.removeAll();
      this.dpJammers.removeAll();
      if(xData == null)
      {
         return;
      }
      var _loc5_ = xData.childNodes.length;
      for(var _loc3_ = 0; _loc3_ < _loc5_; _loc3_++)
      {
         _loc2_ = xData.childNodes[_loc3_];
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
   function parseItems(xData)
   {
      CLogger.trace("CUserTrunk::parseItems: " + xData);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(xData, "item", true);
      var _loc4_ = _loc3_.length;
      for(var _loc2_ = 0; _loc2_ < _loc4_; _loc2_++)
      {
         this.user_cls.itemsDP_cls.addItemDp(_loc3_[_loc2_]);
      }
   }
   function parseFamiliars(xData) /*: 13 12 */
   {
      CLogger.trace("CUserTrunk::parseFamiliars: " + xData);
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData, "familiar", true);
      var _loc11_ = _loc5_.length;
      for(var _loc2_ = 0; _loc2_ < _loc11_; _loc2_++)
      {
         _loc4_ = _loc5_[_loc2_].attributes.id;
         _loc6_ = _loc5_[_loc2_].attributes.time;
         _loc10_ = _loc5_[_loc2_].attributes.start;
         _loc3_ = this.user_cls._DataMng.getFamiliarData(_loc4_);
         this.dpFamiliars.addItem({label: _loc3_.name, data: {id: _loc4_, time: _loc6_, start: _loc10_, data: _loc3_}});
      }
   }
   function parseJammers(xData) /*: 15 14 */
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData, "jammer", true);
      var _loc13_ = _loc5_.length;
      for(var _loc2_ = 0; _loc2_ < _loc13_; _loc2_++)
      {
         _loc3_ = _loc5_[_loc2_].attributes.id;
         _loc6_ = parseInt(_loc5_[_loc2_].attributes.total);
         _loc7_ = parseInt(_loc5_[_loc2_].attributes.used);
         _loc4_ = this.user_cls._DataMng.getJammerData(_loc3_);
         this.dpJammers.addItem({label: _loc4_.name, data: {id: _loc3_, total: _loc6_, used: _loc7_, data: _loc4_}});
      }
   }
   function parseMoods(xData) /*: 11 10 */
   {
      var _loc8_ = utils.xml.CXMLUtils.findChildrenByName(xData, "mood", true);
      var _loc9_ = _loc8_.length;
      for(var _loc2_ = 0; _loc2_ < _loc9_; _loc2_++)
      {
         _loc4_ = _loc8_[_loc2_].attributes.id;
         _loc3_ = this.user_cls._DataMng.getMoodData(_loc4_);
         this.dpMoods.addItem({label: _loc3_.name, data: {id: _loc4_, data: _loc3_}});
      }
   }
   function activateFamiliar(oFamiliar)
   {
      CLogger.trace("CUserTrunk::activateFamiliar: " + oFamiliar.label);
   }
   function activateMood(oMood)
   {
      CLogger.trace("CUserTrunk::activateMood: " + oMood.label);
   }
   function activateJammer(oJammer)
   {
      CLogger.trace("CUserTrunk::activateJammer: " + oJammer.label);
   }
   function addNewNode(__xml, __name) /*: 4 3 2 */
   {
      var _loc1_ = new XML("<" + __name + "/>").firstChild;
      __xml.appendChild(_loc1_);
      return _loc1_;
   }
}
