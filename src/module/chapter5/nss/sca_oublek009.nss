void main()
{
 object oPC=GetPCSpeaker();
 object oHead=GetItemPossessedBy(oPC,"wolfhead001");
 int nXP=GetJournalQuestExperience("j_BountyC");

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
   SetLocalInt(GetModule(),"WWOLFHUNT",3);
  }
}
