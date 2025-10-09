int StartingConditional()
{
 object oSelf=OBJECT_SELF;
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

 return TRUE;
}
