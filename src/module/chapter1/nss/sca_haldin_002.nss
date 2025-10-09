void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(GetPCSpeaker(),"zatbook001");
 int nXP=GetJournalQuestExperience("j_zatbook");

 if(GetIsObjectValid(oItem))
  {
   DestroyObject(oItem);
   GiveGoldToCreature(oPC,350);
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }

 else
  {
   ActionPauseConversation();
   ActionSpeakString("You said you had the book. Where is it?");
  }
}
