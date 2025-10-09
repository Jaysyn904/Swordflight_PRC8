#include "nw_i0_generic"

void main()
{
 object oPC=GetFirstPC();
 object oSkel=GetNearestObjectByTag("zagskel101");
 effect eJump=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 location lSelf=GetLocation(OBJECT_SELF);
 location lJump=GetLocation(GetObjectByTag("wp_dumppt001"));
 object oChest=GetNearestObjectByTag("pl_zagchest001");

 SetPlotFlag(oSkel,FALSE);
 AssignCommand(oSkel,SetIsTemporaryEnemy(oPC));
 AssignCommand(oSkel,DetermineCombatRound());
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eJump,lSelf);
 DelayCommand(0.5,JumpToLocation(lJump));
 CreateTrapOnObject(TRAP_BASE_TYPE_DEADLY_NEGATIVE,oChest,STANDARD_FACTION_HOSTILE,"sob_disarm001");
 AddJournalQuestEntry("j_zagash",6,oPC);
}
