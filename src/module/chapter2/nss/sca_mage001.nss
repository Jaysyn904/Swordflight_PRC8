void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetFirstItemInInventory(oPC);
 int nJXP=GetJournalQuestExperience("j_seagull");
 int nItem=0;

 while (oItem != OBJECT_INVALID)
  {
   if (GetTag(oItem)=="feather001")
    {
     nItem=nItem+1;
     DestroyObject(oItem);
    }

   oItem=GetNextItemInInventory(oPC);
  }

 int nIXP=5*nItem;
 int nReward=nJXP+nIXP;

 GiveGoldToCreature(oPC,nReward);
 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
