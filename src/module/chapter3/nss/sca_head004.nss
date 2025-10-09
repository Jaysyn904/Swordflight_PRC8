void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetFirstItemInInventory(oPC);
 int nPrice=100;
 int nItem=0;
 int nXP=GetJournalQuestExperience("j_rndfarm")/100;

 while (oItem != OBJECT_INVALID)
  {
   if (GetTag(oItem)=="rndfarmhead001" || GetTag(oItem)=="rndfarmhead002")
    {
     nItem=nItem+1;
     DestroyObject(oItem);
    }

   oItem=GetNextItemInInventory(oPC);
  }

 GiveGoldToCreature(oPC,nPrice*nItem);
 GiveXPToCreature(oPC,nItem*nXP);
}
