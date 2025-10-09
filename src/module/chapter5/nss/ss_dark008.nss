void main()
{
 object oTarget=GetExitingObject();
 object oCreator=GetAreaOfEffectCreator();
 effect eAOE;

 eAOE = GetFirstEffect(oTarget);

 while (GetIsEffectValid(eAOE))
  {
   if (GetEffectCreator(eAOE)==oCreator && GetEffectType(eAOE)==EFFECT_TYPE_DARKNESS)
        {
         RemoveEffect(oTarget, eAOE);
        }

   eAOE=GetNextEffect(oTarget);
  }
}
