#include "s_library001"
void main()
{
 object oPC=GetPCSpeaker();
 string sDest=GetLocalString(OBJECT_SELF,"MYJUMP");
 object oDest=GetObjectByTag(sDest);
 location lDest=GetLocation(oDest);
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);

 FullJump(oPC,lDest);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lDest);
}
