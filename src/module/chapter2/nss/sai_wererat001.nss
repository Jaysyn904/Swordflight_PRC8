//Custom AI Script for Disguised Wererats
//Based on "x2_ai_demo"
//Replaces them with rat form upon commencement of combat.

#include "nw_i0_generic"
#include "x2_inc_switches"

void ActionCreate(string sCreature, location lLoc, object oTarget)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);

 AssignCommand(oCritter, DetermineCombatRound(oTarget));
}

void main()
{
    // The following two lines should not be touched
    object oIntruder = GetCreatureOverrideAIScriptTarget();
    ClearCreatureOverrideAIScriptTarget();


    // ********************* Start of custom AI script ****************************

      location lSelf=GetLocation(OBJECT_SELF);
      effect eMorph=EffectVisualEffect(VFX_IMP_POLYMORPH);

      //ActionDoCommand(SpeakOneLinerConversation("",oIntruder));
      if (GetLocalInt(OBJECT_SELF,"MORPHDONE")==FALSE)
       {
        ActionDoCommand(ApplyEffectToObject(DURATION_TYPE_INSTANT,eMorph,OBJECT_SELF));
        ActionDoCommand(ActionCreate("wererat001",lSelf,oIntruder));
        ActionDoCommand(DestroyObject(OBJECT_SELF));
        SetLocalInt(OBJECT_SELF,"MORPHDONE",TRUE);
       }

      //ActionDoCommand(DeleteLocalString(OBJECT_SELF,"X2_SPECIAL_COMBAT_AI_SCRIPT"));
      //ActionDoCommand(DetermineCombatRound(oIntruder));

    // ********************* End of custom AI script ****************************

    // This line *** has to be called here *** or the default AI will take over from
    // this point and really bad things are going to happen
    SetCreatureOverrideAIScriptFinished();
}
