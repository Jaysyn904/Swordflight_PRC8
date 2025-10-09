#include "nw_i0_generic"

void main()
{
 object oPC=GetFirstPC();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oDrgA=GetObjectByTag("xvart102");
 object oDrgB=GetObjectByTag("xvart103");
 object oDrgC=GetObjectByTag("xvart104");
 object oDrgD=GetObjectByTag("xvart105");
 object oDrgE=GetObjectByTag("xvart106");
 object oDrgF=GetObjectByTag("xvart107");
 object oDrgG=GetObjectByTag("xvart108");
 object oDrgH=GetObjectByTag("xvart109");
 object oDrgI=GetObjectByTag("xvart110");
 object oDrgJ=GetObjectByTag("xvart111");
 object oJump=GetObjectByTag("wp_xvart101");
 object oTrig=GetObjectByTag("tg_xvartspk001");
 //effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_UNDEAD);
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
