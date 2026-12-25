class controls.popup.ugg.CSearchGameBookmark extends controls.popup.ugg.CUGGBookmark
{
   var cb_mc;
   var code_mc;
   var go_btn;
   var initGameSlots;
   var onClickNavBtn;
   var page_arr;
   var page_num;
   var paramSrch_arr;
   var sLabel_txt;
   var sParam_txt;
   var sWord_txt;
   var selectCb_num;
   var srch_btn;
   function CSearchGameBookmark()
   {
      super();
   }
   function init(Void)
   {
      super.init();
      this.paramSrch_arr = new Array("k","a","g");
      this.code_mc.setMessageByTf(this.sLabel_txt,this.code_mc.getMsgById("label_ugg_s_p"));
      this.sWord_txt.restrict = "A-Za-z0-9Г‡ГјГ©ГўГ¤Г ГҐГ§ГЄГ«ГЁГЇГ®Г¬Г„Г…Г‰Г¦Г†ГґГ¶ГІГ»Г№ГїГ–ГњГёГГЎГ­ГіГєГ±Г‘ГЃГ‚ГЂГЈГѓГ°ГђГЉГ‹Г€Д±ГЌГЋГЏГЊГ“ГџГ”Г’ГµГ•ГѕГћГљГ›Г™ГЅГќ";
      this.sWord_txt.name_txt.maxChars = 30;
      this.code_mc.setMessageByTf(this.cb_mc.cb_0_txt,this.code_mc.getMsgById("label_ugg_s_kw"));
      this.code_mc.setMessageByTf(this.cb_mc.cb_1_txt,this.code_mc.getMsgById("label_ugg_s_ar"));
      this.code_mc.setMessageByTf(this.cb_mc.cb_2_txt,this.code_mc.getMsgById("label_ugg_s_gn"));
      this.go_btn.onRelease = utils.delegate.DelegateX.create(this,this.onGoClick);
      this.initBm();
   }
   function initBm(Void)
   {
      this.selectCb_num = null;
      this.code_mc.setMessageByTf(this.sParam_txt,"");
      this.code_mc.setMessageByTf(this.sWord_txt,"");
      this.cb_mc._visible = false;
      this.cb_mc.select_mc._visible = false;
      this.onCbSelect(0);
      this.onClickNavBtn(0);
   }
   function showBookmark(__bln)
   {
      super.showBookmark(__bln);
      if(__bln)
      {
         this.code_mc.setMessage("bm_txt",this.code_mc.getParams("_aBtnLabels").srch_btn);
         this.initBm();
      }
      this.srch_btn.enabled = !__bln;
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
         if(_loc3_ % 12 == 0 && _loc3_ != 0)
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
      this.initGameSlots(this,this.page_arr[this.page_num],{x:35,y:180,s:5},{r:3,c:4});
   }
   function onCbBtnClick(Void)
   {
      this.cb_mc._visible = !this.cb_mc._visible;
   }
   function onGoClick(Void)
   {
      if(this.selectCb_num == null)
      {
         this.code_mc.getParams("_mcPopupMng").openPopup("small",this.code_mc.getMsgById("label_ugg_s_no_p"),5);
      }
      else if(this.sWord_txt.text == "")
      {
         this.code_mc.getParams("_mcPopupMng").openPopup("small",this.code_mc.getMsgById("label_ugg_s_no_w"),5);
      }
      else
      {
         this.code_mc.commUgg_cls.getSearch(this.code_mc.getParams("_oParams").room.name,this.paramSrch_arr[this.selectCb_num],this.sWord_txt.text,100,1,{owner:this,fun:this.onGetLevels,arg:[]});
      }
   }
   function onCbSelect(__num)
   {
      this.selectCb_num = __num;
      this.cb_mc.select_mc._x = this.cb_mc["cb_" + __num.toString() + "_btn"]._x;
      this.cb_mc.select_mc._y = this.cb_mc["cb_" + __num.toString() + "_btn"]._y;
      this.sParam_txt.text = this.cb_mc["cb_" + __num.toString() + "_txt"].text;
      this.cb_mc.select_mc._visible = true;
      this.cb_mc._visible = false;
      this.sWord_txt.text = "";
      Selection.setFocus(this.sWord_txt);
   }
   function setLabelForMe(__btn, __txt, __state)
   {
      this.code_mc.setLabelForMe(__btn,__txt,__state);
   }
}
