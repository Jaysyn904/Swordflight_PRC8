//Heavily Modified version of NW_S0_AcidFogC.nss (On Heartbeat)

#include "X0_I0_SPELLS"

void main()
{
 int nHit=d4(6);
 int nDC=25;

 if (d3()==3)
  {
   nHit=nHit+d8(2);
   nDC=nDC+d10();
  }

 effect eVis=EffectVisualEffect(VFX_IMP_FROST_S);
 effect eSlw=EffectSlow();
 object oTarget=GetFirstInPersistentObject(OBJECT_SELF);
 int nFort;
 effect eDmg;

 while(GetIsObjectValid(oTarget))
  {
   if (spellsIsTarget(oTarget,SPELL_TARGET_STANDARDHOSTILE,GetAreaOfEffectCreator()))
    {
     nFort=FortitudeSave(oTarget,nDC,SAVING_THROW_TYPE_COLD);

     if (nFort > 0)
      nHit=nHit/2;

     eDmg=EffectDamage(nHit,DAMAGE_TYPE_COLD);

     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDmg,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSlw,oTarget,6.0);
    }

   oTarget=GetNextInPersistentObject(OBJECT_SELF);
  }
}
