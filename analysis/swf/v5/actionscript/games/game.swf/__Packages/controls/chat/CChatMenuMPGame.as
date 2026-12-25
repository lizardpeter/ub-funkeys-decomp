class controls.chat.CChatMenuMPGame extends MovieClip
{
   var bg_mc;
   var botLine_mc;
   var data_xml;
   var height_num;
   var lineByKey_arr;
   var phrasesKey_arr;
   var phrases_arr;
   var select_mc;
   var space_num;
   function CChatMenuMPGame()
   {
      super();
      mx.events.EventDispatcher.initialize(this);
   }
   function parseXML(__xml, __maxW)
   {
      this.data_xml = __xml;
      this.phrases_arr = new Array();
      this.phrasesKey_arr = new Array();
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(this.data_xml,"phrase",true);
      var _loc5_ = _loc4_.length;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < _loc5_)
      {
         _loc2_ = _loc4_[_loc3_];
         this.phrases_arr[_loc2_.attributes.id] = _loc2_;
         this.phrasesKey_arr[_loc2_.attributes.key] = _loc2_;
         _loc3_ = _loc3_ + 1;
      }
      this.init();
   }
   function init(Void)
   {
      this.lineByKey_arr = new Array();
      this.select_mc = this.attachMovie("select_mc","select_mc",1,{_visible:false,_x:1,_width:this.bg_mc.center_mc._width - 1});
      this.space_num = 3;
      this.height_num = 0;
      var _loc3_ = this.phrases_arr.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.createMenuItem(_loc2_);
         _loc2_ = _loc2_ + 1;
      }
      this.bg_mc.center_mc._height = this.height_num;
      this.bg_mc.bot_mc._y = this.bg_mc.center_mc._y + this.bg_mc.center_mc._height;
      this.botLine_mc._y = this.bg_mc._height - 15;
   }
   function createMenuItem(__i)
   {
      var _loc5_ = this[(__i - 1).toString() + "txt"];
      var _loc6_ = __i - 1 >= 0 ? _loc5_._y + _loc5_._height - this.space_num : 14;
      var _loc4_ = this.createTextField(__i.toString() + "txt",__i + 10,5,_loc6_,this.bg_mc.center_mc._width - 10,10);
      var _loc2_ = this.phrases_arr[__i];
      this.lineByKey_arr[_loc2_.attributes.key] = _loc4_;
      this.setDefTextFormat(_loc4_,_loc2_.attributes.txt.toUpperCase(),_loc2_.attributes.key);
      this.height_num += _loc4_._height - this.space_num;
   }
   function setDefTextFormat(__txt, __str, __key)
   {
      __txt.selectable = false;
      __txt.autoSize = true;
      __txt.wordWrap = true;
      __txt.multiline = true;
      var _loc2_ = __txt.getTextFormat();
      _loc2_.font = "DefFont_b";
      _loc2_.size = 12;
      _loc2_.leading = -1;
      __txt.setTextFormat(_loc2_);
      __txt.setNewTextFormat(_loc2_);
      __txt.embedFonts = true;
      __txt.html = true;
      __txt.htmlText = "<font face=\'DefFont_b\' color=\'#FFFFFF\'>" + __key + ": </font><font face=\'DefFont_b\'>" + __str + "</font>";
      if(__txt.maxscroll == 1)
      {
         __txt.wordWrap = false;
         __txt.multiline = false;
      }
   }
   function onSelectLine(__key)
   {
      var _loc2_ = this.lineByKey_arr[__key];
      this.select_mc._y = _loc2_._y + _loc2_._height - _loc2_.textHeight - this.space_num / 2;
      this.select_mc._height = _loc2_.textHeight;
      this.select_mc._visible = true;
   }
}
