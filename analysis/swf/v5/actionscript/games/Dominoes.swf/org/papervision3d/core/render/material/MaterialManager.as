package org.papervision3d.core.render.material
{
   import flash.utils.Dictionary;
   import org.papervision3d.core.proto.MaterialObject3D;
   import org.papervision3d.core.render.data.RenderSessionData;
   
   public class MaterialManager
   {
      
      private static var instance:MaterialManager;
      
      private var materials:Dictionary;
      
      public function MaterialManager()
      {
         super();
         if(instance)
         {
            throw new Error("Only 1 instance of materialmanager allowed");
         }
         init();
      }
      
      public static function getInstance() : MaterialManager
      {
         if(!instance)
         {
            instance = new MaterialManager();
         }
         return instance;
      }
      
      public static function unRegisterMaterial(material:MaterialObject3D) : void
      {
         getInstance()._unRegisterMaterial(material);
      }
      
      public static function registerMaterial(material:MaterialObject3D) : void
      {
         getInstance()._registerMaterial(material);
      }
      
      private function init() : void
      {
         materials = new Dictionary(true);
      }
      
      private function _unRegisterMaterial(material:MaterialObject3D) : void
      {
         delete materials[material];
      }
      
      public function updateMaterialsAfterRender(renderSessionData:RenderSessionData) : void
      {
         var um:IUpdateAfterMaterial = null;
         var m:* = undefined;
         for(m in materials)
         {
            if(m is IUpdateAfterMaterial)
            {
               um = m as IUpdateAfterMaterial;
               um.updateAfterRender(renderSessionData);
            }
         }
      }
      
      private function _registerMaterial(material:MaterialObject3D) : void
      {
         materials[material] = true;
      }
      
      public function updateMaterialsBeforeRender(renderSessionData:RenderSessionData) : void
      {
         var um:IUpdateBeforeMaterial = null;
         var m:* = undefined;
         for(m in materials)
         {
            if(m is IUpdateBeforeMaterial)
            {
               um = m as IUpdateBeforeMaterial;
               if(um.isUpdateable())
               {
                  um.updateBeforeRender(renderSessionData);
               }
            }
         }
      }
   }
}

