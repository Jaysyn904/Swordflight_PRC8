void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_tyrring");
 object oItemA=GetItemPossessedBy(oPC,"tyrringpiece001");
 object oItemB=GetItemPossessedBy(oPC,"tyrringpiece002");
 //int nCount=GetLocalInt(OBJECT_SELF,"RINGCOUNT");
 //SetLocalInt(OBJECT_SELF,"RINGCOUNT",nCount+1);

 if (GetIsObjectValid(oItemA))
  {
   DestroyObject(oItemA);
   GiveXPToCreature(oPC,nXP/4);
   GiveGoldToCreature(oPC,nXP);
  }

 else if (GetIsObjectValid(oItemB))
  {
   DestroyObject(oItemB);
   GiveXPToCreature(oPC,nXP/4);
   GiveGoldToCreature(oPC,nXP);
  }

 else
  {
   ActionPauseConversation();
   SpeakString("Where is the ring piece?");
  }
}
