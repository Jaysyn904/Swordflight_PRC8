void main()
{
 object oPC=GetPCSpeaker();
 object oItemA=GetItemPossessedBy(oPC,"lute001");
 object oItemB=GetItemPossessedBy(oPC,"quartzblue001");
 object oItemC=GetItemPossessedBy(oPC,"X3_IT_WYVERNBLD");
 int nXP=GetJournalQuestExperience("j_lute");

 if (!GetIsObjectValid(oItemA) || !GetIsObjectValid(oItemB) || !GetIsObjectValid(oItemC))
  {
   SpeakString("You seem to be missing something.");
   ActionPauseConversation();
  }

 else
  {
   DestroyObject(oItemA);
   DestroyObject(oItemB);
   DestroyObject(oItemC);
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"PCTALK",6);
  }
}
