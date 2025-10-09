//UserDefined Event script for Sleeping Asabi Guards
//Based on x2_def_userdef

#include "nw_i0_generic"

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oSentry=OBJECT_SELF;
 //object oGong=GetNearestObjectByTag("gong001");
 object oMoveA=GetNearestObjectByTag("ACguard001");
 object oMoveB=GetNearestObjectByTag("ACguard002");
 int nRnd=Random(3);

  if(nUser == EVENT_HEARTBEAT) //HEARTBEAT
    {
     if (GetHasEffect(EFFECT_TYPE_SLEEP,oSentry))
      {
       ApplyEffectToObject(DURATION_TYPE_TEMPORARY,EffectVisualEffect(VFX_IMP_SLEEP),oSentry,5.0);
      }

     /*else if (!GetIsInCombat(oSentry) && GetLocalInt(oGong,"SIGNAL") == TRUE)
      {
       SignalEvent(oSentry,EventUserDefined(100));
      }*/
    }

  if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
   {
    ApplyEffectToObject(DURATION_TYPE_PERMANENT,EffectSleep(),oSentry);
   }

  if (nUser == 100)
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

    AssignCommand(oSentry,ClearAllActions());
    AssignCommand(oSentry,ActionMoveToObject(oMoveA,TRUE));
    AssignCommand(oSentry,ActionMoveToObject(oMoveB,TRUE));
   }
}
