void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"roguestone001");
 int nXP=GetJournalQuestExperience("j_dark");

 if (oItem==OBJECT_INVALID)
  {
   ActionPauseConversation();
   SpeakString("You said you had it. Where is it?");
  }

 else
  {
   DestroyObject(oItem);
   GiveXPToCreature(oPC,nXP/3);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }
}
