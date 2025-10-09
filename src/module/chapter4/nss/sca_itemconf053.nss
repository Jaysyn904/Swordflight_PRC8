void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetFirstItemInInventory(oPC);
 int nItem=0;
 int nXP=GetJournalQuestExperience("j_stormthrow");
 int nReward;
 string sMessage;

 if (GetHasFeat(FEAT_GOOD_AIM,oPC))
  {
   nReward=(nXP*6)+d100()+75;
   sMessage="Storm Thrower has been reconstructed. You get the sense that accomplishing this has earned you special favor with the deities of the halfling people.";
  }

 else
  {
   nReward=nXP+75;
   sMessage="Storm Thrower has been reconstructed.";
  }

 while (oItem != OBJECT_INVALID)
  {
   if (GetTag(oItem)=="hlfbowpart001")
    {
     nItem=nItem+1;
     DestroyObject(oItem);
    }

   oItem=GetNextItemInInventory(oPC);
  }

 if (nItem > 2)
  {
   AddJournalQuestEntry("j_stormthrow",4,oPC);
   CreateItemOnObject("hlfstorm008",oPC);
   SendMessageToPC(oPC,sMessage);
   GiveXPToCreature(oPC,nReward);
  }

 else
  {
   AssignCommand(oPC,SpeakString("You no longer have all the required components."));
  }
}
