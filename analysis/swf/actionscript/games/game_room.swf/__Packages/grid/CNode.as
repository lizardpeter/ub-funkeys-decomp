class grid.CNode extends Object
{
   var busy;
   var closed;
   var d;
   var f;
   var g;
   var h;
   var objects;
   var parent;
   var path;
   var x;
   var y;
   function CNode(__x, __y)
   {
      super();
      this.x = __x;
      this.y = __y;
      this.init();
   }
   function init(Void)
   {
      this.busy = false;
      this.path = false;
      this.d = 0;
      this.g = 0;
      this.h = 0;
      this.f = 0;
      this.closed = false;
      this.parent = null;
      this.objects = false;
   }
}
