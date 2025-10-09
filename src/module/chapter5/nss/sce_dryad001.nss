#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_fey");
 object oDryadA=GetObjectByTag("evildryad101");
 object oDryadB=GetObjectByTag("evildryad102");
 object oDryadC=GetObjectByTag("evildryad103");
 object oDryadD=GetObjectByTag("evildryad104");
 object oDryadE=GetObjectByTag("evildryad105");
 object oRockA=GetObjectByTag("pl_feyrock001");
 object oRockB=GetObjectByTag("pl_feyrock006");
 object oRockC=GetObjectByTag("pl_feyrock007");
 object oRockD=GetObjectByTag("pl_feyrock008");
 location lFogA=GetLocation(GetObjectByTag("wp_dryadfog001"));
 location lFogB=GetLocation(GetObjectByTag("wp_dryadfog002"));
 location lFogC=GetLocation(GetObjectByTag("wp_dryadfog003"));
 location lFogD=GetLocation(GetObjectByTag("wp_dryadfog004"));
 effect eCloud=EffectAreaOfEffect(AOE_PER_FOGACID,"ss_acidfog001","ss_acidfog002","ss_acidfog003");

 SetPlotFlag(oDryadA,FALSE);
 SetIsTemporaryEnemy(oPC,oDryadA);
 AssignCommand(oDryadA,DetermineCombatRound());
 SetPlotFlag(oDryadB,FALSE);
 SetIsTemporaryEnemy(oPC,oDryadB);
 AssignCommand(oDryadB,DetermineCombatRound());
 SetPlotFlag(oDryadC,FALSE);
 SetIsTemporaryEnemy(oPC,oDryadC);
 AssignCommand(oDryadC,DetermineCombatRound());
 SetPlotFlag(oDryadD,FALSE);
 SetIsTemporaryEnemy(oPC,oDryadD);
 AssignCommand(oDryadD,DetermineCombatRound());
 SetPlotFlag(oDryadE,FALSE);
 SetIsTemporaryEnemy(oPC,oDryadE);
 AssignCommand(oDryadE,DetermineCombatRound());
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 SignalEvent(oRockA,EventUserDefined(100));
 SignalEvent(oRockB,EventUserDefined(100));
 SignalEvent(oRockC,EventUserDefined(100));
 SignalEvent(oRockD,EventUserDefined(100));
 ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloud,lFogA,120.0);
 ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloud,lFogB,120.0);
 ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloud,lFogC,120.0);
 ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloud,lFogD,120.0);
 FloatingTextStringOnCreature("As the Dryads attack, clouds of acid burst out of the floor, and some of the boulders about transform into elementals.",oPC);
 SetLocalInt(GetModule(),"DRYADATTACK",1);
 GiveXPToCreature(oPC,nXP/3);
}
