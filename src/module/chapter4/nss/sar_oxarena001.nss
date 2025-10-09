void RemoveSpecialEffect(object oTarget)
 {
  effect eRemove=GetFirstEffect(oTarget);

  while (GetIsEffectValid(eRemove))
   {
    if (GetEffectType(eRemove) == EFFECT_TYPE_SPELL_FAILURE)

       {
        if (GetEffectCreator(eRemove)==OBJECT_SELF) //Add this check so same effect from other sources not removed?
          RemoveEffect(oTarget,eRemove);
       }

    eRemove=GetNextEffect(oTarget);
   }
 }

void main()
{
 object oPC=GetExitingObject();
 object oSelf=OBJECT_SELF;

 if (!GetIsPC(oPC))
  return;

 RemoveSpecialEffect(oPC);
 SetLocalInt(oSelf,"PCHERE",FALSE);
}
