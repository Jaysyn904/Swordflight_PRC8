void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_inasletter");
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");
 object oItem=GetItemPossessedBy(oPC,sItem);

 if (!GetIsObjectValid(oItem))
  {
   ActionPauseConversation();
   SpeakString("Where is this letter you're talking about?");
  }

 else
  {
   GiveXPToCreature(oPC,nXP/3);
   DestroyObject(oItem);
  }
}
