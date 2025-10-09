//Custom AI Script for Xerxkatun
//Based on "x2_ai_demo"
//Has him open battle with pre-cast buffs & spawn projection

#include "nw_i0_generic"
#include "x2_inc_switches"
void main()
{
    // The following two lines should not be touched
    object oIntruder = GetCreatureOverrideAIScriptTarget();
    ClearCreatureOverrideAIScriptTarget();


    // ********************* Start of custom AI script ****************************

      object oTarget=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY,OBJECT_SELF,1,CREATURE_TYPE_PERCEPTION,PERCEPTION_SEEN);
      vector vSelf=GetPosition(OBJECT_SELF);
      float fSpwnA=vSelf.x+6.0;
      float fSpwnB=vSelf.x-6.0;
      location lSpwnA=Location(GetArea(OBJECT_SELF),Vector(fSpwnA,vSelf.y,vSelf.z),270.0);
      location lSpwnB=Location(GetArea(OBJECT_SELF),Vector(fSpwnB,vSelf.y,vSelf.z),270.0);

      if (GetLocalInt(OBJECT_SELF,"BUFFDONE")==FALSE)
       {
        SetLocalInt(OBJECT_SELF,"BUFFDONE",TRUE);
        ActionCastSpellAtObject(SPELL_MAGE_ARMOR,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ActionCastSpellAtObject(SPELL_DISPLACEMENT,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ActionCastSpellAtObject(SPELL_ELEMENTAL_SHIELD,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ActionCastSpellAtObject(SPELL_GREATER_SPELL_MANTLE,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ApplyEffectAtLocation(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1),lSpwnA);
        CreateObject(OBJECT_TYPE_CREATURE,"xerxkatun002",lSpwnA);
        ApplyEffectAtLocation(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1),lSpwnB);
        CreateObject(OBJECT_TYPE_CREATURE,"xerxkatun002",lSpwnB);
       }

      /*if (GetIsObjectValid(oTarget))
        ActionAttack(oTarget);*/

      ActionDoCommand(DeleteLocalString(OBJECT_SELF,"X2_SPECIAL_COMBAT_AI_SCRIPT"));
      ActionDoCommand(DetermineCombatRound(oIntruder));

    // ********************* End of custom AI script ****************************

    // This line *** has to be called here *** or the default AI will take over from
    // this point and really bad things are going to happen
    SetCreatureOverrideAIScriptFinished();
}
