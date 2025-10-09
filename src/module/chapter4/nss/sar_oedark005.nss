void main()
{
 object oPC=GetEnteringObject();
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 object oThrax=GetObjectByTag("thrax001");
 effect eResA=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_ACID,3));
 effect eResB=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_COLD,3));
 effect eResC=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_ELECTRICAL,3));
 effect eResD=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_FIRE,3));
 effect eResE=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_SONIC,3));
 effect eResF=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_MAGICAL,2));


 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eResA,oThrax);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eResB,oThrax);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eResC,oThrax);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eResD,oThrax);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eResE,oThrax);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eResF,oThrax);
 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
