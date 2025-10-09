#include "x2_inc_switches"
#include "prc_inc_racial"

void main()
{
 int nEvent=GetUserDefinedItemEventNumber();
 object oHealed=GetItemActivator();
 int nCon=GetAbilityModifier(ABILITY_CONSTITUTION,oHealed);
 //int nConBonus=nCon*3;
 int nRnd=Random(76);
 int nHeal=125+nRnd;
 //int nBase=100+nRnd;
 //int nHealAmount=nBase+nConBonus;
 int nRace=MyPRCGetRacialType(oHealed);
 effect eVis=EffectVisualEffect(VFX_IMP_HARM);
 effect eHeal=EffectHeal(nHeal);
 effect eHit=EffectDamage(nHeal,DAMAGE_TYPE_NEGATIVE);

 if (nEvent == X2_ITEM_EVENT_ACTIVATE)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oHealed);

   if (nRace==RACIAL_TYPE_UNDEAD)
    ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oHealed);

   else
    ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oHealed);
  }
}
