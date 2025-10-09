//Custom AI Script for Asabi Sentry
//Based on "x2_ai_demo"
//Has him try to sound alarm before fighting if he sees an enemy

#include "nw_i0_generic"
#include "x2_inc_switches"
void main()
{
    // The following two lines should not be touched
    object oIntruder = GetCreatureOverrideAIScriptTarget();
    ClearCreatureOverrideAIScriptTarget();


    // ********************* Start of custom AI script ****************************

    object oGong=GetNearestObjectByTag("gong001");

    if (GetIsObjectValid(oGong))
     {
      SpeakString("Intruders! I must sound the alarm.");
      ActionMoveToObject(oGong,TRUE);
      ActionInteractObject(oGong);
      ActionDoCommand(DeleteLocalString(OBJECT_SELF,"X2_SPECIAL_COMBAT_AI_SCRIPT"));
      ActionDoCommand(DetermineCombatRound(oIntruder));
     }

    else
     {
      ActionDoCommand(DeleteLocalString(OBJECT_SELF,"X2_SPECIAL_COMBAT_AI_SCRIPT"));
      ActionDoCommand(DetermineCombatRound(oIntruder));
     }

    // ********************* End of custom AI script ****************************

    // This line *** has to be called here *** or the default AI will take over from
    // this point and really bad things are going to happen
    SetCreatureOverrideAIScriptFinished();
}
