void main()
{
 object oEnter=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oRefer=GetObjectByTag("pl_drgslock001");
 object oProtectA;
 object oProtectB;
 object oProtectC;
 object oProtectD;
 effect eSlash=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_SLASHING,100));
 effect ePierce=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_PIERCING,100));
 effect eBludgeon=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_BLUDGEONING,100));
 effect eDivine=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_DIVINE,100));
 effect eAcid=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_ACID,100));
 effect eCold=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_COLD,100));
 effect eElectrical=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_ELECTRICAL,100));
 effect eFire=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_FIRE,100));
 effect eMagical=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_MAGICAL,100));
 effect eNegative=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_NEGATIVE,100));
 effect ePositive=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_POSITIVE,100));
 effect eSonic=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_SONIC,100));
 int nRnd=Random(4)+1;

 if (!GetIsPC(oEnter))
  return;

 if (nDone==TRUE)
  return;

 if (nRnd==1)
  {
   oProtectA=GetNearestObjectByTag("pl_drgsprotect001",oRefer,1);
   oProtectB=GetNearestObjectByTag("pl_drgsprotect001",oRefer,2);
   oProtectC=GetNearestObjectByTag("pl_drgsprotect001",oRefer,3);
   oProtectD=GetNearestObjectByTag("pl_drgsprotect001",oRefer,4);
  }

 else if (nRnd==2)
  {
   oProtectA=GetNearestObjectByTag("pl_drgsprotect001",oRefer,2);
   oProtectB=GetNearestObjectByTag("pl_drgsprotect001",oRefer,3);
   oProtectC=GetNearestObjectByTag("pl_drgsprotect001",oRefer,4);
   oProtectD=GetNearestObjectByTag("pl_drgsprotect001",oRefer,1);
  }

 else if (nRnd==3)
  {
   oProtectA=GetNearestObjectByTag("pl_drgsprotect001",oRefer,3);
   oProtectB=GetNearestObjectByTag("pl_drgsprotect001",oRefer,4);
   oProtectC=GetNearestObjectByTag("pl_drgsprotect001",oRefer,1);
   oProtectD=GetNearestObjectByTag("pl_drgsprotect001",oRefer,2);
  }

 else if (nRnd==4)
  {
   oProtectA=GetNearestObjectByTag("pl_drgsprotect001",oRefer,4);
   oProtectB=GetNearestObjectByTag("pl_drgsprotect001",oRefer,1);
   oProtectC=GetNearestObjectByTag("pl_drgsprotect001",oRefer,2);
   oProtectD=GetNearestObjectByTag("pl_drgsprotect001",oRefer,3);
  }

 //A-no acid protection
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSlash,oProtectA);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,ePierce,oProtectA);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBludgeon,oProtectA);
 //ApplyEffectToObject(DURATION_TYPE_PERMANENT,eDivine,oProtectA);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eCold,oProtectA);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eElectrical,oProtectA);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eFire,oProtectA);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eMagical,oProtectA);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eNegative,oProtectA);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,ePositive,oProtectA);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSonic,oProtectA);
 //B-no cold protection
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSlash,oProtectB);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,ePierce,oProtectB);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBludgeon,oProtectB);
 //ApplyEffectToObject(DURATION_TYPE_PERMANENT,eDivine,oProtectB);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eAcid,oProtectB);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eElectrical,oProtectB);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eFire,oProtectB);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eMagical,oProtectB);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eNegative,oProtectB);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,ePositive,oProtectB);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSonic,oProtectB);
 //C-no electrical protection
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSlash,oProtectC);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,ePierce,oProtectC);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBludgeon,oProtectC);
 //ApplyEffectToObject(DURATION_TYPE_PERMANENT,eDivine,oProtectC);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eAcid,oProtectC);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eCold,oProtectC);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eFire,oProtectC);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eMagical,oProtectC);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eNegative,oProtectC);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,ePositive,oProtectC);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSonic,oProtectC);
 //D-no fire protection
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSlash,oProtectD);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,ePierce,oProtectD);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBludgeon,oProtectD);
 //ApplyEffectToObject(DURATION_TYPE_PERMANENT,eDivine,oProtectD);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eAcid,oProtectD);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eCold,oProtectD);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eElectrical,oProtectD);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eMagical,oProtectD);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eNegative,oProtectD);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,ePositive,oProtectD);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSonic,oProtectD);
 //Final
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
