void main()
{
 object oPC=GetEnteringObject();
 object oSentry=GetNearestObjectByTag("bandit009",oPC);

 if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  {
   AssignCommand(oPC,ClearAllActions(TRUE));
   oPC=GetMaster(oPC);
  }

 if (GetIsPC(oPC) && GetIsObjectValid(oSentry) && !GetIsDead(oSentry)
      && !GetIsEnemy(oPC,oSentry)) //&& !IsInConversation(oPC))
  {
   effect eSleep=GetFirstEffect(oSentry);

   while (GetIsEffectValid(eSleep))
    {
     if (GetEffectType(eSleep)==EFFECT_TYPE_SLEEP)
      {
       RemoveEffect(oSentry,eSleep);
      }

     eSleep=GetNextEffect(oSentry);
    }

   AssignCommand(oPC,ClearAllActions(TRUE));
   AssignCommand(oSentry,ClearAllActions(TRUE));
   DelayCommand(2.5,AssignCommand(oSentry,ActionStartConversation(oPC)));
  }


}
