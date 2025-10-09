#include "NW_I0_GENERIC"
#include "prc_class_const"

void main()
{
 object oPC=GetFirstPC();
 string sArea=GetTag(GetArea(oPC));
 string sSelf=GetTag(OBJECT_SELF);
 int nZap=d6(6)+24;

 if (sArea != sSelf)
  return;

 if (GetLevelByClass(CLASS_TYPE_SHIFTER, oPC)+GetLevelByClass(CLASS_TYPE_PNP_SHIFTER, oPC)< 1)
  nZap=nZap+(d8(2)+8);

 effect eZap=EffectDamage(nZap);

 if (GetHasEffect(EFFECT_TYPE_POLYMORPH,oPC))
  {
   FloatingTextStringOnCreature("Transformations dependent on magical powers are difficult to maintain here.",oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oPC);
  }
}
