void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);
 int nQuest=GetLocalInt(oArea,"COWFOUND");
 int nXP=GetJournalQuestExperience("j_orcraid");

 if (nQuest < 1)
  {
   SendMessageToPC(oPC,"You have found Sebbie the cow.");
   GiveXPToCreature(oPC,nXP/2);
   SetLocalInt(oArea,"COWFOUND",1);
  }
}
