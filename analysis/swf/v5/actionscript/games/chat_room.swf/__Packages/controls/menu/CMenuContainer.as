class controls.menu.CMenuContainer extends MovieClip
{
   var btnClearRoom;
   var btnLoadRoom;
   var btnSaveRoom;
   var categoryCBContainer;
   var claer_str;
   var fontSize_n;
   var itemsLBContainer;
   var load_str;
   var mainClass;
   var mcRBin;
   var objFill;
   var owner;
   var root;
   var save_str;
   var user_cls;
   var xmlMenu;
   function CMenuContainer(Void)
   {
      super();
   }
   function initLabels(Void)
   {
      this.load_str = this._parent._parent.MsgMng.getMsgById("label_load");
      this.save_str = this._parent._parent.MsgMng.getMsgById("label_save");
      this.claer_str = this._parent._parent.MsgMng.getMsgById("label_clear");
      this.fontSize_n = 13;
   }
   function init(mainClass, xmlData)
   {
      this.owner = mainClass.owner;
      this.mainClass = mainClass;
      this.xmlMenu = xmlData;
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.user_cls = this.root.User;
      this.categoryCBContainer.getComponent().setSelectedIndex(0);
      if(this.categoryCBContainer == null)
      {
         this.createComponents();
      }
      else
      {
         this.updateItemsMenu();
      }
      var _loc6_ = new Array(this.load_str,this.save_str,this.claer_str);
      var _loc2_ = this.createTextField("tmp_txt",this.getNextHighestDepth(),-100,-100,50,22);
      var _loc4_ = new TextFormat();
      _loc4_.font = "DefFont_b";
      this.fontSize_n = _loc4_.size = 13;
      _loc2_.setNewTextFormat(_loc4_);
      _loc2_.embedFonts = true;
      var _loc5_ = 0;
      var _loc3_;
      while(_loc5_ < _loc6_.length)
      {
         _loc4_ = _loc2_.getTextFormat();
         _loc2_.text = _loc6_[_loc5_];
         _loc3_ = this.fontSize_n;
         while(_loc3_ >= 8)
         {
            if(_loc2_.textWidth <= _loc2_.width - 2)
            {
               break;
            }
            this.fontSize_n = this.fontSize_n - 1;
            _loc4_.size = this.fontSize_n;
            _loc2_.setTextFormat(_loc4_);
            _loc3_ = _loc3_ - 1;
         }
         _loc5_ = _loc5_ + 1;
      }
      _loc2_.removeTextField();
   }
   function updateItemsMenu(Void)
   {
      this.createItems();
   }
   function getXML(Void)
   {
      return this.xmlMenu;
   }
   function getItemsNode(__id)
   {
      return this.user_cls.itemsDP_cls.findItem(__id);
   }
   function createComponents(Void)
   {
      this.itemsLBContainer = new controls.menu.elements.CItemsListContainer(this);
      this.categoryCBContainer = new controls.menu.elements.CCategoriesListContainer(this);
      this.objFill = new controls.menu.elements.CFillObject(this.owner,this.getComboBoxComponent());
      this.initEvents();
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
      var _loc3_ = this.root.DataMng.getItemData(_loc2_.id);
      return _loc3_;
   }
   function initEvents(Void)
   {
      this.getComboBoxComponent().addEventListener("change",mx.utils.Delegate.create(this,this.onChangeCategory));
   }
   function onChangeItem(__cell)
   {
      var _loc2_ = this.root.screenMng_mc.getTop();
      if(!utils.storages.CStaticStorage.getData("isLivingRoom") && !utils.storages.CStaticStorage.getData("isGarage") || _loc2_.type == "crib_chat")
      {
         return undefined;
      }
      var _loc4_ = __cell.xml.attributes.total - __cell.xml.attributes.used;
      var _loc5_;
      if(_loc4_ < 1)
      {
         _loc5_ = this.root.DataMng.getMessageData("no_items").message;
         this.mainClass.showMessage(_loc5_);
         return undefined;
      }
      this.mainClass.setSecurity(true);
      var _loc3_ = __cell.item;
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
   function setLabelForMe(__btn, __txt, __state)
   {
      if(this.load_str == null)
      {
         this.initLabels();
      }
      var _loc3_ = __txt.getTextFormat();
      _loc3_.font = "DefFont_b";
      __txt.setTextFormat(_loc3_);
      __txt.setNewTextFormat(_loc3_);
      __txt.embedFonts = true;
      switch(__btn)
      {
         case this.btnLoadRoom:
            __txt.text = this.load_str;
            break;
         case this.btnClearRoom:
            __txt.text = this.claer_str;
            break;
         case this.btnSaveRoom:
            __txt.text = this.save_str;
      }
      _loc3_ = __txt.getTextFormat();
      _loc3_.size = this.fontSize_n;
      __txt.setTextFormat(_loc3_);
      __txt._y = (__txt.height - 2 - __txt.textHeight) / 2;
      false;
   }
   function setVisibleBtn(__bln)
   {
      if(utils.storages.CStaticStorage.getData("IS_CRIB_CHAT") && __bln)
      {
         __bln = false;
      }
      this.btnLoadRoom._visible = __bln;
      this.btnClearRoom._visible = __bln;
      this.btnSaveRoom._visible = __bln;
   }
}
