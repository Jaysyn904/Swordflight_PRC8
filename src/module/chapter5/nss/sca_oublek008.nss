void main()
{
 object oPC=GetPCSpeaker();
 object oHead=GetItemPossessedBy(oPC,"orchead001");
 int nXP=GetJournalQuestExperience("j_bountyB");

 if (!GetIsObjectValid(oHead))
  {
   ActionPauseConversation();
   SpeakString("Where is the head?");
  }

 else
  {
   DestroyObject(oHead);
   GiveGoldToCreature(oPC,20000);
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(GetModule(),"TUGHAUR",3);
  }
}
