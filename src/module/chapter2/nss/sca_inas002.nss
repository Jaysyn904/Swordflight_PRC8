void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_inasletter");
 object oItem=GetItemPossessedBy(oPC,"tablet002");

 if (!GetIsObjectValid(oItem))
  {
   ActionPauseConversation();
   SpeakString("Where is this tablet you're talking about?");
  }

 else
  {
   GiveXPToCreature(oPC,nXP/2);
   DestroyObject(oItem);
   SetLocalInt(OBJECT_SELF,"QUEST",1);
   DelayCommand(17280.0,SetLocalInt(OBJECT_SELF,"QUEST",2));
  }
}
