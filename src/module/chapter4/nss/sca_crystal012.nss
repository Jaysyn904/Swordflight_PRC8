#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 object oZcloak=GetItemPossessedBy(oZar,"zarcloak001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 effect eEnhance=EffectVisualEffect(VFX_FNF_ELECTRIC_EXPLOSION);

 if (nDone==FALSE)
  {
   IPSafeAddItemProperty(oZcloak,ItemPropertyHaste());
   IPSafeAddItemProperty(oZcloak,ItemPropertySkillBonus(SKILL_PERFORM,12));
   GiveXPToCreature(oPC,25);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   DelayCommand(3.0,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eEnhance,GetLocation(oZar)));
  }
}
