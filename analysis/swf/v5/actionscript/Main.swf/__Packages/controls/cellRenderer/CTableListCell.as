class controls.cellRenderer.CTableListCell extends mx.core.UIComponent
{
   var _parent;
   var _visible;
   var cell_obj;
   var container;
   var fill_str;
   var frame_num;
   var item_obj;
   var mcItem;
   var mcText;
   var onEnterFrame;
   var owner_mc;
   var txtCount;
   var url_str;
   function CTableListCell()
   {
      super();
   }
   function createChildren()
   {
      this.owner_mc = this._parent._parent._parent._parent;
      this.tabEnabled = true;
      this.mcItem = this.mcItem;
      this.mcText = this.mcItem.mcText;
      this.mcItem.nChairId = 1;
      this.mcItem.numId = -1;
      this.mcItem.tabEnabled = true;
      this.mcText.tabEnabled = true;
      this.mcItem._btn.tabEnabled = true;
      this.url_str = null;
      this.fill_str = null;
      this.frame_num = null;
      this.mcItem._btn.onPress = null;
      this.mcItem._btn.onRollOut = null;
      this.mcItem._btn.onRollOver = null;
   }
   function setValue(suggested, __cell, selected)
   {
      var _loc2_;
      if(__cell.id == null)
      {
         this.mcItem._visible = false;
         this.mcItem.container.unloadMovie();
         this.mcText.txtCount.text = "";
         this.mcText.txtCount_1.text = "";
         this.mcItem.url = "";
         this.mcItem.numId = -1;
         this.mcItem.nTableId = 0;
         this.item_obj = null;
         this.cell_obj = null;
         this.url_str = null;
         this.fill_str = null;
         this.frame_num = null;
      }
      else
      {
         this.cell_obj = __cell;
         this.item_obj = __cell.item;
         this.fill_str = this.item_obj.fill;
         this.frame_num = this.item_obj.frame;
         _loc2_ = String(__cell.xml.attributes.total - __cell.xml.attributes.used);
         if(this.owner_mc.root_mc != null)
         {
            this.mcItem.mcText.txtCount.textColor = 10066329;
            this.mcItem.mcText.txtCount_1.textColor = 0;
         }
         this.mcItem.mcText.txtCount.text = !(isNaN(_loc2_) || this.item_obj.isPaint) ? _loc2_ : "";
         this.mcItem.mcText.txtCount_1.text = !(isNaN(_loc2_) || this.item_obj.isPaint) ? _loc2_ : "";
         if(this.item_obj.iconurl != this.url_str)
         {
            this.url_str = this.item_obj.iconurl;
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
            this.container._btn.tabEnabled = false;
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
      this.owner_mc.onChangeItem(this.cell_obj);
   }
   function onBtnRollOver(Void)
   {
      this.owner_mc.showItemName(this.item_obj.name);
   }
   function onBtnRollOut(Void)
   {
      this.owner_mc.showItemName("");
   }
}
