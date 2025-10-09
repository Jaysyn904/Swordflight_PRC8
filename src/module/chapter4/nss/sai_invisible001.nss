//Custom AI for invisible creatures, to bypass bugs in standard AI
#include "nw_i0_generic"
#include "x2_inc_switches"
void main()
{
    // The following two lines should not be touched
    object oIntruder = GetCreatureOverrideAIScriptTarget();
    ClearCreatureOverrideAIScriptTarget();


    // ********************* Start of custom AI script ****************************


     if (GetIsObjectValid(oIntruder) == FALSE)
        oIntruder = bkAcquireTarget();

     if (GetIsDead(oIntruder) == TRUE)
        return;

     if (__InCombatRound() == TRUE)
       {
        return;
       }

     __TurnCombatRoundOn(TRUE);

       ActionAttack(oIntruder);

     __TurnCombatRoundOn(FALSE);

    // ********************* End of custom AI script ****************************

    // This line *** has to be called here *** or the default AI will take over from
    // this point and really bad things are going to happen
    SetCreatureOverrideAIScriptFinished();
}
