void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(GetPCSpeaker(),"kadartifact007");
 int nXP=GetJournalQuestExperience("j_ruins");

 if(GetIsObjectValid(oItem))
  {
   DestroyObject(oItem);
   GiveGoldToCreature(oPC,100);
   GiveXPToCreature(oPC,nXP);
  }

 else
  {
   ActionPauseConversation();
   ActionSpeakString("You said you had an artifact. Where is it?");
  }
}
