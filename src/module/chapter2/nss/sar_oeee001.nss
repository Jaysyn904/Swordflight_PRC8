void main()
{
 object oPC=GetEnteringObject();
 object oRatA=GetObjectByTag("eerat001");
 object oRatB=GetObjectByTag("eerat002");
 effect eDeath=EffectDeath();

 if (!GetIsPC(oPC))
  return;

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDeath,oRatA);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDeath,oRatB);
}
