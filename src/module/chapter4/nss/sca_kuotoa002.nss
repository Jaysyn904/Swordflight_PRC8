void main()
{
 object oPC=GetPCSpeaker();
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");
 object oItem=GetItemPossessedBy(oPC,sItem);
 //int nXP=GetJournalQuestExperience("j_kuoorb");
 //int nGold=GetLocalInt(OBJECT_SELF,"GOLDREWARD");
 object oBox=GetObjectByTag("pl_ablchest001");

 if (!GetIsObjectValid(oItem))
  {
   SpeakString("Where is the orb? You said you had it.");
   ActionPauseConversation();
  }

 else
  {
   DestroyObject(oItem);
   CreateItemOnObject("xerxorb001",oBox);
   //GiveXPToCreature(oPC,nXP);
   //GiveGoldToCreature(oPC,nGold);
  }
}
