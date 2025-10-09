//OnRespawn Script
//ApplyPenalty function modified version of that in default respawn script:
//Player loses only 25 XP per level and no gold.

// * removes all negative effects (copied this from "nw_i0_plot" & added undoing of petrification)
void RemoveEffects(object oDead)
{
    //Declare major variables
    object oTarget = oDead;
    effect eVisual = EffectVisualEffect(VFX_IMP_RESTORATION);
    int bValid;

    effect eBad = GetFirstEffect(oTarget);
    //Search for negative effects
    while(GetIsEffectValid(eBad))
    {
        if (GetEffectType(eBad) == EFFECT_TYPE_ABILITY_DECREASE ||
            GetEffectType(eBad) == EFFECT_TYPE_AC_DECREASE ||
            GetEffectType(eBad) == EFFECT_TYPE_ATTACK_DECREASE ||
            GetEffectType(eBad) == EFFECT_TYPE_DAMAGE_DECREASE ||
            GetEffectType(eBad) == EFFECT_TYPE_DAMAGE_IMMUNITY_DECREASE ||
            GetEffectType(eBad) == EFFECT_TYPE_SAVING_THROW_DECREASE ||
            GetEffectType(eBad) == EFFECT_TYPE_SPELL_RESISTANCE_DECREASE ||
            GetEffectType(eBad) == EFFECT_TYPE_SKILL_DECREASE ||
            GetEffectType(eBad) == EFFECT_TYPE_BLINDNESS ||
            GetEffectType(eBad) == EFFECT_TYPE_DEAF ||
            GetEffectType(eBad) == EFFECT_TYPE_PARALYZE ||
            GetEffectType(eBad) == EFFECT_TYPE_NEGATIVELEVEL ||
            GetEffectType(eBad) == EFFECT_TYPE_FRIGHTENED ||
            GetEffectType(eBad) == EFFECT_TYPE_DAZED ||
            GetEffectType(eBad) == EFFECT_TYPE_CONFUSED ||
            GetEffectType(eBad) == EFFECT_TYPE_POISON ||
            GetEffectType(eBad) == EFFECT_TYPE_DISEASE ||
            GetEffectType(eBad) == EFFECT_TYPE_PETRIFY //Add this in!
                )
            {
                //Remove effect if it is negative.
                RemoveEffect(oTarget, eBad);
            }
        eBad = GetNextEffect(oTarget);
    }
    //Fire cast spell at event for the specified target
    SignalEvent(oTarget, EventSpellCastAt(OBJECT_SELF, SPELL_RESTORATION, FALSE));

    ApplyEffectToObject(DURATION_TYPE_INSTANT, eVisual, oTarget);

    // * May 2002: Removed this because ActionRest is no longer an instant.
    // * rest the player
    //AssignCommand(oDead, ActionRest());
}

//Applies an XP to the player respawning
void ApplyPenalty(object oDead)
{
    int nXP = GetXP(oDead);
    int nBasePen=GetLocalInt(GetModule(),"BASERSPWNPEN");
    int nPenalty = nBasePen * GetHitDice(oDead);
    int nHD = GetHitDice(oDead);
    // * You can not lose a level with this respawning
    int nMin = ((nHD * (nHD - 1)) / 2) * 1000;

    int nNewXP = nXP - nPenalty;
    if (nNewXP < nMin)
       nNewXP = nMin;
    SetXP(oDead, nNewXP);
    /*int nGoldToTake =    FloatToInt(0.10 * GetGold(oDead));
    // * a cap of 10 000gp taken from you
    if (nGoldToTake > 10000)
    {
        nGoldToTake = 10000;
    }
    AssignCommand(oDead, TakeGoldFromCreature(nGoldToTake, oDead, TRUE));*/
    DelayCommand(4.0, FloatingTextStrRefOnCreature(58299, oDead, FALSE));
    //DelayCommand(4.8, FloatingTextStrRefOnCreature(58300, oDead, FALSE));

}

void main()
{
 object oPC=GetLastRespawnButtonPresser();
 int nRspwn=GetLocalInt(GetModule(),"RESPAWN")+1;
 object oDest=GetObjectByTag("wp_respawn001");
 string sArea=GetTag(GetArea(oPC));
 //object oRspwnr=GetObjectByTag("respawner001");

 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectResurrection(),oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(GetMaxHitPoints(oPC)), oPC);
 RemoveEffects(oPC);
 SetLocalInt(GetModule(),"PCDEAD",TRUE);
 SetLocalInt(GetModule(),"RESPAWN",nRspwn);
 SetLocalInt(oPC,"UNDERWATER",FALSE);
 SetLocalInt(oPC,"PLANETRAP",FALSE);

 if (sArea != "ar_planeair002" && sArea != "ar_planeair001")
  SetLocalLocation(GetModule(),"DEATHPOINT",GetLocation(oPC));

 if (sArea=="ar_planeair002")
  {
   AssignCommand(oPC,JumpToLocation(GetLocation(GetObjectByTag("wp_respawn002"))));
   DelayCommand(3.5,AssignCommand(oPC,SpeakString("You find yourself restored here, rather than in the usual location.")));
  }

 else
  AssignCommand(oPC,JumpToLocation(GetLocation(oDest)));

 ApplyPenalty(oPC);
}
