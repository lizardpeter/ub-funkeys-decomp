package org.papervision3d.materials.utils
{
   import flash.utils.Dictionary;
   import org.papervision3d.core.proto.*;
   
   public class MaterialsList
   {
      
      protected var _materials:Dictionary;
      
      public var materialsByName:Dictionary;
      
      private var _materialsTotal:int;
      
      public function MaterialsList(materials:* = null)
      {
         var i:String = null;
         var name:String = null;
         super();
         this.materialsByName = new Dictionary(true);
         this._materials = new Dictionary(false);
         this._materialsTotal = 0;
         if(materials)
         {
            if(materials is Array)
            {
               for(i in materials)
               {
                  this.addMaterial(materials[i]);
               }
            }
            else if(materials is Object)
            {
               for(name in materials)
               {
                  this.addMaterial(materials[name],name);
               }
            }
         }
      }
      
      public function get numMaterials() : int
      {
         return _materialsTotal;
      }
      
      public function addMaterial(material:MaterialObject3D, name:String = null) : MaterialObject3D
      {
         name = name || material.name || String(material.id);
         this._materials[material] = name;
         this.materialsByName[name] = material;
         ++this._materialsTotal;
         return material;
      }
      
      public function removeMaterial(material:MaterialObject3D) : MaterialObject3D
      {
         if(this._materials[material])
         {
            delete this.materialsByName[this._materials[material]];
            delete this._materials[material];
            var _loc3_:int = int(_materialsTotal - 1);
            _materialsTotal = _loc3_;
         }
         return material;
      }
      
      public function toString() : String
      {
         var m:MaterialObject3D = null;
         var list:String = "";
         for each(m in this.materialsByName)
         {
            list += this._materials[m] + "\n";
         }
         return list;
      }
      
      public function removeMaterialByName(name:String) : MaterialObject3D
      {
         return removeMaterial(getMaterialByName(name));
      }
      
      public function clone() : MaterialsList
      {
         var m:MaterialObject3D = null;
         var cloned:MaterialsList = new MaterialsList();
         for each(m in this.materialsByName)
         {
            cloned.addMaterial(m.clone(),this._materials[m]);
         }
         return cloned;
      }
      
      public function getMaterialByName(name:String) : MaterialObject3D
      {
         return this.materialsByName[name] ? this.materialsByName[name] : this.materialsByName["all"];
      }
   }
}

