class controls.cellRenderer.CTransactionListCell extends mx.core.UIComponent
{
   function CTransactionListCell()
   {
      super();
   }
   function createChildren()
   {
      this._mcRoot = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this._oUser = this._mcRoot.User;
      this._mcOwner = this._parent._parent._parent._parent;
      this.c1_txt.text = "";
      this.setDefFont(this.c1_txt);
      this.c2_txt.text = "";
      this.setDefFont(this.c2_txt);
      this.c3_txt.text = "";
      this.setDefFont(this.c3_txt);
      this.c4_txt.text = "";
      this.setDefFont(this.c4_txt);
   }
   function setValue(suggested, __item)
   {
      this.bg_mc._visible = this.getCellIndex().itemIndex % 2 == 1;
      if(__item.id == null)
      {
         this.c1_txt.text = "";
         this.c2_txt.text = "";
         this.c3_txt.text = "";
         this.c4_txt.text = "";
         this.data_obj = null;
      }
      else
      {
         this.data_obj = __item;
         this.c1_txt.text = __item.name.toUpperCase();
         if(this.c1_txt.textWidth > this.c1_txt._width - 10)
         {
            this.c1_txt.text += "...";
            _loc3_ = this.c1_txt.textWidth;
            for(_loc2_ = _loc3_; _loc2_ >= 169; _loc2_--)
            {
               if(this.c1_txt.textWidth > this.c1_txt._width - 10)
               {
                  this.c1_txt.text = this.c1_txt.text.substring(this.c1_txt.text.length - 4, 0) + "...";
               }
               else
               {
                  break;
               }
            }
         }
         this.c2_txt.text = __item.pdate;
         this.c3_txt.text = __item.cost;
         this.c4_txt.text = __item.balance;
      }
   }
   function setDefFont(_txt)
   {
      var _loc1_ = _txt.getTextFormat();
      _loc1_.font = "DefFont_b";
      _txt.setTextFormat(_loc1_);
      _txt.setNewTextFormat(_loc1_);
      _txt.embedFonts = true;
   }
}
