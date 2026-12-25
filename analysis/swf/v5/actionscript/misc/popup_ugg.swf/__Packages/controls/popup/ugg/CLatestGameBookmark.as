class controls.popup.ugg.CLatestGameBookmark extends controls.popup.ugg.CUGGBookmark
{
   var code_mc;
   var initGameSlots;
   var lts_btn;
   var onClickNavBtn;
   var page_arr;
   var page_num;
   function CLatestGameBookmark()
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
         this.code_mc.setMessage("bm_txt",this.code_mc.getParams("_aBtnLabels").lts_btn);
         this.code_mc.commUgg_cls.getTopLevels(this.code_mc.getParams("_oParams").room.name,"l",100,{owner:this,fun:this.onGetLevels,arg:[]});
      }
      this.lts_btn.enabled = !__bln;
   }
   function onGetLevels(__xml)
   {
      super.onGetLevels(__xml);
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
         if(_loc3_ % 16 == 0 && _loc3_ != 0)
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
      this.initGameSlots(this,this.page_arr[this.page_num],{x:35,y:85,s:5},{r:4,c:4});
   }
}
