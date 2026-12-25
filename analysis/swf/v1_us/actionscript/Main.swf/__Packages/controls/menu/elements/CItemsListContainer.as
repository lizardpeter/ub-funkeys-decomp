class controls.menu.elements.CItemsListContainer
{
   var arrItems;
   var items_lb;
   var left_btn;
   var left_mc;
   var numMenuHeigth;
   var numMenuLivingHeigth;
   var numMenuWidth;
   var objDataSet;
   var owner;
   var right_btn;
   var right_mc;
   function CItemsListContainer(owner)
   {
      this.owner = owner;
      this.arrItems = new Array();
      this.objDataSet = utils.storages.dataSet.CDataSet(utils.storages.CStaticStorage.getData("GAME_DATA"));
      this.numMenuWidth = 46;
      this.numMenuHeigth = 530;
      this.numMenuLivingHeigth = 530;
      this.createElements();
   }
   function createElements(Void)
   {
      this.createComponent();
      this.left_btn = this.owner.left_btn;
      this.right_btn = this.owner.right_btn;
      this.left_mc = this.owner.left_mc;
      this.right_mc = this.owner.right_mc;
      this.owner.onMouseDown = mx.utils.Delegate.create(this,this.onMouseDownFun);
   }
   function createComponent(Void)
   {
      var _loc3_ = 136;
      var _loc2_ = 78;
      this.items_lb.removeMovieClip();
      this.items_lb.removeMovieClip();
      this.items_lb = this.owner.createClassObject(mx.controls.List,"items_lb",this.owner.getNextHighestDepth(),{_x:_loc3_,_y:_loc2_ + this.numMenuWidth + 2});
      this.items_lb.cellRenderer = "mcCell";
      this.items_lb.rowHeight = this.numMenuWidth + 2;
      this.items_lb.setSize(this.numMenuWidth,this.numMenuHeigth);
      this.items_lb.hScrollPolicy = "off";
      this.items_lb.vScrollPolicy = "off";
      this.items_lb._rotation = -90;
      this.items_lb.border_mc._visible = false;
   }
   function init(items_arr, categoryId)
   {
      this.arrItems.splice(0);
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < items_arr.length)
      {
         _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(items_arr[_loc2_],"id","");
         _loc3_ = this.getObjItem(_loc4_,categoryId);
         if(_loc3_ != null)
         {
            this.arrItems.push(this.parseTable(items_arr[_loc2_],_loc3_));
         }
         _loc2_ = _loc2_ + 1;
      }
      this.clearComponent();
      this.setValue();
   }
   function getObjItem(id, categoryId)
   {
      return this.objDataSet.getStaffDataByType(id,categoryId);
   }
   function parseTable(itemNode, item)
   {
      var _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(itemNode,"id","");
      var _loc14_ = utils.xml.CXMLUtils.getAttributeAsNumber(itemNode,"count",0);
      var _loc8_ = utils.xml.CXMLUtils.getAttributeAsNumber(itemNode,"used",0);
      var _loc4_ = item.name;
      var _loc5_ = item.iconurl;
      var _loc11_ = item.frame;
      var _loc9_ = item.type == "0" || item.type == "1";
      var _loc15_ = item.fill;
      var _loc7_ = {id:_loc3_,sName:_loc4_,numItemId:_loc3_,loadId:_loc3_ + _loc14_ * 2,strUrl:_loc5_,count:_loc14_,used:_loc8_,isPaint:_loc9_,frame:_loc11_,fill:_loc15_,main:this.owner};
      return _loc7_;
   }
   function getComponent(Void)
   {
      return this.items_lb;
   }
   function setValue(Void)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrItems.length)
      {
         this.getComponent().addItem(this.arrItems[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
      this.getComponent().vPosition = 0;
   }
   function updateValue(itemNode, categoryId)
   {
      var _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(itemNode,"id","");
      var _loc3_ = this.getObjItem(_loc5_,categoryId);
      var _loc2_ = 0;
      while(_loc2_ < this.arrItems.length)
      {
         if(_loc3_.id == this.arrItems[_loc2_].id)
         {
            _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(itemNode,"id","");
            this.arrItems[_loc2_] = this.parseTable(itemNode,_loc3_);
            this.getComponent().replaceItemAt(_loc2_,this.arrItems[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getValue(index)
   {
      return this.getComponent().getItemAt(this.getComponent().selectedIndex);
   }
   function clearComponent(Void)
   {
      this.getComponent().removeAll();
   }
   function onMouseDownFun(Void)
   {
      if(this.owner.mainClass._currentframe != 10)
      {
         return undefined;
      }
      var _loc2_ = {x:this.owner._xmouse,y:this.owner._ymouse};
      this.owner.localToGlobal(_loc2_);
      var _loc4_ = _loc2_.x;
      var _loc3_ = _loc2_.y;
      if(this.left_mc.hitTest(_loc4_,_loc3_,true))
      {
         this.onLeftBtnPress();
      }
      if(this.right_mc.hitTest(_loc4_,_loc3_,true))
      {
         this.onRightBtnPress();
      }
   }
   function onLeftBtnPress(Void)
   {
      this.getComponent().vPosition = this.getComponent().vPosition - 1;
   }
   function onRightBtnPress(Void)
   {
      this.getComponent().vPosition = this.getComponent().vPosition + 1;
   }
}
