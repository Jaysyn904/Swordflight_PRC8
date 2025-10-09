int StartingConditional()
{
 object oVictim=GetObjectByTag("calande001");
 int nSick=GetLocalInt(oVictim,"DISEASED");
 effect eVictim=GetFirstEffect(oVictim);
 int nCheckA=0;
 int nCheckB=0;

 while (GetIsEffectValid(eVictim))
  {
   if (GetEffectType(eVictim)==EFFECT_TYPE_DISEASE)
    nCheckA=1;

   else if (GetEffectType(eVictim)==EFFECT_TYPE_ABILITY_DECREASE)
    nCheckB=1;

   eVictim=GetNextEffect(oVictim);
  }

 if (nCheckA==1)
  return FALSE;

 if (nCheckB==1)
  return FALSE;

 if (nSick==FALSE)
  return FALSE;

 return TRUE;
}
