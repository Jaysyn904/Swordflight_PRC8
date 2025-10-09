void main()
{
 object oPC=GetPCSpeaker();
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");
 object oItem=GetItemPossessedBy(oPC,sItem);
 int nXP=GetJournalQuestExperience("j_wgloves");

 if (!GetIsObjectValid(oItem))
  {
   SpeakString("Where are the gloves?");
   ActionPauseConversation();
  }

 else
  {
   GiveXPToCreature(oPC,nXP);
   GiveGoldToCreature(oPC,50);
   DestroyObject(oItem);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }
}
