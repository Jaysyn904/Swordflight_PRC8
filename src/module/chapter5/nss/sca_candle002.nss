void main()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 int nXP=GetJournalQuestExperience("j_candlekeep");
 int nBonus=60000/nLevel;
 int nReward=nXP+nBonus;
 object oDoor=GetObjectByTag("dr_candlekeep001");
 object oBook=GetItemPossessedBy(oPC,"candlebook001");
 object oIJump=GetObjectByTag("wp_ulcast004");
 location lIJump=GetLocation(oIJump);
 object oIzad=GetObjectByTag("izado001");

 if (!GetIsObjectValid(oBook))
  {
   SpeakString("Where is the book?");
   ActionPauseConversation();
  }

 else
  {
   DestroyObject(oBook);
   SetLocked(oDoor,FALSE);
   DelayCommand(0.3,AssignCommand(oDoor,ActionOpenDoor(oDoor)));
   AddJournalQuestEntry("j_candlekeep",10,oPC);
   AddJournalQuestEntry("j_zefad",1,oPC);
   SendMessageToPC(oPC,"You have finally gained access to the great library of Candlekeep!");
   GiveXPToCreature(oPC,nReward);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   AssignCommand(oIzad,JumpToLocation(lIJump));
   SetLocalInt(oIzad,"PCTALK",6);
  }
}
