class controls.chat.CChatMenu extends MovieClip
{
   var bg_mc;
   var bot_btn;
   var container_mc;
   var data_xml;
   var endY_num;
   var id;
   var list_mc;
   var maxWidth_num;
   var moveTime_num;
   var move_bln;
   var onEnterFrame;
   var owner_mc;
   var phraseMcDepths_num;
   var phrases_arr;
   var scrollPos_num;
   var scrollStepBtn_num;
   var scrollStep_num;
   var selectBtnDepths_num;
   var select_arr;
   var select_mc;
   var spaceBot_num;
   var spaceTop_num;
   var startY_num;
   var top_btn;
   var window_mc;
   function CChatMenu()
   {
      super();
      this._visible = false;
      this.move_bln = false;
      this.phraseMcDepths_num = 100;
      this.selectBtnDepths_num = 10;
      this.spaceTop_num = 5;
      this.spaceBot_num = 3;
      this.scrollPos_num = 0;
      this.scrollStep_num = 0;
      this.scrollStepBtn_num = 0;
      this.select_arr = new Array({sB:5361338,sM:5361338},{sB:14119554,sM:14119554},{sB:7583054,sM:7583054});
      this.owner_mc = CChatMng(this._parent);
   }
   function parseXML(__xml, __maxW)
   {
      this.data_xml = __xml;
      this.maxWidth_num = __maxW;
      this.phrases_arr = new Array();
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(this.data_xml,"phrase",true);
      var _loc5_ = _loc4_.length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc5_)
      {
         _loc3_ = _loc4_[_loc2_];
         this.phrases_arr[_loc3_.attributes.id] = _loc3_;
         _loc2_ = _loc2_ + 1;
      }
      this.init();
   }
   function init(Void)
   {
      if(this.maxWidth_num > 250 && this.id != 0)
      {
         this._x -= this.maxWidth_num - 250 + 10;
      }
      this.createEmptyMovieClip("window_mc",0).createEmptyMovieClip("container_mc",0).loadMovie(String(utils.storages.CStaticStorage.getData("PATH_MISC")) + "chat_menu_bg.swf");
      this.bg_mc = this.attachMovie("chatMenuBg_" + this.id.toString() + "_mc","bg_mc",1);
      this.top_btn = Button(this.attachMovie("topMenu_btn","top_btn",2));
      this.bot_btn = Button(this.attachMovie("botMenu_btn","bot_btn",3));
      this.list_mc = this.createEmptyMovieClip("list_mc",4);
      this.list_mc._y = this.top_btn._y + this.top_btn._height;
      this.select_mc = this.list_mc.attachMovie("select_mc","select_mc",1,{_visible:false});
      this.setColor(this.select_mc,this.select_arr[this.id].sM);
      var _loc6_ = this.phrases_arr.length;
      var _loc3_ = 0;
      while(_loc3_ < _loc6_)
      {
         this.createMenuItem(_loc3_);
         _loc3_ = _loc3_ + 1;
      }
      var _loc4_ = 0;
      _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.phrases_arr.length)
      {
         _loc2_ = this.list_mc["select_" + _loc3_.toString() + "_btn"];
         if(_loc2_ == null)
         {
            break;
         }
         _loc2_._width = this.bg_mc._width - 4;
         _loc2_._x = 2;
         if(_loc3_ < 4)
         {
            _loc4_ = _loc2_._y + _loc2_._height;
         }
         _loc3_ = _loc3_ + 1;
      }
      if(this.scrollStepBtn_num == 0)
      {
         this.scrollStepBtn_num = 18.05;
      }
      if(this.scrollStep_num == 0)
      {
         this.scrollStep_num = 21.05;
      }
      _loc4_ = this.scrollStepBtn_num * (this.getMaxScroll() >= 4 ? 4 : this.getMaxScroll()) + this.spaceBot_num;
      this.top_btn._width = this.bg_mc._width;
      this.bot_btn._width = this.bg_mc._width;
      this.bot_btn._y = this.top_btn._height + _loc4_;
      this.bg_mc._height = this.bot_btn._y + this.bot_btn._height;
      this.list_mc.setMask(this.createMask(1,this.list_mc._y + this.spaceBot_num,this.bg_mc._width - 2,_loc4_ - this.spaceTop_num - this.spaceBot_num / 2));
      this.startY_num = this.list_mc._y;
      this.endY_num = this.startY_num - this.list_mc._height + _loc4_;
      var _loc5_ = this.attachMovie("cursorBtnT_mc","topC_mc",6);
      _loc5_._x = (this.top_btn._x + this.top_btn._width) / 2 - (_loc5_._x + _loc5_._width) / 2;
      _loc5_._y = (this.top_btn._y + this.top_btn._height) / 2 - (_loc5_._y + _loc5_._height) / 2;
      var _loc7_ = this.attachMovie("cursorBtnB_mc","botC_mc",7);
      _loc7_._x = _loc5_._x;
      _loc7_._y = this.bot_btn._y + this.bot_btn._height / 2 - _loc7_._height / 2;
      this.top_btn.onRollOver = utils.delegate.DelegateX.create(this,this.onRollOverBtn,_loc5_);
      this.bot_btn.onRollOver = utils.delegate.DelegateX.create(this,this.onRollOverBtn,_loc7_);
      this.top_btn.onRollOut = utils.delegate.DelegateX.create(this,this.onRollOutBtn,_loc5_);
      this.bot_btn.onRollOut = utils.delegate.DelegateX.create(this,this.onRollOutBtn,_loc7_);
      this.window_mc.onEnterFrame = function()
      {
         if(this.container_mc.getBytesTotal() == this.container_mc.getBytesLoaded())
         {
            this._parent.onLoadingWindow();
            this.onEnterFrame = null;
         }
      };
      var _loc9_ = new flash.filters.DropShadowFilter(5,60,0,1,16,16,0.9,3,false,false,false);
      var _loc8_ = new Array();
      _loc8_.push(_loc9_);
      this.filters = _loc8_;
   }
   function onLoadingWindow(Void)
   {
      this.window_mc._x = this.bg_mc._x;
      this.window_mc._y = this.bg_mc._y;
      this.window_mc.container_mc.init(this.id.toString(),this.bg_mc._width,this.bg_mc._height);
      this.bg_mc._alpha = 0;
      this._visible = true;
   }
   function onRollOverBtn(__mc)
   {
      __mc.gotoAndStop(2);
      if(this.move_bln)
      {
         return undefined;
      }
      this.move_bln = true;
      var _loc2_ = __mc._name != "topC_mc" ? 1 : -1;
      this.moveMenu(_loc2_);
   }
   function onRollOutBtn(__mc)
   {
      __mc.gotoAndStop(1);
      this.move_bln = false;
      _global.clearTimeout(this.moveTime_num);
      this.moveTime_num = null;
   }
   function onPressBtn(__mc)
   {
      __mc.gotoAndStop(3);
   }
   function onReleaseBtn(__mc)
   {
      __mc.gotoAndStop(1);
   }
   function moveMenu(__num)
   {
      if(!this.move_bln)
      {
         _global.clearTimeout(this.moveTime_num);
         this.moveTime_num = null;
         return undefined;
      }
      if(__num < 0 && this.scrollPos_num == 0)
      {
         return undefined;
      }
      if(__num > 0 && this.scrollPos_num >= this.getMaxScroll() - (this.getMaxScroll() >= 4 ? 4 : this.getMaxScroll()))
      {
         return undefined;
      }
      this.scrollPos_num += __num;
      var _loc5_ = this.list_mc[this.scrollPos_num.toString() + "txt"];
      var _loc4_ = this.scrollStep_num - this.spaceBot_num;
      this.list_mc._y -= _loc4_ * __num;
      this.moveTime_num = _global.setTimeout(this,"moveMenu",200,__num);
   }
   function createMenuItem(__i)
   {
      var _loc4_ = this.list_mc[(__i - 1).toString() + "txt"];
      var _loc6_ = __i - 1 >= 0 ? _loc4_._y + _loc4_._height - this.spaceBot_num : 0;
      var _loc5_ = Button(this.list_mc.attachMovie("select_btn","select_" + __i.toString() + "_btn",this.selectBtnDepths_num++));
      _loc5_.onPress = utils.delegate.DelegateX.create(this,this.onPhraseClick,__i);
      var _loc8_ = this.list_mc.createTextField(__i.toString() + "txt",this.selectBtnDepths_num++,10,_loc6_,this.maxWidth_num - 30,10);
      var _loc2_ = this.phrases_arr[__i];
      var _loc7_ = !((_loc2_.attributes.no == null || _loc2_.attributes.no == "0") && _loc2_.childNodes.length > 0) ? _loc2_.attributes.txt : _loc2_.attributes.txt + "...";
      this.setDefTextFormat(_loc8_,_loc7_,_loc5_);
   }
   function onPhraseClick(__i)
   {
      var _loc2_ = this.list_mc["select_" + __i.toString() + "_btn"];
      this.select_mc._x = _loc2_._x;
      this.select_mc._y = _loc2_._y;
      this.select_mc._width = _loc2_._width;
      this.select_mc._height = _loc2_._height;
      this.select_mc._visible = true;
      var _loc3_ = this.phrases_arr[__i];
      this.owner_mc.addMenuPopUp(this.phrases_arr[__i],this.id + 1);
      var _loc5_ = !(_loc3_.attributes.no == null || _loc3_.attributes.no == "0") ? "" : _loc3_.attributes.txt;
      var _loc6_ = !(_loc3_.childNodes.length > 0 && _loc5_ != "") ? "" : (del = "...");
      this.owner_mc.addPhrase({str:_loc5_,del:_loc6_},this.id);
   }
   function setColor(__mc, __rgb)
   {
      var _loc1_ = new Color(__mc);
      _loc1_.setRGB(__rgb);
   }
   function setDefTextFormat(__txt, __str, __btn)
   {
      __txt.selectable = false;
      __txt.autoSize = true;
      __txt.wordWrap = true;
      __txt.multiline = true;
      var _loc3_ = __txt.getTextFormat();
      _loc3_.font = "DefFont_b";
      _loc3_.size = 13;
      _loc3_.leading = -1;
      __txt.setTextFormat(_loc3_);
      __txt.setNewTextFormat(_loc3_);
      __txt.embedFonts = true;
      __txt.text = __str.toUpperCase();
      if(__txt.maxscroll == 1)
      {
         __txt.wordWrap = false;
         __txt.multiline = false;
         this.scrollStep_num = __txt._height;
      }
      var _loc5_ = Math.round(10 + __txt._width + 20);
      this.bg_mc._width = _loc5_ <= this.bg_mc._width ? this.bg_mc._width : _loc5_;
      __btn._y = __txt._y + this.spaceBot_num / 2;
      __btn._width = this.bg_mc._width;
      __btn._height = __txt._height - this.spaceBot_num;
      this.setColor(__btn,this.select_arr[this.id].sB);
      if(!__txt.wordWrap)
      {
         this.scrollStepBtn_num = __btn._height;
      }
   }
   function createMask(__x, __y, __w, __h)
   {
      var mc = this.createEmptyMovieClip("mask_mc",5);
      mc._x = __x;
      mc._y = __y;
      with(mc)
      {
         moveTo(0,0);
         lineStyle(1,0);
         beginFill(0);
         lineTo(__w,0);
         lineTo(__w,__h);
         lineTo(0,__h);
         lineTo(0,0);
         endFill();
      }
      return mc;
   }
   function getMaxScroll(Void)
   {
      var _loc3_ = 0;
      var _loc2_ = 0;
      while(_loc2_ < this.phrases_arr.length)
      {
         _loc3_ += Math.ceil(this.list_mc[_loc2_.toString() + "txt"]._height / this.scrollStep_num);
         _loc2_ = _loc2_ + 1;
      }
      return _loc3_;
   }
}
