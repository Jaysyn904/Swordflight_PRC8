//Custom AI for basilisks
#include "nw_i0_generic"
#include "x2_inc_switches"
void main()
{
    // The following two lines should not be touched
    object oIntruder = GetCreatureOverrideAIScriptTarget();
    ClearCreatureOverrideAIScriptTarget();


    // ********************* Start of custom AI script ****************************

     /*if (GetLocalInt(OBJECT_SELF,"SPEAKDONE")==FALSE)
      {
       SpeakString("Basilisk AI 2.1 on.");
       SetLocalInt(OBJECT_SELF,"SPEAKDONE",TRUE);
      }*/

     if (GetIsObjectValid(oIntruder) == FALSE)
        oIntruder = bkAcquireTarget();

     if (GetIsDead(oIntruder) == TRUE)
        return;

     if (__InCombatRound() == TRUE)
       {
        return;
       }

     __TurnCombatRoundOn(TRUE);

    if (GetHasEffect(EFFECT_TYPE_PETRIFY,oIntruder))
     {
      oIntruder=ChooseNewTarget();
     }

    if (GetHasSpell(SPELLABILITY_GAZE_PETRIFY,OBJECT_SELF) && GetDistanceToObject(oIntruder) > 9.9)
      {
       ActionMoveToObject(oIntruder,TRUE,3.3);
       ActionCastSpellAtObject(SPELLABILITY_GAZE_PETRIFY, oIntruder);
      }

    else if (GetHasSpell(SPELLABILITY_GAZE_PETRIFY,OBJECT_SELF) && GetDistanceToObject(oIntruder) <= 9.9)
      {
       ActionCastSpellAtObject(SPELLABILITY_GAZE_PETRIFY, oIntruder);
      }

     else
      {
       ActionAttack(oIntruder);
      }

     __TurnCombatRoundOn(FALSE);

    // ********************* End of custom AI script ****************************

    // This line *** has to be called here *** or the default AI will take over from
    // this point and really bad things are going to happen
    SetCreatureOverrideAIScriptFinished();
}
