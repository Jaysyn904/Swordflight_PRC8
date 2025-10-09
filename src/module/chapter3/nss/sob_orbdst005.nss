void main()
{
 object oTarget=GetLastDamager();
 int nHitA=GetDamageDealtByType(DAMAGE_TYPE_ACID);
 int nHitC=GetDamageDealtByType(DAMAGE_TYPE_COLD);
 int nHitD=GetDamageDealtByType(DAMAGE_TYPE_DIVINE);
 int nHitE=GetDamageDealtByType(DAMAGE_TYPE_ELECTRICAL);
 int nHitF=GetDamageDealtByType(DAMAGE_TYPE_FIRE);
 int nHitM=GetDamageDealtByType(DAMAGE_TYPE_MAGICAL);
 int nHitN=GetDamageDealtByType(DAMAGE_TYPE_NEGATIVE);
 int nHitP=GetDamageDealtByType(DAMAGE_TYPE_POSITIVE);
 int nHitS=GetDamageDealtByType(DAMAGE_TYPE_SONIC);
 int nHitBD=GetDamageDealtByType(DAMAGE_TYPE_BASE_WEAPON);
 effect eVis=EffectVisualEffect(VFX_IMP_SUNSTRIKE);
 effect eRay=EffectBeam(VFX_BEAM_HOLY,OBJECT_SELF,BODY_NODE_CHEST);
 /*int nHitPR=GetDamageDealtByType(DAMAGE_TYPE_PIERCING);
 /int nHitB=GetDamageDealtByType(DAMAGE_TYPE_BLUDGEONING);
 /int nHitSL=GetDamageDealtByType(DAMAGE_TYPE_SLASHING);

 if (nHitB > 0)
  ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHitB,DAMAGE_TYPE_BLUDGEONING),oTarget);

 if (nHitPR > 0)
  ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHitPR,DAMAGE_TYPE_PIERCING),oTarget);

 if (nHitSL > 0)
  ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHitSL,DAMAGE_TYPE_SLASHING),oTarget);*/

 if (nHitA > 0)
  ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHitA,DAMAGE_TYPE_ACID),oTarget);

 if (nHitC > 0)
  ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHitC,DAMAGE_TYPE_COLD),oTarget);

 if (nHitD > 0)
  ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHitD,DAMAGE_TYPE_DIVINE),oTarget);

 if (nHitE > 0)
  ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHitE,DAMAGE_TYPE_ELECTRICAL),oTarget);

 if (nHitF > 0)
  ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHitF,DAMAGE_TYPE_FIRE),oTarget);

 if (nHitM > 0)
  ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHitM,DAMAGE_TYPE_MAGICAL),oTarget);

 if (nHitN > 0)
  ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHitN,DAMAGE_TYPE_NEGATIVE),oTarget);

 if (nHitP > 0)
  ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHitP,DAMAGE_TYPE_POSITIVE),oTarget);

 if (nHitS > 0)
  ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHitS,DAMAGE_TYPE_SONIC),oTarget);

 if (nHitBD > 0)
  {
   switch(d3())
    {
     case 1:
     ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHitBD/2,DAMAGE_TYPE_BLUDGEONING),oTarget);
     break;

     case 2:
     ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHitBD/2,DAMAGE_TYPE_PIERCING),oTarget);
     break;

     case 3:
     ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHitBD/2,DAMAGE_TYPE_SLASHING),oTarget);
     break;
    }
  }

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eRay,oTarget,1.7);
 SpeakString("The orb seems able to reflect damage dealt to it!");
}
