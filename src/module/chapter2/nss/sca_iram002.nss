void main()
{
 object oPC=GetPCSpeaker();
 object oItemA=GetItemPossessedBy(oPC,"monkitemx001");
 object oItemB=GetItemPossessedBy(oPC,"monkitemx002");
 object oItemC=GetItemPossessedBy(oPC,"monkitemx003");
 object oItemD=GetItemPossessedBy(oPC,"monkitemx004");
 int nXP=GetJournalQuestExperience("j_monk");

 if (!GetIsObjectValid(oItemA))
 {
  ActionPauseConversation();
  AssignCommand(oPC,SpeakString("You no longer have the indicated item."));
 }

 else
  {
   if (GetIsObjectValid(oItemB))
    {
     SetPlotFlag(oItemB,FALSE);
    }

   if (GetIsObjectValid(oItemB))
    {
     SetPlotFlag(oItemC,FALSE);
    }

   if (GetIsObjectValid(oItemB))
    {
     SetPlotFlag(oItemD,FALSE);
    }

   SetPlotFlag(oItemA,FALSE);
   DestroyObject(oItemA);
   GiveXPToCreature(oPC,nXP/2);
  }
}
