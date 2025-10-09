//Special Paladin AI Script
//Modified version of HOU's custom AIs

#include "nw_i0_generic"

void DoVoiceChat()
{
    int nRand = Random(20);
    int nVoice = -1;
    if(nRand == 0) nVoice = VOICE_CHAT_BATTLECRY1;
    else if(nRand == 1) nVoice = VOICE_CHAT_BATTLECRY2;
    else if(nRand == 2) nVoice = VOICE_CHAT_BATTLECRY3;
    else if(nRand == 3) nVoice = VOICE_CHAT_TAUNT;
    else if(nRand == 4) nVoice = VOICE_CHAT_LAUGH;

    if(nVoice != -1)
        PlayVoiceChat(nVoice, OBJECT_SELF);
}

void main()
{
    object oIntruder = GetLocalObject(OBJECT_SELF, "X2_NW_I0_GENERIC_INTRUDER");

    SetLocalInt(OBJECT_SELF,"X2_SPECIAL_COMBAT_AI_SCRIPT_OK", 1);
    if (GetIsObjectValid(oIntruder) == FALSE)
        oIntruder = bkAcquireTarget();
    if (GetIsDead(oIntruder) == TRUE)
        return;

    if (__InCombatRound() == TRUE)
    {
        return;
    }
    DoVoiceChat();
    __TurnCombatRoundOn(TRUE);

    /*
    - First - use buffs
    - If wounded - then use Wholness of Body feat and then use talent heal on self (potions)
    - 20% of using knockdown
    - 20% of using flurry of blows
    - 20% of using Quivering palm
    - 20% of using stunning fist
    - 20% of normal attack
    */
   /*
   Possible to add item buffs:
   object oArmor = GetItemInSlot(INVENTORY_SLOT_CHEST, OBJECT_SELF);
   itemproperty ipCritImmune = ItemPropertyImmunityMisc(IP_CONST_IMMUNITYMISC_CRITICAL_HITS);
   AddItemProperty(DURATION_TYPE_PERMANENT, ipCritImmune, oArmor);
   object oGlove=GetItemInSlot(INVENTORY_SLOT_ARMS,OBJECT_SELF);
   itemproperty ipABIncrease=ItemPropertyAttackBonus(6);
   AddItemProperty(DURATION_TYPE_TEMPORARY,ipABIncrease,oGlove,2160.0);
   */

   if(GetLocalInt(OBJECT_SELF, "USED_BUFF") == 0)
    {
     SetLocalInt(OBJECT_SELF, "USED_BUFF", 1);
     ActionCastSpellAtObject(SPELL_RESIST_ELEMENTS,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
     ActionCastSpellAtObject(SPELL_BLESS,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
     ActionCastSpellAtObject(SPELL_AID,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
     ActionCastSpellAtObject(SPELL_PRAYER,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
     ActionCastSpellAtObject(SPELL_DIVINE_FAVOR,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
     ActionCastSpellAtObject(SPELL_DEATH_WARD,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
     ActionCastSpellAtObject(SPELL_FREEDOM_OF_MOVEMENT,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
     ActionCastSpellAtObject(SPELL_PROTECTION_FROM_EVIL,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
     ActionCastSpellAtObject(SPELL_BULLS_STRENGTH,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
     ActionCastSpellAtObject(SPELL_AURAOFGLORY,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
    }

   float fHP = IntToFloat(GetCurrentHitPoints()) / IntToFloat(GetMaxHitPoints());

   if(fHP < 0.5)
    {
        if(GetHasFeat(FEAT_LAY_ON_HANDS) && GetRacialType(OBJECT_SELF) != RACIAL_TYPE_UNDEAD)
        {
            //ActionUseFeat(FEAT_WHOLENESS_OF_BODY, OBJECT_SELF);
            ClearAllActions();
            ActionCastSpellAtObject(SPELLABILITY_LAY_ON_HANDS, OBJECT_SELF, METAMAGIC_ANY,
                TRUE, 0, PROJECTILE_PATH_TYPE_DEFAULT, FALSE);
            DecrementRemainingFeatUses(OBJECT_SELF, FEAT_LAY_ON_HANDS);
            __TurnCombatRoundOn(FALSE);
            return;
        }
        if(TalentHealingSelf())
        {
             __TurnCombatRoundOn(FALSE);
            return;
        }
    }

   /*if (GetDistanceBetween(OBJECT_SELF,oIntruder) > 12.00)
    {
     ActionEquipMostDamagingRanged(oIntruder);
     //__TurnCombatRoundOn(FALSE);
    }

   else
    {
     ActionEquipMostDamagingMelee(oIntruder,FALSE);
     //__TurnCombatRoundOn(FALSE);
    }*/

   int nRand = Random(100) + 1;

   if(nRand <= 12) // Taunt
    {
     ActionUseSkill(SKILL_TAUNT, oIntruder);
    }

   else if(nRand <= 24) // Divine Might
    {
     if (GetHasFeat(FEAT_DIVINE_MIGHT,OBJECT_SELF))
      ActionUseFeat(FEAT_DIVINE_MIGHT, oIntruder);

     else
      ActionAttack(oIntruder);
    }

    else if(nRand <= 36) // Divine Shield
    {
     if (GetHasFeat(FEAT_DIVINE_SHIELD,OBJECT_SELF))
      ActionUseFeat(FEAT_DIVINE_SHIELD, oIntruder);

     else
      ActionAttack(oIntruder);
    }

   else if (nRand <=48)
    {
     if (GetHasFeat(FEAT_SMITE_EVIL) && GetAlignmentGoodEvil(oIntruder)==ALIGNMENT_EVIL)
      {
       ActionCastSpellAtObject(SPELLABILITY_SMITE_EVIL, oIntruder, METAMAGIC_ANY, TRUE, 0, PROJECTILE_PATH_TYPE_DEFAULT, FALSE);
       DecrementRemainingFeatUses(OBJECT_SELF, FEAT_LAY_ON_HANDS);
      }

     else
      ActionAttack(oIntruder);
    }

    else // normal attack
    {
     ActionAttack(oIntruder);
    }


    __TurnCombatRoundOn(FALSE);

}
