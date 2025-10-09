void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetFirstItemInInventory(oPC);
 int nHead=0;
 int nReward=GetJournalQuestExperience("j_gaduish");

 while (oItem != OBJECT_INVALID)
  {
   if (GetTag(oItem)=="slavehead001")
    {
     DestroyObject(oItem);
     nHead=nHead+1;
    }

   oItem=GetNextItemInInventory(oPC);
  }

 GiveGoldToCreature(oPC,(nHead*25));
 GiveXPToCreature(oPC,(nHead*nReward));
 TakeGoldFromCreature(nHead*25,OBJECT_SELF,TRUE);
}
