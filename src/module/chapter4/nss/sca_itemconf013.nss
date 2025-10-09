void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetFirstItemInInventory(oPC);
 int nItem=0;
 //int nXP=GetJournalQuestExperience("j_dryad");
 int nReward=100; //nXP/8;
 int nCount;

 while (oItem != OBJECT_INVALID && nItem < 3)
  {
   if (GetTag(oItem)=="feywood001")
    {
     nItem=nItem+1;
     DestroyObject(oItem);
    }

   oItem=GetNextItemInInventory(oPC);
  }

 if (nItem > 2)
  {
   CreateItemOnObject("dryadclub001",oPC);
   GiveXPToCreature(oPC,nReward);
  }

 else
  {
   AssignCommand(oPC,SpeakString("It seems you do not have enough pieces of wood."));
  }
}
