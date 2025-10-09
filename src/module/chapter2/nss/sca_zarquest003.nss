void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_inasletter");
 object oItem=GetItemPossessedBy(oPC,"inaspaper002");

 if (!GetIsObjectValid(oItem))
  {
   ActionPauseConversation();
   SpeakString("Where's the packet?");
  }

 else
  {
   DestroyObject(oItem);
   GiveXPToCreature(oPC,nXP);
   GiveGoldToCreature(oPC,75);
   SetLocalInt(OBJECT_SELF,"PCTALK",4);
   SetLocalInt(OBJECT_SELF,"INASTALK",0);
  }
}
