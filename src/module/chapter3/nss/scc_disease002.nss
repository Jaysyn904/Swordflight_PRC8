int StartingConditional()
{
 object oVictim=OBJECT_SELF;
 int nSick=GetLocalInt(oVictim,"DISEASED");
 effect eVictim=GetFirstEffect(oVictim);
 int nCheck=0;

 while (GetIsEffectValid(eVictim) && nCheck==0)
  {
   if (GetEffectType(eVictim)==EFFECT_TYPE_DISEASE)
    nCheck=1;

   eVictim=GetNextEffect(oVictim);
  }

 if (nCheck==1)
  return FALSE;

 if (nSick==FALSE)
  return FALSE;

 return TRUE;
}

/*object oSelf=OBJECT_SELF;
 int nSick=GetLocalInt(oSelf,"DISEASED");
 effect eSelf=GetFirstEffect(oSelf);
 int nCheck=0;

 while (GetIsEffectValid(eSelf) && nCheck==0)
  {
   if (GetEffectType(eSelf)==EFFECT_TYPE_DISEASE)
    nCheck=1;

   eSelf=GetNextEffect(oSelf);
  }

 if (nCheck==1)
  return FALSE;

 if (nSick==FALSE)
  return FALSE;

 return TRUE;*/
