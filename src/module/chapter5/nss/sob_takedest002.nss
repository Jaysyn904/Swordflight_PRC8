//Place in OnInventoryDisturbed Slot.
//Will cause a container to be destroyed when something is removed from it,
//thereby allowing a player to take one and only one item out of it.

void main()
{
 object oPC=GetLastDisturbed();
 location lChest=GetLocation(OBJECT_SELF);
 effect eVis = EffectVisualEffect(VFX_FNF_SMOKE_PUFF);
 int nXP=GetJournalQuestExperience("j_tazakar");

 if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  oPC=GetMaster(oPC);

 if (GetInventoryDisturbType() == INVENTORY_DISTURB_TYPE_REMOVED)
  {
   object oItem = GetFirstItemInInventory();

   while (oItem != OBJECT_INVALID)
    {
     DestroyObject(oItem);
     oItem=GetNextItemInInventory();
    }

    AddJournalQuestEntry("j_tazakar",3,oPC);
    GiveXPToCreature(oPC,nXP);
    ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lChest);
    SetPlotFlag(OBJECT_SELF,FALSE);
    DestroyObject(OBJECT_SELF);
  }
}
