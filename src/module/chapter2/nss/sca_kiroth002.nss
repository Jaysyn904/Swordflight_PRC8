void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"rathacbook001");
 int nXP=GetJournalQuestExperience("j_poet");

 if (!GetIsObjectValid(oItem))
   {
    SpeakString("Wait. Where is the book? What have you done with it?");
    ActionPauseConversation();
   }

 else
  {
   DestroyObject(oItem);
   GiveXPToCreature(oPC,nXP);
   GiveGoldToCreature(oPC,350);
  }
}
