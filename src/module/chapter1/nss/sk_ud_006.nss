//UserDefined Event script for Sleeping Sentry
//Based on x2_def_userdef

#include "nw_i0_generic"

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR,PLAYER_CHAR_IS_PC);
 object oSentry=OBJECT_SELF;

   if(nUser == EVENT_HEARTBEAT) //HEARTBEAT
    {
     /*if (GetDistanceToObject(oPC) < 1.5 && !GetIsDead(oSentry)
         && !GetIsEnemy(oPC,oSentry)&& !IsInConversation(oPC))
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
       AssignCommand(oSentry,ActionStartConversation(oPC));
      }*/

     if (GetHasEffect(EFFECT_TYPE_SLEEP,oSentry))
      {
       ApplyEffectToObject(DURATION_TYPE_TEMPORARY,EffectVisualEffect(VFX_IMP_SLEEP),oSentry,5.0);
      }
    }

  if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
   {
    ApplyEffectToObject(DURATION_TYPE_PERMANENT,EffectSleep(),oSentry);
   }
}
