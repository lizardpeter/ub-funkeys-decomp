package org.papervision3d.core.proto
{
   import org.papervision3d.Papervision3D;
   import org.papervision3d.core.log.PaperLogger;
   import org.papervision3d.materials.utils.MaterialsList;
   import org.papervision3d.objects.DisplayObject3D;
   
   public class SceneObject3D extends DisplayObjectContainer3D
   {
      
      public var objects:Array;
      
      public var materials:MaterialsList;
      
      public function SceneObject3D()
      {
         super();
         this.objects = new Array();
         this.materials = new MaterialsList();
         PaperLogger.info(Papervision3D.NAME + " " + Papervision3D.VERSION + " (" + Papervision3D.DATE + ")\n");
         this.root = this;
      }
      
      override public function removeChild(child:DisplayObject3D) : DisplayObject3D
      {
         super.removeChild(child);
         for(var i:int = 0; i < this.objects.length; i++)
         {
            if(this.objects[i] === child)
            {
               this.objects.splice(i,1);
               return child;
            }
         }
         return child;
      }
      
      override public function addChild(child:DisplayObject3D, name:String = null) : DisplayObject3D
      {
         var newChild:DisplayObject3D = super.addChild(child,name ? name : child.name);
         child.scene = this;
         child.parent = null;
         this.objects.push(newChild);
         return newChild;
      }
   }
}

