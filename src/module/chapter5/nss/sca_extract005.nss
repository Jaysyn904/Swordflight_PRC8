#include "NW_I0_SPELLS"

void main()
{
 location lSelf=GetLocation(OBJECT_SELF);
 int nDMG=60+d6(6);
 effect eExplode=EffectVisualEffect(VFX_FNF_FIREBALL);
 effect eVis=EffectVisualEffect(VFX_IMP_FLAME_M);
 float fDelay;
 int nDamage;
 effect eDam;

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eExplode,lSelf);

 object oTarget=GetFirstObjectInShape(SHAPE_SPHERE, RADIUS_SIZE_HUGE, lSelf, TRUE, OBJECT_TYPE_CREATURE);

 while (GetIsObjectValid(oTarget))
  {
   fDelay = GetDistanceBetweenLocations(lSelf, GetLocation(oTarget))/20;
   nDamage = GetReflexAdjustedDamage(nDMG, oTarget, GetSpellSaveDC(), SAVING_THROW_TYPE_FIRE);
   eDam = EffectDamage(nDamage, DAMAGE_TYPE_FIRE);

   if(nDamage > 0)
    {
     DelayCommand(fDelay, ApplyEffectToObject(DURATION_TYPE_INSTANT, eDam, oTarget));
     DelayCommand(fDelay, ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oTarget));
    }

   oTarget = GetNextObjectInShape(SHAPE_SPHERE, RADIUS_SIZE_HUGE, lSelf, TRUE, OBJECT_TYPE_CREATURE);
  }

 SpeakString("The barrels explode in a fireball.");
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_scorch001",lSelf);
 SetPlotFlag(OBJECT_SELF,FALSE);
 DelayCommand(1.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(TRUE),OBJECT_SELF));
}
