void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"zarletter001");
 int nXP=GetJournalQuestExperience("j_kadzialetter");

 if (!GetIsObjectValid(oItem))
  {
   ActionPauseConversation();
   SpeakString("Where is the message?");
  }

 else
  {
   DestroyObject(oItem);
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }
}
