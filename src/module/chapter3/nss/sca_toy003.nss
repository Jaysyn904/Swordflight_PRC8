void main()
{
 object oPC=GetPCSpeaker();
 object oToy=GetItemPossessedBy(oPC,"toy003");
 int nXP=GetJournalQuestExperience("j_toy");

 if (!GetIsObjectValid(oToy))
  {
   ActionPauseConversation();
   SpeakString("Where's my toy?");
  }

 else
  {
   DestroyObject(oToy);
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }
}
