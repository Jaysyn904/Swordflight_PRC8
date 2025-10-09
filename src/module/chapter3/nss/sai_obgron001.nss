//Custom AI Script for Obgron
//Based on "x2_ai_demo"
//Has him open battle with pre-cast buffs

#include "nw_i0_generic"
#include "x2_inc_switches"
void main()
{
    object oPC=GetFirstPC();
    object oZar=GetObjectByTag("zarala001");
    object oKrzb=GetObjectByTag("korzob001");
    object oNull=GetObjectByTag("antiteleport001");
    effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
    object oIntruder = GetCreatureOverrideAIScriptTarget();
    ClearCreatureOverrideAIScriptTarget();


    // ********************* Start of custom AI script ****************************

      if (GetLocalInt(OBJECT_SELF,"ZAPDONE")==FALSE)
       {
        SetLocalInt(OBJECT_SELF,"ZAPDONE",TRUE);
        ActionCastSpellAtObject(SPELL_MAGE_ARMOR,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ActionCastSpellAtObject(SPELL_ENERGY_BUFFER,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ActionCastSpellAtObject(SPELL_TRUE_SEEING,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ActionCastSpellAtObject(SPELL_ETHEREAL_VISAGE,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ActionCastSpellAtObject(SPELL_ELEMENTAL_SHIELD,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ActionCastSpellAtObject(SPELL_MASS_HASTE,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ActionCastSpellAtObject(SPELL_GREATER_SPELL_MANTLE,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
        ActionPlayAnimation(ANIMATION_LOOPING_CONJURE1,1.0,2.0);
        ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
        ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oZar);
        ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oKrzb);
        DestroyObject(oNull);
        FloatingTextStringOnCreature("Obgron attempts some magic. It seems ineffectual, presumably nullifed by your golden rod, which however breaks apart and dissolves. Its use is at an end.",oPC);
       }

      ActionDoCommand(DeleteLocalString(OBJECT_SELF,"X2_SPECIAL_COMBAT_AI_SCRIPT"));
      ActionDoCommand(DetermineCombatRound(oIntruder));

    // ********************* End of custom AI script ****************************

    // This line *** has to be called here *** or the default AI will take over from
    // this point and really bad things are going to happen
    SetCreatureOverrideAIScriptFinished();
}
