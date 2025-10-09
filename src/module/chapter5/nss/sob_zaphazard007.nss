//shoots holy beams at nearby targets

#include "X0_I0_SPELLS"

void main()
{
 object oArea=GetArea(OBJECT_SELF);

 //Make it simple to activate or de-activate through scripting elsewhere
 if (GetLocalInt(OBJECT_SELF,"DEACTIVATE")==TRUE)
  return;

 // Only active if PC is in area.
 if(GetArea(GetFirstPC()) != oArea)
  return;

 location lSelf=GetLocation(OBJECT_SELF);
 float fSize=15.0;
 object oTarget=GetFirstObjectInShape(SHAPE_SPHERE,fSize,lSelf);
 effect eBeam=EffectBeam(VFX_BEAM_HOLY,OBJECT_SELF,BODY_NODE_CHEST);
 int nDamage=d6(9);
 effect eDamage=EffectDamage(nDamage,DAMAGE_TYPE_DIVINE);
 int nActive=GetLocalInt(OBJECT_SELF,"ACTIVATED");

 while(GetIsObjectValid(oTarget))
  {
   if (GetObjectType(oTarget)==OBJECT_TYPE_CREATURE && GetIsEnemy(oTarget))
    {
     ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oTarget,2.0);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oTarget);
     DelayCommand(2.0,ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE));
    }

   oTarget=GetNextObjectInShape(SHAPE_SPHERE,fSize,lSelf);
  }
}
