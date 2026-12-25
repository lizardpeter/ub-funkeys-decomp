class controls.popup.distractions.forge.CForgeMenuContainer extends MovieClip
{
   var categoryCBContainer;
   var itemsLBContainer;
   var root_mc;
   var user_cls;
   function CForgeMenuContainer()
   {
      super();
   }
   function init(Void)
   {
      this.root_mc = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT",""));
      this.user_cls = this.root_mc.User;
      this.categoryCBContainer.getComponent().setSelectedIndex(0);
      if(this.categoryCBContainer == null)
      {
         this.createComponents();
      }
      else
      {
         this.updateItemsMenu();
      }
   }
   function updateItemsMenu(Void)
   {
      this.createItems();
   }
   function getItemsNode(__id)
   {
      return this.user_cls.itemsDP_cls.findItem(__id);
   }
   function createComponents(Void)
   {
      this.itemsLBContainer = new controls.menu.elements.CItemsListContainer(this,70,78,46,530);
      this.categoryCBContainer = new controls.menu.elements.CCategoriesListContainer(this,65,41,180,25,0,-1,9000482);
      this.createCategory();
      this.initEvents();
      this.categoryCBContainer.getComponent().setSelectedIndex(0);
      this.onChangeCategory();
   }
   function getCategoryComponent(Void)
   {
      return this.categoryCBContainer;
   }
   function getListContainer(Void)
   {
      return this.itemsLBContainer;
   }
   function getComboBoxComponent(Void)
   {
      return this.getCategoryComponent().getComponent();
   }
   function getListComponent(Void)
   {
      return this.getListContainer().getComponent();
   }
   function clearCategory(Void)
   {
      this.getCategoryComponent().clearComponent();
   }
   function createCategory(Void)
   {
      this.categoryCBContainer.init();
   }
   function onChangeCategory(objEvent)
   {
      this.createItems();
   }
   function createItems()
   {
      var _loc2_ = this.getCategoryComponent().getValue().id;
      this.itemsLBContainer.init(this.user_cls.itemsDP_cls.getItemDPByCategory(_loc2_));
   }
   function updateCounter(id, count, used)
   {
      var _loc4_ = this.user_cls.itemsDP_cls.findItem(id);
      if(_loc4_ == null)
      {
         return undefined;
      }
      var _loc2_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc4_,"total",0);
      var _loc3_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc4_,"used",0);
      if(_loc3_ < 0)
      {
         _loc3_ = 0;
      }
      if(_loc2_ < 0)
      {
         _loc2_ = 0;
      }
      if(count < 0)
      {
         count = 0;
      }
      _loc3_ += used;
      _loc3_ = _loc3_ >= 0 ? _loc3_ : 0;
      _loc3_ = _loc3_ <= 99 ? _loc3_ : 99;
      _loc4_.attributes.used = _loc3_;
      _loc2_ += count;
      _loc2_ = _loc2_ >= 0 ? _loc2_ : 0;
      _loc2_ = _loc2_ <= 99 ? _loc2_ : 99;
      _loc4_.attributes.total = _loc2_;
      this.user_cls.itemsDP_cls.findAndReplaceItemDP({id:id});
   }
   function clearAllUsedItems(Void)
   {
      var _loc7_ = this.user_cls.itemsDP_cls.getItemDPAll();
      var _loc8_ = _loc7_.length;
      var _loc5_ = 0;
      var _loc4_;
      var _loc2_;
      var _loc3_;
      while(_loc5_ < _loc8_)
      {
         _loc4_ = _loc7_[_loc5_];
         if(!(_loc4_ == null || _loc4_.length == 0))
         {
            _loc2_ = 0;
            while(_loc2_ < _loc4_.length)
            {
               _loc3_ = _loc4_.getItemAt(_loc2_);
               _loc3_.xml.attributes.used = 0;
               this.user_cls.itemsDP_cls.replaceItemDP({id:_loc3_.id},_loc3_,_loc2_);
               _loc2_ = _loc2_ + 1;
            }
         }
         _loc5_ = _loc5_ + 1;
      }
   }
   function getItemCurrent(Void)
   {
      var _loc2_ = this.getListContainer().getValue();
      var _loc3_ = this.root_mc.DataMng.getItemData(_loc2_.id);
      return _loc3_;
   }
   function initEvents(Void)
   {
      this.getComboBoxComponent().addEventListener("change",utils.delegate.DelegateX.create(this,this.onChangeCategory));
   }
   function onChangeItem(__cell)
   {
      this._parent.yes_btn._visible = false;
      var _loc2_ = __cell.xml.attributes.total - __cell.xml.attributes.used;
      if(_loc2_ < 1)
      {
         return undefined;
      }
      this._parent.code_mc.onItemSelect(__cell);
   }
}
