//Adjust PC's alignment for special theft
void main()
{
 object oPC=GetLastDisturbed();
 int nType=GetInventoryDisturbType();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oItem=GetInventoryDisturbItem();
 int nXP=GetJournalQuestExperience("j_thiefA");
 int nAsc=GetAssociateType(oPC);

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (GetIsPC(oPC) && nType==INVENTORY_DISTURB_TYPE_REMOVED && nDone==FALSE
     && GetTag(oItem)=="magiccloth001")
  {
   AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
   FloatingTextStringOnCreature("You have stolen something.",oPC);
   AddJournalQuestEntry("j_thiefA",2,oPC);
   GiveXPToCreature(oPC,nXP/2);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
