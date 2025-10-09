void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_portalb");
 object oUrn=GetItemPossessedBy(oPC,"goldbox001");

 if (oUrn==OBJECT_INVALID)
  {
   SpeakString("Where is my urn?");
   ActionPauseConversation();
  }

 else
  {
   AddJournalQuestEntry("j_portalb",3,oPC);
   GiveXPToCreature(oPC,nXP);
   GiveGoldToCreature(oPC,25000);
   DestroyObject(oUrn);
   SetLocalInt(OBJECT_SELF,"PCTALK",3);
  }
}
