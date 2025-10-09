void main()
{
 object oTarget=GetFirstInPersistentObject(OBJECT_SELF);

 while(GetIsObjectValid(oTarget))
  {
   int nType=GetObjectType(oTarget);

   if (nType == OBJECT_TYPE_CREATURE)
    {
     int nAlign=GetAlignmentGoodEvil(oTarget);
     int nGood=GetGoodEvilValue(oTarget);
     //int nLaw=GetLawChaosValue(oTarget)/5;
     int nHitA=nGood; //+(nGood/4); //+nLaw;
     int nHitB=d6(3)+3;
     effect eHitA=EffectDamage(nHitA,DAMAGE_TYPE_DIVINE);
     effect eVis=EffectVisualEffect(VFX_IMP_NEGATIVE_ENERGY);

     if (nAlign==ALIGNMENT_GOOD)
      nHitB=nHitB*2;

     effect eHitB=EffectDamage(nHitB,DAMAGE_TYPE_NEGATIVE);

     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);

     if (nAlign != ALIGNMENT_EVIL)
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oTarget);

     if (GetIsPC(oTarget) && nAlign != ALIGNMENT_EVIL)
      SendMessageToPC(oTarget,"Writhing Tendrils of energy strike at you.");

     else if (GetIsPC(oTarget))
      SendMessageToPC(oTarget,"Writhing Tendrils of energy move as if to strike at you, but then retreat, apparently determining you not to be a sutiable target for some reason.");
    }

   oTarget=GetNextInPersistentObject(OBJECT_SELF);
  }
}
