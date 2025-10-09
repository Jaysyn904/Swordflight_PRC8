//Handles golem machine puzzle
//Place in OnDisturbed Slot of Golem Machine

void main()
{
 object oPC=GetLastUsedBy();
 object oArea=GetArea(OBJECT_SELF);
 object oChest=GetObjectByTag("ruinchest205");
 object oItem=GetInventoryDisturbItem();
 int nMach=GetLocalInt(oArea,"GOLMACHPUZ");
 string sChunk=GetTag(oItem);
 string sSelf=GetStringRight(GetTag(OBJECT_SELF),3);
 string sCheck="golchunk"+sSelf;
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);

 if (nMach >= 3)
  return;

 if (GetInventoryDisturbType() == INVENTORY_DISTURB_TYPE_REMOVED
     && sChunk == sCheck)
  {
   SetLocalInt(oArea,"GOLMACHPUZ",nMach-1);
  }

 else if (GetInventoryDisturbType() == INVENTORY_DISTURB_TYPE_ADDED
          && sChunk == sCheck && nMach < 2)
  {
   PlaySound("al_mg_jacobs1");
   SpeakString("The machine clicks and whirs when the golem part is placed in it. You have found the right piece for this machine.");
   SetLocalInt(oArea,"GOLMACHPUZ",nMach+1);
  }

 else if (GetInventoryDisturbType() == INVENTORY_DISTURB_TYPE_ADDED
          && sChunk == sCheck && nMach == 2)
  {
   SetLocked(oChest,FALSE);
   AssignCommand(oChest,PlaySound("gui_picklockopen"));
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oChest);
   FloatingTextStringOnCreature("You hear a click as the nearby chest unlocks.",oPC);
   GiveXPToCreature(oPC,50);
   SetLocalInt(oArea,"GOLMACHPUZ",nMach+1);
  }

}
