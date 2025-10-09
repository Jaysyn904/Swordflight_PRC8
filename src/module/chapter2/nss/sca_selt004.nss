void main()
{
 object oPC=GetPCSpeaker();
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");
 object oItem=GetItemPossessedBy(oPC,sItem);
 int nXP=GetJournalQuestExperience("j_seltemple");

 if (!GetIsObjectValid(oItem))
  {
   ActionPauseConversation();
   SpeakString("Where is the paper?");
  }

 else
  {
   DestroyObject(oItem);
   GiveXPToCreature(oPC,nXP);
   AddJournalQuestEntry("j_seltemple",7,oPC);
  }
}
