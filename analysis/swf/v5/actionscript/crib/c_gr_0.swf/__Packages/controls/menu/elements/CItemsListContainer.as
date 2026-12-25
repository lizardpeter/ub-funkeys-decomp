class controls.menu.elements.CItemsListContainer
{
   var arrItems;
   var items_lb;
   var left_btn;
   var left_mc;
   var moveTime_num;
   var move_bln;
   var numMenuHeigth;
   var numMenuLivingHeigth;
   var numMenuWidth;
   var numMenuX;
   var numMenuY;
   var owner;
   var right_btn;
   var right_mc;
   var root;
   function CItemsListContainer(owner, __x, __y, __w, __h)
   {
      this.owner = owner;
      this.arrItems = new Array();
      this.numMenuWidth = __w != null ? __w : 46;
      this.numMenuHeigth = __h != null ? __h : 530;
      this.numMenuX = __x;
      this.numMenuY = __y;
      this.numMenuLivingHeigth = __h != null ? __h : 530;
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.move_bln = false;
      this.createElements();
   }
   function createElements(Void)
   {
      this.createComponent();
      this.left_btn = this.owner.left_btn;
      this.right_btn = this.owner.right_btn;
      this.left_mc = this.owner.left_mc;
      this.right_mc = this.owner.right_mc;
      this.left_btn.onPress = mx.utils.Delegate.create(this,this.onLeftBtnPress);
      this.right_btn.onPress = mx.utils.Delegate.create(this,this.onRightBtnPress);
      this.left_btn.onRelease = mx.utils.Delegate.create(this,this.onBtnRelease);
      this.right_btn.onRelease = mx.utils.Delegate.create(this,this.onBtnRelease);
      this.left_btn.onReleaseOutside = mx.utils.Delegate.create(this,this.onBtnRelease);
      this.right_btn.onReleaseOutside = mx.utils.Delegate.create(this,this.onBtnRelease);
   }
   function createComponent(Void)
   {
      var _loc3_ = this.numMenuX != null ? this.numMenuX : 136;
      var _loc2_ = this.numMenuY != null ? this.numMenuY : 78;
      this.items_lb.removeMovieClip();
      this.items_lb.removeMovieClip();
      delete this.items_lb;
      this.items_lb = this.owner.createClassObject(mx.controls.List,"items_lb",this.owner.getNextHighestDepth(),{_x:_loc3_,_y:_loc2_ + this.numMenuWidth + 2});
      this.items_lb.cellRenderer = "mcCell";
      this.items_lb.rowHeight = this.numMenuWidth + 2;
      this.items_lb.setSize(this.numMenuWidth,this.numMenuHeigth);
      this.items_lb.hScrollPolicy = "off";
      this.items_lb.vScrollPolicy = "off";
      this.items_lb._rotation = -90;
      this.items_lb.border_mc._visible = false;
      this.items_lb.tabEnabled = false;
   }
   function init(__arr)
   {
      this.createComponent();
      _global.setTimeout(this,"updateDP",100,__arr);
   }
   function updateDP(__arr)
   {
      this.items_lb.dataProvider = __arr;
      this.items_lb.vPosition = 0;
   }
   function getObjItem(id)
   {
      return this.root.DataMng.getItemData(id);
   }
   function getComponent(Void)
   {
      return this.items_lb;
   }
   function getValue(index)
   {
      return this.getComponent().getItemAt(this.getComponent().selectedIndex);
   }
   function onLeftBtnPress(Void)
   {
      if(this.move_bln)
      {
         return undefined;
      }
      this.move_bln = true;
      this.moveMenu(-1);
   }
   function onRightBtnPress(Void)
   {
      if(this.move_bln)
      {
         return undefined;
      }
      this.move_bln = true;
      this.moveMenu(1);
   }
   function onBtnRelease(Void)
   {
      this.root.cteateTempFocus();
      this.move_bln = false;
      _global.clearTimeout(this.moveTime_num);
      this.moveTime_num = null;
   }
   function moveMenu(__num)
   {
      if(!this.move_bln)
      {
         _global.clearTimeout(this.moveTime_num);
         this.moveTime_num = null;
         return undefined;
      }
      this.getComponent().vPosition = this.getComponent().vPosition + __num;
      this.moveTime_num = _global.setTimeout(this,"moveMenu",200,__num);
   }
}
