//Special OnDisturbed Script to handle the pickpocketing system.
//Based on NW_C2_DEFAULT8

#include "nw_i0_generic"

void main()
{
object oPC=GetLastDisturbed();
effect ePort=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);
location lSelf=GetLocation(OBJECT_SELF);
string sName=GetName(OBJECT_SELF);

if (GetIsPC(oPC))
{

   //SetCommandable(FALSE, oPC); //No longer seems to work correctly?
   ClearAllActions();
   AssignCommand(oPC,ClearAllActions());
   SetIsTemporaryNeutral(oPC,OBJECT_SELF);
   SetIsTemporaryNeutral(OBJECT_SELF,oPC);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSelf);
   SpeakString("Can't have you trying to steal from me. Think I'll activate my teleport item and leave now.");
   DestroyObject(OBJECT_SELF,1.5);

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
