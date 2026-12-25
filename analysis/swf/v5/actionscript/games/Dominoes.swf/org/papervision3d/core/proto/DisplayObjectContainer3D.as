package org.papervision3d.core.proto
{
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   import org.papervision3d.core.log.PaperLogger;
   import org.papervision3d.objects.DisplayObject3D;
   
   public class DisplayObjectContainer3D extends EventDispatcher
   {
      
      protected var _childrenByName:Object;
      
      public var root:DisplayObjectContainer3D;
      
      private var _childrenTotal:int;
      
      protected var _children:Dictionary;
      
      public function DisplayObjectContainer3D()
      {
         super();
         this._children = new Dictionary(false);
         this._childrenByName = new Dictionary(true);
         this._childrenTotal = 0;
      }
      
      private function findChildByName(name:String, parent:DisplayObject3D = null) : DisplayObject3D
      {
         var child:DisplayObject3D = null;
         var obj:DisplayObject3D = null;
         parent ||= DisplayObject3D(this);
         if(!parent)
         {
            return null;
         }
         if(parent.name == name)
         {
            return parent;
         }
         for each(child in parent.children)
         {
            obj = findChildByName(name,child);
            if(obj)
            {
               return obj;
            }
         }
         return null;
      }
      
      public function getChildByName(name:String, recursive:Boolean = false) : DisplayObject3D
      {
         if(recursive)
         {
            return findChildByName(name);
         }
         return this._childrenByName[name];
      }
      
      override public function toString() : String
      {
         return childrenList();
      }
      
      public function addChildren(parent:DisplayObject3D) : DisplayObjectContainer3D
      {
         var child:DisplayObject3D = null;
         for each(child in parent.children)
         {
            parent.removeChild(child);
            this.addChild(child);
         }
         return this;
      }
      
      public function get numChildren() : int
      {
         return this._childrenTotal;
      }
      
      public function removeChild(child:DisplayObject3D) : DisplayObject3D
      {
         if(Boolean(child) && Boolean(_children[child]))
         {
            delete _childrenByName[this._children[child]];
            delete _children[child];
            child.parent = null;
            child.root = null;
            var _loc3_:int = int(_childrenTotal - 1);
            _childrenTotal = _loc3_;
            return child;
         }
         return null;
      }
      
      public function removeChildByName(name:String) : DisplayObject3D
      {
         return removeChild(getChildByName(name));
      }
      
      public function addChild(child:DisplayObject3D, name:String = null) : DisplayObject3D
      {
         if(child.parent)
         {
            PaperLogger.error("DisplayObjectContainer.addChild : DisplayObject3D already has a parent, ie is already added to scene.");
         }
         name = name || child.name || String(child.id);
         this._children[child] = name;
         this._childrenByName[name] = child;
         ++this._childrenTotal;
         child.parent = this;
         child.root = this.root;
         return child;
      }
      
      public function childrenList() : String
      {
         var name:String = null;
         var list:String = "";
         for(name in this._children)
         {
            list += name + "\n";
         }
         return list;
      }
      
      public function get children() : Object
      {
         return this._childrenByName;
      }
   }
}

