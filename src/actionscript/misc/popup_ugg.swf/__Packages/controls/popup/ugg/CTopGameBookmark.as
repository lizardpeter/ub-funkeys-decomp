class controls.popup.ugg.CTopGameBookmark extends controls.popup.ugg.CUGGBookmark
{
   function CTopGameBookmark()
   {
      super();
   }
   function init(Void)
   {
      super.init();
   }
   function showBookmark(__bln) /*: 7 3 */
   {
      super.showBookmark(__bln);
      if(__bln)
      {
         this.code_mc.setMessage("bm_txt", this.code_mc.getParams("_aBtnLabels").top_btn);
         this.code_mc.commUgg_cls.getTopLevels(this.code_mc.getParams("_oParams").room.name, "b", 100, {owner: this, fun: this.onGetLevels, arg: []});
      }
      this.top_btn.enabled = !__bln;
   }
   function onGetLevels(__xml)
   {
      super.onGetLevels();
      var _loc5_ = 0;
      this.page_arr[_loc5_] = new Array();
      for(var _loc3_ = 0; _loc3_ < __xml.childNodes.length; _loc3_++)
      {
         _loc4_ = __xml.childNodes[_loc3_];
         if(_loc4_ == null)
         {
            break;
         }
         if(_loc3_ == 7 || (_loc3_ - 7) % 16 == 0)
         {
            this.page_arr[++_loc5_] = new Array();
         }
         this.page_arr[_loc5_].push(_loc4_);
      }
      this.onClickNavBtn(0);
   }
   function initPage(Void) /*: 9 0 */
   {
      this.initGameSlots(this, this.page_arr[this.page_num], {x: 35, y: 75, s: 5}, {r: 4, c: 4}, [{p: 1, c: 1, s: 180, x: 200}, {p: 2, c: 2, s: 140, x: 60, y: 170, st: 120}, {c: 4, y: 305}]);
   }
   function initGameSlots(__mc, __arr, __crd, __cnt, __line) /*: 14 13 12 10 11 5 */
   {
      if(this.page_num > 0)
      {
         super.initGameSlots(__mc, __arr, __crd, __cnt);
         return;
      }
      this.gamePrev_arr.splice(0);
      var _loc7_ = -1;
      if(this.gamePrev_mc != null)
      {
         this.gamePrev_mc.removeMovieClip();
      }
      this.gamePrev_mc = __mc.createEmptyMovieClip("gameContainer_mc", 10);
      this.gamePrev_mc._x = __crd.x;
      this.gamePrev_mc._y = __crd.y;
      for(var _loc3_ = 0; _loc3_ < __cnt.r; _loc3_++)
      {
         if(__line != null)
         {
            __cnt.c = __line[_loc3_].c;
         }
         for(_loc6_ = 0; _loc6_ < __cnt.c; _loc6_++)
         {
            _loc9_ = __arr[++_loc7_];
            if(_loc9_ == null)
            {
               return;
            }
            _loc4_ = this.gamePrev_mc.attachMovie("tn_mc", "tn_" + _loc7_.toString() + "_mc", _loc7_);
            _loc4_._xscale = _loc4_._yscale = __line[_loc3_].s != null ? __line[_loc3_].s - 10 * _loc6_ : 100;
            _loc4_._x = __line[_loc3_].x != null ? __line[_loc3_].x + _loc6_ * (_loc4_._width + (__line[_loc3_].st != null ? __line[_loc3_].st : __crd.s)) : _loc6_ * (_loc4_._width + __crd.s);
            _loc4_._y = (__line[_loc3_].y != null ? __line[_loc3_].y : _loc3_ * (_loc4_._height + __crd.s)) + (__line[_loc3_].s != null ? 5 * _loc6_ : 0);
            if(__line[_loc3_].p != null)
            {
               _loc8_ = this.gamePrev_mc.attachMovie("star_mc", "star_" + _loc7_.toString() + "_mc", _loc7_ + 1000);
               _loc8_.gotoAndStop(_loc3_ + _loc6_ + 1);
               _loc8_._x = _loc4_._x - _loc8_._width;
               _loc8_._y = _loc4_._y;
            }
            _loc4_.init(_loc9_, this.code_mc, "pg", this.getNumberTN() + _loc7_).onRelease = utils.delegate.DelegateX.create(this, this.onSelectClick, _loc4_);
            this.gamePrev_arr.push(_loc4_);
         }
      }
   }
}
