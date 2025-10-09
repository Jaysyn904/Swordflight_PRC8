void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"zatbook002");
 int nXP=GetJournalQuestExperience("j_zatlab");

 if (!GetIsObjectValid(oItem))
  {
   SpeakString("Where are they?");
   ActionPauseConversation();
  }

 else
  {
   DestroyObject(oItem);
   GiveXPToCreature(oPC,nXP/2);
   SetLocalInt(OBJECT_SELF,"PCTALK",5);
  }
}
