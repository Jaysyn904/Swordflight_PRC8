void main()
{
 object oPC=GetLastDisturbed();
 object oItem=GetInventoryDisturbItem();
 int nType=GetInventoryDisturbType();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nDone=GetLocalInt(OBJECT_SELF,"LOCK");
 int nAsc=GetAssociateType(oPC);
 string sDoor=GetLocalString(OBJECT_SELF,"MYDOOR");
 object oDoor=GetObjectByTag(sDoor);
 effect eVis=EffectVisualEffect(VFX_FNF_DISPEL);

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED)
  return;

 if (nDone > 0)
  SpeakString("The door has already been opened. There is nothing to be gained by placing further objects on the pedestal.");

 else if (sTag=="NW_IT_MSMLMISC17" || sTag=="demonheart002" || sTag=="devafeather001" || sTag=="beholdeye001" || sTag=="phylactshard001")
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,OBJECT_SELF);
   DestroyObject(oItem);
   SetLocked(oDoor,FALSE);
   DelayCommand(0.5,PlaySound("gui_picklockopen"));
   DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_KNOCK),oDoor));
   DelayCommand(1.0,AssignCommand(oDoor,ActionOpenDoor(oDoor)));
   SetLocalInt(OBJECT_SELF,"LOCK",1);
   SpeakString("This object vanishes in a burst of magical energy when placed on the pedestal,and unseals the door.");
   GiveXPToCreature(oPC,100);
  }

 else
  SpeakString("Placing this object on the pedestal has no effect. Apparently something else is requried.");
}
