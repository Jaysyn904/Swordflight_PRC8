//Custom AI Script for Haryan
//Based on "x2_ai_demo"
//Has him open battle with pre-cast buffs & summon allies

#include "nw_i0_generic"
#include "x2_inc_switches"

void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}

void main()
{
    //object oPC=GetFirstPC();
    effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_GATE);
    object oIntruder = GetCreatureOverrideAIScriptTarget();
    location lSummonA=GetLocation(GetObjectByTag("wp_bandit010"));
    location lSummonB=GetLocation(GetObjectByTag("wp_bandit011"));
    location lSummonC=GetLocation(GetObjectByTag("wp_bandit012"));
    location lSummonD=GetLocation(GetObjectByTag("wp_bandit013"));
    location lSummonE=GetLocation(GetObjectByTag("wp_bandit014"));
    ClearCreatureOverrideAIScriptTarget();


    // ********************* Start of custom AI script ****************************

      if (GetLocalInt(OBJECT_SELF,"OPENDONE")==FALSE)
       {
        SetLocalInt(OBJECT_SELF,"OPENDONE",TRUE);
        ActionCastSpellAtObject(SPELL_BULLS_STRENGTH,OBJECT_SELF,METAMAGIC_ANY,TRUE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ActionCastSpellAtObject(SPELL_BATTLETIDE,OBJECT_SELF,METAMAGIC_ANY,TRUE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSummonA);
        DelayCommand(0.5,ActionCreate("marilith003",lSummonA));
        ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSummonB);
        DelayCommand(0.5,ActionCreate("glabrezu002",lSummonB));
        ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSummonC);
        DelayCommand(0.5,ActionCreate("glabrezu002",lSummonC));
        ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSummonD);
        DelayCommand(0.5,ActionCreate("glabrezu002",lSummonD));
        ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSummonE);
        DelayCommand(0.5,ActionCreate("glabrezu002",lSummonE));
        SpeakString("Fool, you think you can defeat me? Behold, the powers of the Abyss are at my command!");
       }

      ActionDoCommand(DeleteLocalString(OBJECT_SELF,"X2_SPECIAL_COMBAT_AI_SCRIPT"));
      ActionDoCommand(DetermineCombatRound(oIntruder));

    // ********************* End of custom AI script ****************************

    // This line *** has to be called here *** or the default AI will take over from
    // this point and really bad things are going to happen
    SetCreatureOverrideAIScriptFinished();
}
