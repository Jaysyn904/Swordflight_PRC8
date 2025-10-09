#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetFirstPC();
 object oMinA=GetObjectByTag("obminion101");
 object oMinB=GetObjectByTag("obminion102");
 object oMinC=GetObjectByTag("obminion103");
 object oMinD=GetObjectByTag("obminion104");
 object oMinE=GetObjectByTag("obminion105");
 object oMinF=GetObjectByTag("obminion106");
 object oMinG=GetObjectByTag("obminion107");
 object oMinH=GetObjectByTag("obminion108");
 object oMinI=GetObjectByTag("obminion109");
 object oArea=GetArea(GetObjectByTag("wp_ogrecut001"));
 int nDone=GetLocalInt(oArea,"CUTDONE");
 int nXP=GetJournalQuestExperience("j_ogredungeon");
 int nLevel=GetHitDice(oPC);
 int nReward=(nXP*3)/nLevel;

 if (nDone==2)
  return;

 AddJournalQuestEntry("j_ogredungeon",2,oPC);
 SendMessageToPC(oPC,"You have discovered the truth of the supposedly haunted village.");
 GiveXPToCreature(oPC,nReward);
 SetIsTemporaryEnemy(oPC,oMinA);
 AssignCommand(oMinA,DetermineCombatRound(oPC));
 SetIsTemporaryEnemy(oPC,oMinB);
 AssignCommand(oMinB,DetermineCombatRound(oPC));
 SetIsTemporaryEnemy(oPC,oMinC);
 AssignCommand(oMinC,DetermineCombatRound(oPC));
 SetIsTemporaryEnemy(oPC,oMinD);
 AssignCommand(oMinD,DetermineCombatRound(oPC));
 SetIsTemporaryEnemy(oPC,oMinE);
 AssignCommand(oMinE,DetermineCombatRound(oPC));
 SetIsTemporaryEnemy(oPC,oMinF);
 AssignCommand(oMinF,DetermineCombatRound(oPC));
 SetIsTemporaryEnemy(oPC,oMinG);
 AssignCommand(oMinG,DetermineCombatRound(oPC));
 SetIsTemporaryEnemy(oPC,oMinH);
 AssignCommand(oMinH,DetermineCombatRound(oPC));
 SetIsTemporaryEnemy(oPC,oMinI);
 AssignCommand(oMinI,DetermineCombatRound(oPC));
 SetLocalInt(oArea,"CUTDONE",2);
}
