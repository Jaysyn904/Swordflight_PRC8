//Special OnDisturbed Script to handle the pickpocketing system.
//Use for victims who are unconscious or otherwise in no position to respond to a detected pickpocket.
//Based on NW_C2_DEFAULT8

#include "nw_i0_generic"

void main()
{
object oPC=GetLastDisturbed();
int nType=GetLocalInt(OBJECT_SELF,"CREATURE");
string sType;

if (nType==1)
 sType="creature";

else
 sType="person";

if (GetIsPC(oPC))
 {
  //ClearAllActions();
  SpeakString("This "+sType+" is in no position to object to your pickpocketing.");
  SetIsTemporaryNeutral(oPC,OBJECT_SELF);
  SetIsTemporaryNeutral(OBJECT_SELF,oPC);
 }
//    object oTarget = GetLastDisturbed();
//
// If we've been disturbed and are not already fighting,
// attack our disturber.
//if (GetIsObjectValid(oTarget) && !GetIsFighting(OBJECT_SELF)) {
//    DetermineCombatRound(oTarget);
//}

// Send the disturbed flag if appropriate.
    if(GetSpawnInCondition(NW_FLAG_DISTURBED_EVENT))
    {
        SignalEvent(OBJECT_SELF, EventUserDefined(EVENT_DISTURBED));
    }
}
