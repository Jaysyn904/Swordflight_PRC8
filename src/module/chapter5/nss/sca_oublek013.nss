void main()
{
 object oPC=GetPCSpeaker();
 object oHead=GetItemPossessedBy(oPC,"thiefhead001");
 int nXP=GetJournalQuestExperience("j_BountyF");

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
   SetLocalInt(GetModule(),"STHIEFHUNT",4);
  }
}
