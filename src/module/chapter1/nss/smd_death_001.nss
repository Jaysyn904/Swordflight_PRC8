//Module's OnDeath Script
//Raise function derived from NW_O0_DEATH.NSS

/*void Raise(object oPlayer)
{
        effect eVisual = EffectVisualEffect(VFX_IMP_RESTORATION);

        effect eBad = GetFirstEffect(oPlayer);
        ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectResurrection(),oPlayer);
        ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectHeal(GetMaxHitPoints(oPlayer)), oPlayer);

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
                GetEffectType(eBad) == EFFECT_TYPE_NEGATIVELEVEL)
                {
                    //Remove effect if it is negative.
                    RemoveEffect(oPlayer, eBad);
                }
            eBad = GetNextEffect(oPlayer);
        }
        //Fire cast spell at event for the specified target
        SignalEvent(oPlayer, EventSpellCastAt(OBJECT_SELF, SPELL_RESTORATION, FALSE));
        ApplyEffectToObject(DURATION_TYPE_INSTANT, eVisual, oPlayer);
}*/

void main()
{
 object oPC=GetLastPlayerDied();
 int nRspwn=GetLocalInt(GetModule(),"RESPAWN");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_respawn");
 //string sArea = GetTag(GetArea(oPlayer));

 if (nRspwn < 30 && nJournal >=1)
  {
   DelayCommand(1.5,PopUpDeathGUIPanel(oPC,TRUE,FALSE,0,"You have fallen. Use the respawn button to escape to the Plane of Air."));
  }

 else if (nRspwn < 30)
  {
   //Raise(oPC);
   DelayCommand(1.5,PopUpDeathGUIPanel(oPC,TRUE,FALSE,0,"You have fallen. Is all hope lost?"));
  }

 else
  {
   PopUpDeathGUIPanel(oPC,FALSE,FALSE,0,"You have died one time too many.");
  }
}
