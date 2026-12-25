class controls.popup.ugg.CUGGPreview extends MovieClip
{
   var cnt_num;
   var code_mc;
   var data_xml;
   var gNameL_txt;
   var infoL_txt;
   var prev_mc;
   var seatC_txt;
   var select_btn;
   var select_mc;
   var star_mc;
   var typs_str;
   var vistiCnt_txt;
   function CUGGPreview()
   {
      super();
   }
   function init(__xml, __owner, __type, __cnt)
   {
      this.data_xml = __xml;
      this.code_mc = __owner;
      this.typs_str = __type;
      this.cnt_num = __cnt;
      this.initControls();
      return this.select_btn;
   }
   function initControls(Void)
   {
      this.gotoAndStop(1);
      this.prev_mc.removeMovieClip();
      this.code_mc.setDefaultFont(this.gNameL_txt);
      this.code_mc.setDefaultFont(this.seatC_txt);
      this.code_mc.setDefaultFont(this.vistiCnt_txt);
      this.code_mc.setDefaultFont(this.infoL_txt);
      var _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(this.data_xml,"tnurl","");
      var _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(this.data_xml,"n","").toUpperCase();
      if(_loc4_ == "" || _loc5_ == "")
      {
         this.gotoAndStop(2);
         this.code_mc.setDefaultFont(this.gNameL_txt);
         this.gNameL_txt.text = this.code_mc.getMsgById("crib_empty");
         return undefined;
      }
      this.gNameL_txt.text = _loc5_;
      this.seatC_txt.text = this.typs_str != "ws" ? this.code_mc.getTriadFormatter(utils.xml.CXMLUtils.getAttributeAsNumber(this.data_xml,"pos",0)) : "";
      this.vistiCnt_txt.text = this.code_mc.getTriadFormatter(utils.xml.CXMLUtils.getAttributeAsNumber(this.data_xml,"v",0));
      this.star_mc._visible = this.seatC_txt.text != "";
      this.prev_mc = this.createEmptyMovieClip("prev_mc",1);
      this.prev_mc._visible = false;
      this.prev_mc._x = 7;
      this.prev_mc._y = 23;
      this.prev_mc.filters = [new flash.filters.DropShadowFilter(5,45,0,100,5,5,1,3)];
      var _loc3_ = new MovieClipLoader();
      _loc3_.addListener(this);
      _loc3_.loadClip(_loc4_,this.prev_mc.createEmptyMovieClip("tmp_mc",1));
      var _loc6_;
      if(this.typs_str == "ws")
      {
         this.setMessageToField(this.infoL_txt,this.code_mc.getMsgById("label_shared"));
         this.infoL_txt.textColor = 65280;
         if(utils.xml.CXMLUtils.getAttributeAsString(this.data_xml,"sh","0") == "1")
         {
            _loc6_ = flash.display.BitmapData.loadBitmap("s_ok");
            this.prev_mc.createEmptyMovieClip("sh_mc",3).attachBitmap(_loc6_,1);
            this.prev_mc.sh_mc._x = 136;
            this.prev_mc.sh_mc._y = 43;
         }
         else
         {
            this.infoL_txt.textColor = 10066329;
         }
      }
      else
      {
         this.infoL_txt.textColor = 16777215;
         this.setMessageToField(this.infoL_txt,utils.xml.CXMLUtils.getAttributeAsString(this.data_xml,"un",""));
      }
      var _loc2_ = 0;
      while(_loc2_ < utils.xml.CXMLUtils.getAttributeAsNumber(this.data_xml,"r",0))
      {
         this["r_" + _loc2_.toString() + "_mc"].gotoAndStop(2);
         _loc2_ = _loc2_ + 1;
      }
      this.select_btn._visible = this.typs_str != "cf";
   }
   function setMessageToField(__txt, __str)
   {
      __txt.text = __str.toUpperCase();
      var _loc3_;
      var _loc2_;
      if(__txt.textWidth > __txt._width - 10)
      {
         __txt.text += " ";
         _loc3_ = __txt.textWidth;
         _loc2_ = _loc3_;
         while(_loc2_ >= 70)
         {
            if(__txt.textWidth <= __txt._width - 2)
            {
               break;
            }
            __txt.text = __txt.text.substring(__txt.text.length - 2,0) + " ";
            _loc2_ = _loc2_ - 1;
         }
      }
   }
   function onLoadInit(__mc)
   {
      var _loc2_ = this.prev_mc.createEmptyMovieClip("pic_mc",2);
      var _loc4_ = new flash.display.BitmapData(__mc._width,__mc._height,true,0);
      _loc4_.draw(__mc);
      _loc2_.attachBitmap(_loc4_,1,"auto",true);
      __mc.removeMovieClip();
      var _loc5_ = 8000 / _loc2_._width;
      _loc2_._xscale = _loc5_;
      _loc2_._yscale = _loc5_;
      this.prev_mc._visible = true;
   }
   function select(__bln)
   {
      this.select_mc.removeMovieClip();
      if(!__bln)
      {
         return undefined;
      }
      this.attachMovie("select_mc","select_mc",2);
   }
   function updateData(__type)
   {
      if(__type == "s")
      {
         this.select(true);
      }
      this.initControls();
   }
}
