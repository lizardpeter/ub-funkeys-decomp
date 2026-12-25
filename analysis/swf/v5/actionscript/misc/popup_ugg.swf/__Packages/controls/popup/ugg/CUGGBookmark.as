class controls.popup.ugg.CUGGBookmark extends MovieClip
{
   var code_mc;
   var data_xml;
   var gamePrev_arr;
   var gamePrev_mc;
   var initPage;
   var next_btn;
   var page_arr;
   var page_num;
   var prev_btn;
   var select_num;
   function CUGGBookmark()
   {
      super();
      this.init();
   }
   function init(Void)
   {
      this.code_mc = controls.popup.ugg.CUGGPopUp(this._parent._parent.code_mc);
      this.page_arr = new Array();
      this.gamePrev_arr = new Array();
      this.page_num = 0;
      this.prev_btn = this._parent._parent.prev_btn;
      this.next_btn = this._parent._parent.next_btn;
      this.showNavBtn();
   }
   function clearPrev(Void)
   {
      this.gamePrev_mc.removeMovieClip();
      this.page_arr.splice(0);
      this.select_num = null;
      this.data_xml = null;
      this.page_num = null;
   }
   function showBookmark(__bln)
   {
      if(__bln)
      {
         this.swapDepths(this._parent.getNextHighestDepth());
         this.prev_btn.onRelease = utils.delegate.DelegateX.create(this,this.onClickNavBtn,-1);
         this.next_btn.onRelease = utils.delegate.DelegateX.create(this,this.onClickNavBtn,1);
      }
      else
      {
         this.clearPrev();
      }
   }
   function setLabelForMe(__btn, __txt, __state)
   {
      this.code_mc.setLabelForMe(__btn,__txt,__state);
   }
   function onGetLevels(__xml)
   {
      this.data_xml = __xml;
      this.page_num = 0;
      this.page_arr.splice(0);
   }
   function initGameSlots(__mc, __arr, __crd, __cnt)
   {
      this.gamePrev_arr.splice(0);
      var _loc4_ = -1;
      this.gamePrev_mc.removeMovieClip();
      this.gamePrev_mc = __mc.createEmptyMovieClip("gameContainer_mc",10);
      this.gamePrev_mc._x = __crd.x;
      this.gamePrev_mc._y = __crd.y;
      var _loc6_ = 0;
      var _loc3_;
      var _loc5_;
      var _loc2_;
      while(_loc6_ < __cnt.r)
      {
         _loc3_ = 0;
         while(_loc3_ < __cnt.c)
         {
            _loc5_ = __arr[_loc4_ = _loc4_ + 1];
            if(_loc5_ == null)
            {
               return undefined;
            }
            _loc2_ = this.gamePrev_mc.attachMovie("tn_mc","tn_" + _loc4_.toString() + "_mc",_loc4_);
            _loc2_._x = _loc3_ * (_loc2_._width + __crd.s);
            _loc2_._y = _loc6_ * (_loc2_._height + __crd.s);
            _loc2_.init(_loc5_,this.code_mc,"pg",this.getNumberTN() + _loc4_).onRelease = utils.delegate.DelegateX.create(this,this.onSelectClick,_loc2_);
            this.gamePrev_arr.push(_loc2_);
            _loc3_ = _loc3_ + 1;
         }
         _loc6_ = _loc6_ + 1;
      }
   }
   function getNumberTN(Void)
   {
      var _loc2_ = this.page_arr[this.page_num - 1].length;
      if(_loc2_ == null)
      {
         _loc2_ = 0;
      }
      return _loc2_ + 1;
   }
   function onSelectClick(__mc)
   {
      var _loc6_ = this.select_num;
      var _loc3_ = this.gamePrev_arr.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.gamePrev_arr[_loc2_] == __mc)
         {
            this.gamePrev_arr[_loc2_].select(true);
            this.select_num = _loc2_;
         }
         else
         {
            this.gamePrev_arr[_loc2_].select(false);
         }
         _loc2_ = _loc2_ + 1;
      }
      var _loc5_;
      if(_loc6_ == this.select_num)
      {
         _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(this.gamePrev_arr[this.select_num].data_xml,"id","0");
         this.code_mc.getParams("_mcRoot").Comm.commUgg_cls.getLevel(_loc5_,{owner:this,fun:this.onGetLevel,funE:null,arg:[_loc5_]});
      }
   }
   function onGetLevel(__id, __xml)
   {
      if(__id == null || __xml == null)
      {
         return undefined;
      }
      var _loc2_ = new XML("<level/>").firstChild;
      _loc2_.attributes.id = __id;
      _loc2_.attributes.n = this.gamePrev_arr[this.select_num].data_xml.attributes.n;
      _loc2_.attributes.un = this.gamePrev_arr[this.select_num].data_xml.attributes.un;
      _loc2_.appendChild(__xml.firstChild);
      this.code_mc.openGame(_loc2_,"0");
   }
   function onClickNavBtn(__num)
   {
      this.page_num += __num;
      this.showNavBtn();
      this.initPage();
   }
   function showNavBtn(Void)
   {
      this.prev_btn._visible = this.page_arr[this.page_num - 1] != null;
      this.next_btn._visible = this.page_arr[this.page_num + 1] != null;
   }
}
