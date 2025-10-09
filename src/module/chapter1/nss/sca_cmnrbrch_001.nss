void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(GetPCSpeaker(),"brooch001");
 int nXP=GetJournalQuestExperience("j_brooch");

 if(GetIsObjectValid(oItem))
  {
   DestroyObject(oItem);
   GiveGoldToCreature(oPC,33);
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"PCTALK",0);
  }

 else
  {
   ActionPauseConversation();
   ActionSpeakString("You said you had the brooch. Where is it?");
  }
}
