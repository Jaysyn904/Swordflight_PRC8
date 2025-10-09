void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetFirstItemInInventory(oPC);
 int nBarrel=0;
 int nReward=GetJournalQuestExperience("j_water");

 while (oItem != OBJECT_INVALID)
  {
   if (GetTag(oItem)=="waterbarrel001")
    {
     DestroyObject(oItem);
     nBarrel=nBarrel+1;
    }

   oItem=GetNextItemInInventory(oPC);
  }

 GiveGoldToCreature(oPC,(nBarrel*nReward));
 GiveXPToCreature(oPC,(nBarrel*(nReward/2)));

}
