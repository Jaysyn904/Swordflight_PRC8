void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetFirstItemInInventory(oPC);
 int nItem=0;
 //int nXP=GetJournalQuestExperience("j_dryad");
 //int nReward=100; //nXP/8;

 while (oItem != OBJECT_INVALID && nItem < 3)
  {
   if (GetTag(oItem)=="feywood001")
    {
     nItem=nItem+1;
     DestroyObject(oItem);
    }

   oItem=GetNextItemInInventory(oPC);
  }
}
