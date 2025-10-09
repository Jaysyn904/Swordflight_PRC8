//Custom AI Script for Elite Skeleton Chieftan
//Based on "x2_ai_demo"
//Has him open battle with pre-cast buffs

#include "nw_i0_generic"
#include "x2_inc_switches"
void main()
{
    // The following two lines should not be touched
    object oIntruder = GetCreatureOverrideAIScriptTarget();
    ClearCreatureOverrideAIScriptTarget();


    // ********************* Start of custom AI script ****************************

      object oTarget=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY,OBJECT_SELF,1,CREATURE_TYPE_PERCEPTION,PERCEPTION_SEEN);
      effect eSummon=EffectSummonCreature("wraith003",VFX_FNF_SUMMON_UNDEAD,1.5,1);

      if (GetLocalInt(OBJECT_SELF,"BUFFDONE")==FALSE)
       {
        SetLocalInt(OBJECT_SELF,"BUFFDONE",TRUE);
        ActionCastSpellAtObject(SPELL_DEATH_ARMOR,OBJECT_SELF,METAMAGIC_EXTEND,TRUE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ActionCastSpellAtObject(SPELL_RESIST_ELEMENTS,OBJECT_SELF,METAMAGIC_EXTEND,TRUE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ActionCastSpellAtObject(SPELL_AID,OBJECT_SELF,METAMAGIC_EXTEND,TRUE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ActionCastSpellAtObject(SPELL_PRAYER,OBJECT_SELF,METAMAGIC_EXTEND,TRUE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ActionCastSpellAtObject(SPELL_STONE_BONES,OBJECT_SELF,METAMAGIC_EXTEND,TRUE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eSummon,GetLocation(OBJECT_SELF),8640.0);
       }

      ActionDoCommand(DeleteLocalString(OBJECT_SELF,"X2_SPECIAL_COMBAT_AI_SCRIPT"));
      ActionDoCommand(DetermineCombatRound(oIntruder));

    // ********************* End of custom AI script ****************************

    // This line *** has to be called here *** or the default AI will take over from
    // this point and really bad things are going to happen
    SetCreatureOverrideAIScriptFinished();
}
