#include "nw_i0_generic"

void main()
{
 object oPC=GetFirstPC();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oDrgA=GetObjectByTag("duergar102");
 object oDrgB=GetObjectByTag("duergar103");
 object oDrgC=GetObjectByTag("duergar104");
 object oDrgD=GetObjectByTag("duergar105");
 object oDrgE=GetObjectByTag("duergar106");
 object oDrgF=GetObjectByTag("duergar107");
 object oDrgG=GetObjectByTag("duergar108");
 object oDrgH=GetObjectByTag("duergar109");
 object oDrgI=GetObjectByTag("duergar110");
 object oDrgJ=GetObjectByTag("duergar111");
 object oJump=GetObjectByTag("wp_duergar101");
 object oTrig=GetObjectByTag("tg_duergarspk001");
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);
 location lSelf=GetLocation(OBJECT_SELF);

 if (nCount < 1)
  {
   SetIsTemporaryEnemy(oPC,oDrgA);
   AssignCommand(oDrgA,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oDrgB);
   AssignCommand(oDrgB,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oDrgC);
   AssignCommand(oDrgC,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oDrgD);
   AssignCommand(oDrgD,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oDrgE);
   AssignCommand(oDrgE,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oDrgF);
   AssignCommand(oDrgF,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oDrgG);
   AssignCommand(oDrgG,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oDrgH);
   AssignCommand(oDrgH,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oDrgI);
   AssignCommand(oDrgI,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oDrgJ);
   AssignCommand(oDrgJ,DetermineCombatRound());
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   SetLocalString(oTrig,"MYSPEAKER","X");
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   JumpToObject(oJump,TRUE);
   SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
   SetPlotFlag(OBJECT_SELF,FALSE);
   DelayCommand(0.5,SetIsTemporaryEnemy(oPC));
  }
}
