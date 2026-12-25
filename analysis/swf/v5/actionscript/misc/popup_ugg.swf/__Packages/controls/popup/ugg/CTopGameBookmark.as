class controls.popup.ugg.CTopGameBookmark extends controls.popup.ugg.CUGGBookmark
{
   var code_mc;
   var gamePrev_arr;
   var gamePrev_mc;
   var getNumberTN;
   var onClickNavBtn;
   var onSelectClick;
   var page_arr;
   var page_num;
   var top_btn;
   function CTopGameBookmark()
   {
      super();
   }
   function init(Void)
   {
      super.init();
   }
   function showBookmark(__bln)
   {
      super.showBookmark(__bln);
      if(__bln)
      {
         this.code_mc.setMessage("bm_txt",this.code_mc.getParams("_aBtnLabels").top_btn);
         this.code_mc.commUgg_cls.getTopLevels(this.code_mc.getParams("_oParams").room.name,"b",100,{owner:this,fun:this.onGetLevels,arg:[]});
      }
      this.top_btn.enabled = !__bln;
   }
   function onGetLevels(__xml)
   {
      super.onGetLevels();
      var _loc5_ = 0;
      this.page_arr[_loc5_] = new Array();
      var _loc3_ = 0;
      var _loc4_;
      while(_loc3_ < __xml.childNodes.length)
      {
         _loc4_ = __xml.childNodes[_loc3_];
         if(_loc4_ == null)
         {
            break;
         }
         if(_loc3_ == 7 || (_loc3_ - 7) % 16 == 0)
         {
            this.page_arr[_loc5_ = _loc5_ + 1] = new Array();
         }
         this.page_arr[_loc5_].push(_loc4_);
         _loc3_ = _loc3_ + 1;
      }
      this.onClickNavBtn(0);
   }
   function initPage(Void)
   {
      this.initGameSlots(this,this.page_arr[this.page_num],{x:35,y:75,s:5},{r:4,c:4},[{p:1,c:1,s:180,x:200},{p:2,c:2,s:140,x:60,y:170,st:120},{c:4,y:305}]);
   }
   function initGameSlots(__mc, __arr, __crd, __cnt, __line)
   {
      if(this.page_num > 0)
      {
         super.initGameSlots(__mc,__arr,__crd,__cnt);
         return undefined;
      }
      this.gamePrev_arr.splice(0);
      var _loc7_ = -1;
      if(this.gamePrev_mc != null)
      {
         this.gamePrev_mc.removeMovieClip();
      }
      this.gamePrev_mc = __mc.createEmptyMovieClip("gameContainer_mc",10);
      this.gamePrev_mc._x = __crd.x;
      this.gamePrev_mc._y = __crd.y;
      var _loc3_ = 0;
      var _loc6_;
      var _loc9_;
      var _loc4_;
      var _loc8_;
      while(_loc3_ < __cnt.r)
      {
         if(__line != null)
         {
            __cnt.c = __line[_loc3_].c;
         }
         _loc6_ = 0;
         while(_loc6_ < __cnt.c)
         {
            _loc9_ = __arr[_loc7_ = _loc7_ + 1];
            if(_loc9_ == null)
            {
               return undefined;
            }
            _loc4_ = this.gamePrev_mc.attachMovie("tn_mc","tn_" + _loc7_.toString() + "_mc",_loc7_);
            _loc4_._xscale = _loc4_._yscale = __line[_loc3_].s == null ? 100 : __line[_loc3_].s - 10 * _loc6_;
            _loc4_._x = __line[_loc3_].x == null ? _loc6_ * (_loc4_._width + __crd.s) : __line[_loc3_].x + _loc6_ * (_loc4_._width + (__line[_loc3_].st == null ? __crd.s : __line[_loc3_].st));
            _loc4_._y = (__line[_loc3_].y == null ? _loc3_ * (_loc4_._height + __crd.s) : __line[_loc3_].y) + (__line[_loc3_].s == null ? 0 : 5 * _loc6_);
            if(__line[_loc3_].p != null)
            {
               _loc8_ = this.gamePrev_mc.attachMovie("star_mc","star_" + _loc7_.toString() + "_mc",_loc7_ + 1000);
               _loc8_.gotoAndStop(_loc3_ + _loc6_ + 1);
               _loc8_._x = _loc4_._x - _loc8_._width;
               _loc8_._y = _loc4_._y;
            }
            _loc4_.init(_loc9_,this.code_mc,"pg",this.getNumberTN() + _loc7_).onRelease = utils.delegate.DelegateX.create(this,this.onSelectClick,_loc4_);
            this.gamePrev_arr.push(_loc4_);
            _loc6_ = _loc6_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
}
