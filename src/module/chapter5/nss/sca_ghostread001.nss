void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_ghostread");
 object oBook=GetItemPossessedBy(oPC,"bgbook001");

 if (oBook==OBJECT_INVALID)
  {
   SpeakString("Where's the book? You said you had it.");
   ActionPauseConversation();
  }

 else
  {
   DestroyObject(oBook);
   CreateItemOnObject("bgbook002",oPC);
   AddJournalQuestEntry("j_ghostread",3,oPC);
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }
}
