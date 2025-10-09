void main()
{
 object oPC=GetPCSpeaker();
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");
 int nXP=GetJournalQuestExperience("j_rndfarm");
 object oItem=GetItemPossessedBy(oPC,sItem);

 if (oItem==OBJECT_INVALID)
  {
   ActionPauseConversation();
   SpeakString("You said you had it. Where is it?");
  }

 else
  {
   DestroyObject(oItem);
   GiveXPToCreature(oPC,nXP);
   GiveGoldToCreature(oPC,1000);
  }
}
