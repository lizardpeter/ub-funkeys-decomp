class controls.menu.elements.CCategoriesListContainer
{
   function CCategoriesListContainer(owner, __x, __y, __w, __h, __fx, __fy, __c) /*: 10 9 5 4 6 7 3 2 8 */
   {
      this.owner = owner;
      this.numMenuWidth = __w == null ? 185 : __w;
      this.numMenuHeigth = __h == null ? 25 : __h;
      this.numMenuX = __x == null ? 22 : __x;
      this.numMenuY = __y == null ? 34 : __y;
      this.numMenuFX = __fx == null ? 0 : __fx;
      this.numMenuFY = __fy == null ? -5 : __fy;
      this.numFColor = __c;
      this.root = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.arrCategory = new Array();
      this.createElements();
   }
   function createElements(Void) /*: 4 0 */
   {
      this.category_cb = this.owner.createClassObject(mx.controls.ComboBox, "category_cb", this.owner.getNextHighestDepth(), {_x: this.numMenuX, _y: this.numMenuY});
      this.category_cb.setSize(this.numMenuWidth, this.numMenuHeigth);
      if(this.numFColor)
      {
         this.category_cb.setStyle("color", this.numFColor);
      }
   }
   function init(Void)
   {
      this.category_cb.text_mc.border_mc._alpha = 0;
      this.category_cb.border_mc._alpha = 0;
      this.category_cb.text_mc._y = this.numMenuFY;
      this.arrCategory = new Array();
      var _loc2_ = this.root.DataMng.getCategoriesAll();
      for(var _loc3_ in _loc2_)
      {
         _loc2_[_loc3_].order = Number(_loc3_);
         this.arrCategory.push(_loc2_[_loc3_]);
      }
      this.arrCategory.sortOn("order", Array.NUMERIC);
      this.clearComponent();
      this.setValue();
   }
   function getComponent(Void)
   {
      return this.category_cb;
   }
   function setValue(Void) /*: 10 0 */
   {
      var _loc4_ = this.owner.createTextField("tmp_txt", this.owner.getNextHighestDepth(), -1000, -1000, this.category_cb.__get__width(), this.category_cb.__get__height());
      var _loc8_ = new TextFormat();
      _loc8_.font = "DefFont_b";
      _loc8_.size = 14;
      _loc4_.setNewTextFormat(_loc8_);
      _loc4_.embedFonts = true;
      var _loc5_ = 0;
      for(var _loc2_ = 0; _loc2_ < this.arrCategory.length; _loc2_++)
      {
         _loc3_ = {data: _loc2_, label: this.arrCategory[_loc2_].name};
         this.getComponent().addItem(_loc3_);
         _loc4_.text = _loc3_.label;
         _loc5_ = Math.max(_loc5_, _loc4_.textWidth);
      }
      _loc4_.removeTextField();
      if(_loc5_ > this.category_cb.__get__width() - 25)
      {
         this.category_cb.__set__dropdownWidth(_loc5_ + 25);
      }
      this.getComponent().dispatchEvent({type: "change"});
   }
   function getValue(Void)
   {
      return this.arrCategory[this.getSelectedIdex()];
   }
   function getSelectedIdex(Void)
   {
      return this.getComponent().selectedIndex;
   }
   function clearComponent(Void)
   {
      this.getComponent().removeAll();
   }
}
