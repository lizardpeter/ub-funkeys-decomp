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
      this.arrCategory.splice(0);
      this.arrCategory = this.root.DataMng.getCategoriesAll();
      this.clearComponent();
      this.setValue();
   }
   function getComponent(Void)
   {
      return this.category_cb;
   }
   function setValue(Void) /*: 10 0 */
   {
      var _loc3_ = this.owner.createTextField("tmp_txt", this.owner.getNextHighestDepth(), -1000, -1000, this.category_cb.__get__width(), this.category_cb.__get__height());
      var _loc8_ = new TextFormat();
      _loc8_.font = "DefFont_b";
      _loc8_.size = 14;
      _loc3_.setNewTextFormat(_loc8_);
      _loc3_.embedFonts = true;
      var _loc4_ = 0;
      for(var _loc7_ in this.arrCategory)
      {
         _loc2_ = {data: _loc7_, label: this.arrCategory[_loc7_].name};
         this.getComponent().addItem(_loc2_);
         _loc3_.text = _loc2_.label;
         _loc4_ = Math.max(_loc4_, _loc3_.textWidth);
      }
      _loc3_.removeTextField();
      if(_loc4_ > this.category_cb.__get__width() - 25)
      {
         this.category_cb.__set__dropdownWidth(_loc4_ + 25);
      }
      this.getComponent().dispatchEvent({type: "change"});
   }
   function getValue(Void)
   {
      return this.arrCategory[this.getComponent().getValue()];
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
