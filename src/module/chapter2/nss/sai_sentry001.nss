//Custom AI Script for Kobold Sentry
//Based on "x2_ai_demo"
//Has him run to lever to release beasts upon sighting an enemy

#include "nw_i0_generic"
#include "x2_inc_switches"
void main()
{
    // The following two lines should not be touched
    object oIntruder = GetCreatureOverrideAIScriptTarget();
    ClearCreatureOverrideAIScriptTarget();


    // ********************* Start of custom AI script ****************************

    object oLever=GetNearestObjectByTag("pl_beastlvr101");

    if (GetIsObjectValid(oLever))
     {
      SpeakString("Yip! Intruders! I must go release the beasts.");
      ActionMoveToObject(oLever,TRUE);
      ActionInteractObject(oLever);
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
