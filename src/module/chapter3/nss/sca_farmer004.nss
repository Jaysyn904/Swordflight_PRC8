void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_orcraid");
 int nGold=GetLocalInt(OBJECT_SELF,"GOLDTAKE");
 int nQuest=GetLocalInt(GetArea(OBJECT_SELF),"COWFOUND");

 if (nQuest==2)
  {
   GiveGoldToCreature(oPC,nGold);
   GiveXPToCreature(oPC,nXP+25);
  }

 else
  {
   GiveGoldToCreature(oPC,nGold/2);
   GiveXPToCreature(oPC,nXP);
  }

 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
