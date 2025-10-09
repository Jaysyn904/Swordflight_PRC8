int StartingConditional()
{
 object oPC=GetPCSpeaker();
 effect eBoost;
 int nCount=0;

 eBoost=GetFirstEffect(oPC);

 while (GetIsEffectValid(eBoost))
    {
     if (GetEffectType(eBoost)==EFFECT_TYPE_ABILITY_INCREASE && GetEffectCreator(eBoost)==OBJECT_SELF)
      {
       nCount=nCount+1;
      }

     eBoost=GetNextEffect(oPC);
    }

 if (nCount > 0)
  return TRUE;

 return FALSE;
}
