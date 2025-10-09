void main()
{
 object oTarget=GetFirstInPersistentObject(OBJECT_SELF);

 while(GetIsObjectValid(oTarget))
  {
   int nType=GetObjectType(oTarget);

   if (nType == OBJECT_TYPE_CREATURE)
    {
     int nGood=GetGoodEvilValue(oTarget);
     int nLaw=GetLawChaosValue(oTarget);
     int nChaos=(100-nLaw)/5;
     int nHit=nGood+nChaos;
     effect eHit=EffectDamage(nHit,DAMAGE_TYPE_MAGICAL);
     effect eVis=EffectVisualEffect(VFX_IMP_NEGATIVE_ENERGY);

     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);

     if (GetIsPC(oTarget))
      SendMessageToPC(oTarget,"Writhing Tendrils of energy strike at you.");
    }

   oTarget=GetNextInPersistentObject(OBJECT_SELF);
  }
}
