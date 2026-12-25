class controls.popup.ugg.CRandomGameBookmark extends controls.popup.ugg.CUGGBookmark
{
   function CRandomGameBookmark()
   {
      super();
   }
   function init(Void)
   {
      super.init();
      this.rndm_btn.onRelease = utils.delegate.DelegateX.create(this, this.getRndGame);
   }
   function showBookmark(__bln)
   {
      super.showBookmark(__bln);
      if(__bln)
      {
         this.code_mc.setMessage("bm_txt", this.code_mc.getParams("_aBtnLabels").rnd_btn);
         this.getRndGame();
      }
      this.rnd_btn.enabled = !__bln;
   }
   function getRndGame(Void) /*: 5 0 */
   {
      this.code_mc.commUgg_cls.getTopLevels(this.code_mc.getParams("_oParams").room.name, "r", 12, {owner: this, fun: this.onGetLevels, arg: []});
   }
   function onGetLevels(__xml)
   {
      super.onGetLevels(__xml);
      var _loc5_ = 0;
      this.page_arr[_loc5_] = new Array();
      for(var _loc3_ = 0; _loc3_ < __xml.childNodes.length; _loc3_++)
      {
         _loc4_ = __xml.childNodes[_loc3_];
         if(_loc4_ == null)
         {
            break;
         }
         if(_loc3_ % 12 == 0 && _loc3_ != 0)
         {
            this.page_arr[++_loc5_] = new Array();
         }
         this.page_arr[_loc5_].push(_loc4_);
      }
      this.onClickNavBtn(0);
   }
   function initPage(Void) /*: 7 0 */
   {
      this.initGameSlots(this, this.page_arr[this.page_num], {x: 35, y: 180, s: 5}, {r: 3, c: 4});
   }
}
