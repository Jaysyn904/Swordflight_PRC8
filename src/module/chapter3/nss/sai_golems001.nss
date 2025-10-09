//Custom AI Script for special Stone Golems
//Based on "x2_ai_demo"
//Opens battle by summoning an earth elemental

#include "nw_i0_generic"
#include "x2_inc_switches"

void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}

void main()
{
    //object oPC=GetFirstPC();
    //effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
    object oIntruder = GetCreatureOverrideAIScriptTarget();
    location lSummon=GetLocation(OBJECT_SELF);
    effect eEarthElem=EffectSummonCreature("earthelem002",VFX_FNF_SUMMON_MONSTER_1,0.0,1);

    ClearCreatureOverrideAIScriptTarget();


    // ********************* Start of custom AI script ****************************

      if (GetLocalInt(OBJECT_SELF,"OPENDONE")==FALSE)
       {
        SetLocalInt(OBJECT_SELF,"OPENDONE",TRUE);

        ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eEarthElem,lSummon,8640.0);
        //DelayCommand(0.5,ActionCreate("earthelem002",lSummon));
       }

      ActionDoCommand(DeleteLocalString(OBJECT_SELF,"X2_SPECIAL_COMBAT_AI_SCRIPT"));
      ActionDoCommand(DetermineCombatRound(oIntruder));

    // ********************* End of custom AI script ****************************

    // This line *** has to be called here *** or the default AI will take over from
    // this point and really bad things are going to happen
    SetCreatureOverrideAIScriptFinished();
}
