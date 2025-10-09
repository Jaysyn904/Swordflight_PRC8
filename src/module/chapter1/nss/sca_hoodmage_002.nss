void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(GetPCSpeaker(),"zatbook001");
 int nXP=GetJournalQuestExperience("j_zatbook");

 if(GetIsObjectValid(oItem))
  {
   DestroyObject(oItem);
   GiveGoldToCreature(oPC,750);
   GiveXPToCreature(oPC,nXP+50);  //6: 75, 5-4: 50
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }

 else
  {
   ActionPauseConversation();
   ActionSpeakString("I thought you had the book. Where is it?");
  }
}
