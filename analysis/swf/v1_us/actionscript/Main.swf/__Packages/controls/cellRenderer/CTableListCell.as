class controls.cellRenderer.CTableListCell extends mx.core.UIComponent
{
   var _parent;
   var _visible;
   var container;
   var fill_str;
   var frame_num;
   var item;
   var mcItem;
   var mcText;
   var onEnterFrame;
   var owner;
   var txtCount;
   var url_str;
   function CTableListCell()
   {
      super();
   }
   function createChildren()
   {
      this.mcItem = this.mcItem;
      this.mcText = this.mcItem.mcText;
      this.mcItem.nChairId = 1;
      this.mcItem.numId = -1;
      this.url_str = null;
      this.fill_str = null;
      this.frame_num = null;
      this.mcItem._btn.onPress = null;
      this.mcItem._btn.onRollOut = null;
      this.mcItem._btn.onRollOver = null;
   }
   function size()
   {
   }
   function getPreferredHeight()
   {
      return this.owner.__height;
   }
   function setValue(suggested, __item, selected)
   {
      var _loc3_;
      if(__item.id == null)
      {
         this.mcItem._visible = false;
         this.mcItem.container.unloadMovie();
         this.mcText.txtCount.text = "";
         this.mcText.txtCount_1.text = "";
         this.mcItem.url = "";
         this.mcItem.numId = -1;
         this.mcItem.nTableId = 0;
         this.item = null;
         this.url_str = null;
         this.fill_str = null;
         this.frame_num = null;
      }
      else
      {
         this.item = __item;
         this.fill_str = __item.fill;
         this.frame_num = __item.frame;
         _loc3_ = String(__item.count);
         this.mcItem.mcText.txtCount.text = !(isNaN(_loc3_) || __item.isPaint) ? _loc3_ : "";
         this.mcItem.mcText.txtCount_1.text = !(isNaN(_loc3_) || __item.isPaint) ? _loc3_ : "";
         if(__item.strUrl != this.url_str)
         {
            this.url_str = __item.strUrl;
            this.loadIcon();
            return undefined;
         }
         this.initParams();
      }
   }
   function loadIcon(Void)
   {
      this.mcItem.container.unloadMovie();
      this.mcItem.container._x = 0;
      this.mcItem.container._y = 0;
      this.mcItem._y = 0;
      this.mcItem.container.loadMovie(utils.storages.CStaticStorage.getData("PATH_ITEMS") + this.url_str);
      this.mcItem.onEnterFrame = function()
      {
         if(this.container.getBytesLoaded() >= this.container.getBytesTotal() && this.container._width > 0 && this.container._height > 0)
         {
            _global.setTimeout(this._parent,"initParams",20);
            this.container._btn.enabled = false;
            this.container._x = 0;
            this.container._y = 0;
            this._parent._y = 0;
            this._visible = true;
            delete this.onEnterFrame;
         }
      };
      delete this.mcItem.onRelease;
      delete this.mcItem._btn.onRelease;
      this.txtCount._visible = true;
      if(this.mcItem._btn.onPress != null)
      {
         return undefined;
      }
      this.mcItem._btn.onPress = mx.utils.Delegate.create(this,this.onBtnClick);
      this.mcItem._btn.onRollOut = mx.utils.Delegate.create(this,this.onBtnRollOut);
      this.mcItem._btn.onRollOver = mx.utils.Delegate.create(this,this.onBtnRollOver);
   }
   function initParams(Void)
   {
      if(this.fill_str.substr(0,2) == "0x")
      {
         this.mcItem.container.hColor = this.fill_str;
         this.mcItem.hColor = this.fill_str;
         this.mcItem.container.fillCan(this.fill_str);
      }
      else
      {
         this.mcItem.container.gotoAndStop(this.frame_num);
      }
   }
   function onBtnClick(Void)
   {
      this.item.main.onChangeItem(this.item);
   }
   function onBtnRollOver(Void)
   {
      this.item.main.showItemName(this.item.sName);
   }
   function onBtnRollOut(Void)
   {
      this.item.main.showItemName("");
   }
}
