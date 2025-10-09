#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 int nCombat=GetLocalInt(OBJECT_SELF,"COMBAT");
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 location lJump=GetLocation(GetObjectByTag("wp_narcneen001"));
 location lSelf=GetLocation(OBJECT_SELF);
 object oFoeA=GetObjectByTag("golshield101");
 object oFoeB=GetObjectByTag("mustardjelly101");
 object oFoeC=GetObjectByTag("mustardjelly102");
 object oFoeD=GetObjectByTag("mustardjelly103");
 object oFoeE=GetObjectByTag("mustardjelly104");

 if (nCombat==TRUE)
  {
   SetPlotFlag(OBJECT_SELF,FALSE);
   SetIsTemporaryEnemy(oPC);
   DetermineCombatRound();
   DelayCommand(1.0,SpeakString("NW_I_WAS_ATTACKED", TALKVOLUME_SILENT_TALK));
  }

 else if (nCombat==FALSE)
  {
   DeleteLocalString(GetObjectByTag("tg_narcneen001"),"MYSPEAKER");
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   DelayCommand(0.5,AssignCommand(OBJECT_SELF,JumpToLocation(lJump)));
   SpeakString("Narcillicus Harwilliger Neen teleports away.");
   SetIsTemporaryEnemy(oPC,oFoeA);
   AssignCommand(oFoeA,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oFoeB);
   AssignCommand(oFoeB,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oFoeC);
   AssignCommand(oFoeC,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oFoeD);
   AssignCommand(oFoeD,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oFoeE);
   AssignCommand(oFoeE,DetermineCombatRound());
   DelayCommand(4.0,SetPlotFlag(OBJECT_SELF,FALSE));
   DelayCommand(4.0,SetIsTemporaryEnemy(oPC));
   AddJournalQuestEntry("j_narcneen",1,oPC);
  }
}
