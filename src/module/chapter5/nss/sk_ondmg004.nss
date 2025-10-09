#include "prc_inc_racial"

void main()
{
 object oSelf=OBJECT_SELF;
 object oOrb=GetObjectByTag("pl_tombd004");
 effect eVisA=EffectVisualEffect(VFX_IMP_HEALING_G);
 effect eVisB=EffectVisualEffect(VFX_IMP_NEGATIVE_ENERGY);
 effect eVisC=EffectVisualEffect(VFX_FNF_LOS_EVIL_10);
 int nHeal=36+d8(4);
 effect eHeal=EffectHeal(nHeal);
 int nHit=nHeal/4;
 effect eHitA=EffectDamage(nHit,DAMAGE_TYPE_MAGICAL);
 effect eHitB=EffectHeal(nHit);
 float fSize=10.0;
 object oTarget=GetFirstObjectInShape(SHAPE_SPHERE, fSize, GetLocation(oSelf));

 if (GetLocalInt(oOrb,"DEACTIVATE")==FALSE)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oSelf);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oSelf);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisC,oSelf);

   while(GetIsObjectValid(oTarget))
    {
     if (GetObjectType(oTarget)==OBJECT_TYPE_CREATURE && MyPRCGetRacialType(oTarget) != RACIAL_TYPE_UNDEAD)
      {
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oTarget);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oTarget);
      }

     else if (GetObjectType(oTarget)==OBJECT_TYPE_CREATURE && MyPRCGetRacialType(oTarget) == RACIAL_TYPE_UNDEAD)
      {
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oTarget);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oTarget);
      }

     oTarget=GetNextObjectInShape(SHAPE_SPHERE, fSize, GetLocation(oSelf));
    }

   SpeakString("A burst of Negative Energy explodes in the vicinity of the guardian, healing it.");
  }

 ExecuteScript("nw_c2_default6",oSelf);
}
