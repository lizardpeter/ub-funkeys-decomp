class controls.menu.CMenuContainer extends MovieClip
{
   var arrItems;
   var categoryCBContainer;
   var itemsLBContainer;
   var mainClass;
   var mcRBin;
   var objDataSet;
   var objFill;
   var owner;
   var xmlMenu;
   function CMenuContainer(Void)
   {
      super();
   }
   function init(mainClass, xmlData)
   {
      this.owner = mainClass.owner;
      this.mainClass = mainClass;
      this.xmlMenu = xmlData;
      this.arrItems = new Array();
      this.objDataSet = utils.storages.dataSet.CDataSet(utils.storages.CStaticStorage.getData("GAME_DATA"));
      this.parseXML(this.xmlMenu);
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
   function parseXML(xmlNode)
   {
      if(xmlNode == undefined)
      {
         return undefined;
      }
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(xmlNode,"items",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc5_,"item",true);
      var _loc2_ = 0;
      var _loc4_;
      while(_loc2_ < _loc3_.length)
      {
         _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(_loc3_[_loc2_],"id","");
         this.arrItems[_loc4_] = _loc3_[_loc2_];
         _loc2_ = _loc2_ + 1;
      }
   }
   function updateItemsMenu(Void)
   {
      this.arrItems = new Array();
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(this.xmlMenu,"items",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc5_,"item",true);
      var _loc2_ = 0;
      var _loc4_;
      while(_loc2_ < _loc3_.length)
      {
         _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(_loc3_[_loc2_],"id","");
         this.arrItems[_loc4_] = _loc3_[_loc2_];
         _loc2_ = _loc2_ + 1;
      }
      this.createItems();
   }
   function getXML(Void)
   {
      return this.xmlMenu;
   }
   function getItems(Void)
   {
      return this.arrItems;
   }
   function createComponents(Void)
   {
      this.itemsLBContainer = new controls.menu.elements.CItemsListContainer(this);
      this.categoryCBContainer = new controls.menu.elements.CCategoriesListContainer(this);
      this.objFill = new controls.menu.elements.CFillObject(this.owner,this.getComboBoxComponent());
      this.initIvent();
      this.createCategory();
   }
   function createFillObject(objItem)
   {
      if(this.objFill.getMcFill() != null)
      {
         this.objFill.deleteObgect();
      }
      this.objFill.createObject(objItem);
   }
   function getFillObject(Void)
   {
      return this.objFill;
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
   function clearItems(Void)
   {
      this.getListContainer().clearComponent();
   }
   function createCategory(Void)
   {
      this.categoryCBContainer.init(this.arrItems);
   }
   function onChangeCategory(objEvent)
   {
      this.createItems();
   }
   function createItems()
   {
      var _loc2_ = this.getCategoryComponent().getValue().id;
      this.itemsLBContainer.init(this.arrItems,_loc2_);
   }
   function updateCounter(id, count, used)
   {
      var _loc3_ = this.arrItems[id];
      var _loc4_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc3_,"count",0);
      var _loc2_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc3_,"used",0);
      if(_loc2_ < 0)
      {
         _loc2_ = 0;
      }
      _loc2_ = _loc2_ + used >= 0 ? _loc2_ + used : 0;
      _loc3_.attributes.used = _loc2_;
      if(_loc4_ < _loc2_)
      {
         _loc4_ = _loc2_;
      }
      _loc3_.attributes.count = _loc4_ + count >= 0 ? _loc4_ + count : 0;
      this.getListContainer().updateValue(_loc3_,this.getCategoryComponent().getValue().id);
   }
   function clearAllUsedItems(Void)
   {
      var _loc2_;
      for(var _loc3_ in this.arrItems)
      {
         _loc2_ = this.arrItems[_loc3_];
         _loc2_.attributes.used = 0;
      }
   }
   function updateImage(Void)
   {
   }
   function getItemCurrent(Void)
   {
      var _loc2_ = this.getListContainer().getValue();
      var _loc3_ = this.objDataSet.getStaffData(_loc2_.id);
      return _loc3_;
   }
   function initIvent(Void)
   {
      this.getComboBoxComponent().addEventListener("change",mx.utils.Delegate.create(this,this.onChangeCategory));
   }
   function onChangeItem(objItem)
   {
      if(!utils.storages.CStaticStorage.getData("isLivingRoom"))
      {
         return undefined;
      }
      var _loc4_ = objItem.count - objItem.used;
      if(_loc4_ < 1)
      {
         this.mainClass.showMessage("You have no more items of this type.");
         return undefined;
      }
      this.mainClass.setSecurity(true);
      var _loc3_ = this.objDataSet.getStaffData(objItem.numItemId);
      this.createFillObject(_loc3_);
   }
   function showItemName(__mes)
   {
      this.mainClass.showMessage(__mes);
   }
   function onReleaseTable(objEvent)
   {
      var _loc3_ = this.objFill.getMcFill();
      var _loc4_ = this.getItemCurrent().strType;
      var _loc2_ = this.getItemCurrent().fill;
   }
   function onLoadClick(Void)
   {
      this.mainClass.onLoadClick();
   }
   function onClearClick(Void)
   {
      this.mainClass.onClearClick();
   }
   function onSaveClick(Void)
   {
      this.mainClass.onSaveClick();
   }
   function onMyStaffClick(Void)
   {
   }
   function getRBin(Void)
   {
      return this.mcRBin;
   }
}
