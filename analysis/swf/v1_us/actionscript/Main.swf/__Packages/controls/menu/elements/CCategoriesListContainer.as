class controls.menu.elements.CCategoriesListContainer
{
   var arrCategory;
   var arrItems;
   var category_cb;
   var objDataSet;
   var owner;
   function CCategoriesListContainer(owner)
   {
      this.owner = owner;
      this.arrItems = new Array();
      this.arrCategory = new Array();
      this.objDataSet = utils.storages.dataSet.CDataSet(utils.storages.CStaticStorage.getData("GAME_DATA"));
      this.createElements();
   }
   function createElements(Void)
   {
      this.category_cb = this.owner.createClassObject(mx.controls.ComboBox,"category_cb",this.owner.getNextHighestDepth(),{_x:22,_y:34});
      this.category_cb.setSize(185,25);
   }
   function init(items_arr)
   {
      this.category_cb.text_mc.border_mc._alpha = 0;
      this.category_cb.border_mc._alpha = 0;
      this.category_cb.setStyle("fontSize",10);
      this.arrItems = items_arr;
      this.arrCategory.splice(0);
      this.arrCategory = this.objDataSet.getCategoriesAll();
      this.clearComponent();
      this.setValue();
   }
   function getComponent(Void)
   {
      return this.category_cb;
   }
   function setValue(Void)
   {
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this.arrCategory.length)
      {
         _loc3_ = this.parseTable(_loc2_);
         this.getComponent().addItem(_loc3_);
         _loc2_ = _loc2_ + 1;
      }
      this.getComponent().dispatchEvent({type:"change"});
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
   function parseTable(index)
   {
      var _loc2_ = {data:index,label:this.arrCategory[index].name};
      return _loc2_;
   }
}
