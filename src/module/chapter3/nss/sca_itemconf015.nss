void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetFirstItemInInventory(oPC);
 int nItem=0;
 int nXP=GetJournalQuestExperience("j_dryad");
 int nReward=nXP/8;

 while (oItem != OBJECT_INVALID)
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
   CreateItemOnObject("dryadshield001",oPC);
   GiveXPToCreature(oPC,nReward);
  }

 else
  {
   AssignCommand(oPC,SpeakString("It seems you do not have enough pieces of wood."));
  }
}
