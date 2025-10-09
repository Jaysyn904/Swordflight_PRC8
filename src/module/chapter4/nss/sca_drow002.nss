#include "prc_inc_util"
#include "prc_inc_racial"

void SpecRestore(object oTarget)
{
    effect eVisual = EffectVisualEffect(VFX_IMP_RESTORATION_GREATER);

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
            GetEffectType(eBad) == EFFECT_TYPE_CURSE ||
            GetEffectType(eBad) == EFFECT_TYPE_DISEASE ||
            GetEffectType(eBad) == EFFECT_TYPE_POISON ||
            GetEffectType(eBad) == EFFECT_TYPE_PARALYZE ||
            GetEffectType(eBad) == EFFECT_TYPE_NEGATIVELEVEL)
        {
            //Remove effect if it is negative.
            RemoveEffect(oTarget, eBad);
        }
        eBad = GetNextEffect(oTarget);
    }
    if(MyPRCGetRacialType(oTarget) != RACIAL_TYPE_UNDEAD)
    {
        //Apply the VFX impact and effects
        int nHeal = GetMaxHitPoints(oTarget) - GetCurrentHitPoints(oTarget);
        effect eHeal = EffectHeal(nHeal);
//        if (nHeal > 0)
//            ApplyEffectToObject(DURATION_TYPE_INSTANT, eHeal, oTarget);
        // Mar 2, 2004: Always heal at least one hp. Otherwise, if you have the wounding effect
        // but are at max hp (because of regeneration or whatever), the wounding will not
        // be removed.
        if(nHeal<1) nHeal=1;
        ApplyEffectToObject(DURATION_TYPE_INSTANT, eHeal, oTarget);
    }
    ApplyEffectToObject(DURATION_TYPE_INSTANT, eVisual, oTarget);
}

void main()
{
 object oPC=GetPCSpeaker();
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");
 object oSymbol=GetItemPossessedBy(oPC,sItem);
 int nXP=GetJournalQuestExperience("j_holysymbola");
 int nReward=nXP*3+d100();
 effect eVis=EffectVisualEffect(VFX_FNF_LOS_HOLY_30);
 object oZar=GetObjectByTag("zarala001");
 object oAnimal = GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION,oPC);
 object oFamiliar = GetAssociate(ASSOCIATE_TYPE_FAMILIAR,oPC);
 location lPC=GetLocation(oPC);
 effect eVisC=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);

 if (oSymbol==OBJECT_INVALID)
  {
   SpeakString("Where is the holy symbol?");
   ActionPauseConversation();
  }

 else
  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,GetLocation(oPC));
   SpecRestore(oPC);
   PRCForceRest(oPC);

   if(GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN)
    {
     SpecRestore(oZar);
     PRCForceRest(oZar);
    }

   if(GetIsObjectValid(oAnimal))
    {
     SpecRestore(oAnimal);
     PRCForceRest(oAnimal);
    }

   if(GetIsObjectValid(oFamiliar))
    {
     SpecRestore(oFamiliar);
     PRCForceRest(oFamiliar);
    }

   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisC,lPC);
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_rwrdchest002",lPC,TRUE);
   GiveXPToCreature(oPC,nReward);
   SendMessageToPC(oPC,"You are healed, have your spells and abilities restores as if by resting, and have had your competence increased as if by battle experience.");
   GiveGoldToCreature(oPC,1500);
   DestroyObject(oSymbol);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }
}
