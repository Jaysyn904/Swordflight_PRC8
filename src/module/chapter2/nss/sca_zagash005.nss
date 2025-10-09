#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 object oZag=GetObjectByTag("zagash001");
 int nScale=GetModuleXPScale()-2;
 effect eJump=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 location lZag=GetLocation(oZag);
 location lJump=GetLocation(GetObjectByTag("wp_dumppt001"));

 ClearAllActions();
 FireHenchman(oPC,oZag);
 SetPlotFlag(oZag,TRUE);
 SetModuleXPScale(nScale);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 AddJournalQuestEntry("j_zagash",5,oPC);
 GiveXPToCreature(oPC,300);

 DelayCommand(1.5,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eJump,lZag));
 DelayCommand(1.5,AssignCommand(oZag,JumpToLocation(lJump)));
 DelayCommand(1.5,SendMessageToPC(oPC,"Zagash teleports away, and the pedestal, some magical support having been removed, breaks apart."));
 DestroyObject(OBJECT_SELF,2.5);
}
