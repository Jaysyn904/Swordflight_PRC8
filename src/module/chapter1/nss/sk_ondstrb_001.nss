//Special OnDisturbed Script to handle the pickpocketing system.
//Based on NW_C2_DEFAULT8

#include "nw_i0_generic"

void main()
{
object oPC=GetLastDisturbed();

if (GetIsPC(oPC))
{
   SetCommandable(FALSE, oPC);
   ClearAllActions();
   ActionMoveToObject(oPC);
   ActionStartConversation(oPC,"c_game01");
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
    ExecuteScript("prc_npc_disturb", OBJECT_SELF);
}
