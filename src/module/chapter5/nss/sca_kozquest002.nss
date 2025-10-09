void main()
{
 object oPC=GetPCSpeaker();
 object oKoz=GetItemPossessedBy(oPC,"kozahidol001");
 int nXP=GetJournalQuestExperience("j_kozquest");

 if (!GetIsObjectValid(oKoz))
  {
   ActionPauseConversation();
   SpeakString("What did you do with the idol?");
  }

 else
  {
   DestroyObject(oKoz);
   AddJournalQuestEntry("j_kozquest",8,oPC);
   AddJournalQuestEntry("j_tazakar",1,oPC);
   GiveXPToCreature(oPC,nXP);
   GiveGoldToCreature(oPC,3000);
   CreateItemOnObject("kozjump001",oPC);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }
}
