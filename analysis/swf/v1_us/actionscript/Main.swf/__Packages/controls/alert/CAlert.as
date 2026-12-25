class controls.alert.CAlert extends MovieClip
{
   var back_btn;
   var btnNo;
   var btnOk;
   var mainObj;
   var noFunction;
   var okFunction;
   var paramFun;
   var txtMes;
   function CAlert()
   {
      super();
      _global.setTimeout(this,"initEvents",100);
   }
   function initEvents(Void)
   {
      this.btnOk.onRelease = this.onOkClick;
      this.btnNo.onRelease = this.onNoClick;
   }
   function showAlert(mes, objMain, okF, noF, param)
   {
      this.initBg();
      this.okFunction = okF;
      this.noFunction = noF;
      this.mainObj = objMain;
      this.paramFun = param;
      this.txtMes.text = mes;
      this._visible = true;
   }
   function initBg(Void)
   {
      this.back_btn._width = this._parent._width;
      this.back_btn._height = this._parent._height;
      this.back_btn._x = - this._x;
      this.back_btn._y = - this._y;
   }
   function hideAlert(Void)
   {
      this._visible = false;
      this.okFunction = null;
      this.noFunction = null;
      this.txtMes.text = "";
   }
   function onOkClick(Void)
   {
      this._parent.mainObj[this._parent.okFunction](this._parent.paramFun);
      this._parent.hideAlert();
   }
   function onNoClick(Void)
   {
      this._parent.mainObj[this._parent.noFunction];
      this._parent.hideAlert();
   }
}
