void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_perform");
 int nPerform=GetLocalInt(OBJECT_SELF,"PERFORM");
 int nReward=(nXP/4)*3;
 int nBonus;

 GiveXPToCreature(oPC,nReward);
 GiveGoldToCreature(oPC,2500);

 if (nPerform==1 || nPerform==4)
  {
   SendMessageToPC(oPC,"No Bonus XP and Gold for Bardic talent displayed by PC.");
  }

 else if (nPerform==2)
  {
   SendMessageToPC(oPC,"Bonus XP and Gold for Bardic talent displayed by PC:");
   GiveXPToCreature(oPC,nXP/2);
   GiveGoldToCreature(oPC,500);
  }

 else
  {
   SendMessageToPC(oPC,"Bonus XP and Gold for Bardic talent displayed by PC:");
   GiveXPToCreature(oPC,nXP/4);
   GiveGoldToCreature(oPC,250);
  }

 SetLocalInt(OBJECT_SELF,"PCTALK",4);
}
