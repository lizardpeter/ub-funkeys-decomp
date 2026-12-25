class crib.CFloor extends MovieClip
{
   var bmp_fill_mc;
   var numHeight;
   var numWidth;
   var strColor;
   var strPatern;
   var strUrl;
   var xmlData;
   var type = "floor";
   function CFloor()
   {
      super();
      this.init();
   }
   function init(Void)
   {
      this.numWidth = 800;
      this.numHeight = 600;
   }
   function fillBg(strUrl)
   {
      var _loc2_ = this.createEmptyMovieClip("bmp_fill_bg_mc",this.getNextHighestDepth());
      var _loc3_ = _loc2_.createEmptyMovieClip("container",this.getNextHighestDepth());
      _loc3_.loadMovie(utils.storages.CStaticStorage.getData("PATH_LAYOUT") + strUrl);
      this.strUrl = strUrl;
   }
   function fillColor(sColor)
   {
      if(this.bmp_fill_mc != null)
      {
         this.clearFloor();
      }
      this.xmlData.attributes.fill = sColor;
      this.bmp_fill_mc = this.createEmptyMovieClip("bmp_fill_mc",this.getNextHighestDepth());
      var _loc2_ = parseInt(sColor);
      this.bmp_fill_mc.beginFill(_loc2_);
      this.bmp_fill_mc.moveTo(0,0);
      this.bmp_fill_mc.lineTo(this.numWidth,0);
      this.bmp_fill_mc.lineTo(this.numWidth,this.numHeight);
      this.bmp_fill_mc.lineTo(0,this.numHeight);
      this.bmp_fill_mc.lineTo(0,0);
      this.bmp_fill_mc.endFill();
      this.strColor = String(_loc2_);
      this.strPatern = "";
   }
   function fillPatern(strPatern)
   {
      if(this.bmp_fill_mc != null)
      {
         this.clearFloor();
      }
      this.xmlData.attributes.fill = strPatern;
      this.bmp_fill_mc = this.createEmptyMovieClip("bmp_fill_mc",this.getNextHighestDepth());
      var _loc2_ = new flash.geom.Matrix();
      _loc2_.b = -0.4886921905584123;
      _loc2_.c = 1.186823891356144;
      var _loc4_ = new controls.bmpdLoader.CBmDataLoader(this.bmp_fill_mc,strPatern,this.numWidth,this.numHeight,_loc2_);
      this.strPatern = strPatern;
      this.strColor = "";
   }
   function checkHitTest(x, y)
   {
      return this.hitTest(x,y,true);
   }
   function clearFloor(Void)
   {
      this.bmp_fill_mc.removeMovieClip();
      this.strColor = "";
      this.strPatern = "";
   }
   function getXML(xmlFoor)
   {
      xmlFoor.attributes.url = this.strUrl;
      xmlFoor.attributes.color = this.strColor != null ? this.strColor : "";
      xmlFoor.attributes.patern = this.strPatern != null ? this.strPatern : "";
      return xmlFoor;
   }
}
