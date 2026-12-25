class controls.popup.saveCrib.CSaveCribPopUp extends CPopup
{
   var _parent;
   var comm_cls;
   var crib_arr;
   var crib_cnt;
   var crib_cur;
   var owner;
   var root;
   var sel_0_mc;
   var user_cls;
   function CSaveCribPopUp()
   {
      super();
      _global.setTimeout(this,"initControls",100);
   }
   function init(Void)
   {
      super.init();
      this.user_cls = this.root.User;
      this.comm_cls = this.root.Comm;
      this.crib_arr = this.user_cls.getSaveCribs();
      this.crib_cnt = this.crib_arr.length;
      this.crib_cur = null;
   }
   function initControls(Void)
   {
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < this.crib_cnt)
      {
         _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(this.crib_arr[_loc2_],"name","empty");
         this["crib_" + _loc2_.toString() + "_txt"].text = _loc4_;
         _loc3_ = this["crib_" + _loc2_.toString() + "_txt"];
         _loc3_.selectable = false;
         _loc3_.restrict = "A-Za-z0-9";
         _loc3_.maxChars = 30;
         this["sel_" + _loc2_.toString() + "_mc"]._btn.onRelease = this.onPressSelBtn;
         _loc2_ = _loc2_ + 1;
      }
      this.selectedCrib(this.sel_0_mc);
   }
   function onPressSelBtn(Void)
   {
      this._parent._parent.selectedCrib(this._parent);
   }
   function selectedCrib(__mc)
   {
      this.crib_cur = Number(__mc._name.split("_")[1]);
      var _loc2_ = 0;
      while(_loc2_ < this.crib_cnt)
      {
         this["sel_" + _loc2_.toString() + "_mc"].gotoAndStop(1);
         this["crib_" + _loc2_.toString() + "_txt"].selectable = false;
         _loc2_ = _loc2_ + 1;
      }
      __mc.gotoAndStop("sel");
      var _loc3_ = this["crib_" + this.crib_cur.toString() + "_txt"];
      var _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(this.crib_arr[this.crib_cur],"name","empty");
      if(_loc4_.toUpperCase() == "EMPTY")
      {
         _loc3_.selectable = true;
         Selection.setFocus(_loc3_);
      }
   }
   function clickOnOK(Void)
   {
      var _loc4_ = this["crib_" + this.crib_cur.toString() + "_txt"];
      if(!this.root.Format.checkNaughty(_loc4_))
      {
         return undefined;
      }
      var _loc2_ = _loc4_.text;
      if(_loc2_.toUpperCase() == "EMPTY" || _loc2_ == "")
      {
         this.owner.openPopup("small","Please Enter Another Name!",5);
         return undefined;
      }
      var _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(this.crib_arr[this.crib_cur],"name","empty");
      if(_loc3_.toUpperCase() == "EMPTY")
      {
         this.saveCribNew(_loc2_,1,this.crib_cur);
      }
      else
      {
         this.saveCrib(_loc3_,0);
      }
   }
   function saveCribNew(__name, __reg, __crib_cur)
   {
      this.comm_cls.sendSaveCrib(__name,this.generateCribXml(__name),__reg,__crib_cur);
      super.clickOnOK();
   }
   function saveCrib(__name, __reg)
   {
      this.comm_cls.sendSaveCrib(__name,this.generateCribXml(__name),__reg);
      super.clickOnOK();
   }
   function correctSaveCrib(__name)
   {
      this.user_cls.setSaveCrib(__name,this.crib_cur);
   }
   function onSaveCrib(__name)
   {
   }
   function generateCribXml(__name)
   {
      this.user_cls.forceSaveProfile();
      var _loc2_ = this.user_cls.getData();
      var _loc3_ = this.user_cls.getCrib();
      var _loc6_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"name","");
      var _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"balance","");
      var _loc4_ = new XML("<profile crib_name=\"" + __name + "\" name=\"" + _loc6_ + "\" balance=\"" + _loc5_ + "\">" + _loc3_.toString() + "</profile>");
      return _loc4_;
   }
}
