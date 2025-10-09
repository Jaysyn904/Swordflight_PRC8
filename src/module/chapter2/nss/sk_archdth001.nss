/*Modified version of nw_c2_default7

  Default OnDeath event handler for NPCs.

  Adjusts killer's alignment if appropriate and
  alerts allies to our death.

This version is for the archons PC may fight if playing as evil cleric/blackguard.*/

#include "x2_inc_ws_smith"

//Altered version of ReturnAttackBonus function from "x2_inc_ws_smith" that should return AC Bonus instead.
int ReturnACBonus(object oItem)
{
    itemproperty ipFirst = GetFirstItemProperty(oItem);
    int nBonus = 0;
    while (GetIsItemPropertyValid(ipFirst) == TRUE)
    {
        if (GetItemPropertyType(ipFirst) == ITEM_PROPERTY_AC_BONUS)
        {
            int nSubType = GetItemPropertyCostTableValue(ipFirst);
            //SpeakString("Found a bonus! SubType = " + IntToString(nSubType));
            nBonus = nBonus + (nSubType);
            return nBonus; // * Quick exit. Got what I need
        }
        ipFirst = GetNextItemProperty(oItem);
    }
    //SpeakString("Attack Bonus = " + IntToString(nBonus));
    return nBonus;
}

//Altered version of ReturnAttackBonus function from "x2_inc_ws_smith" that should return Save Bonus instead.
int ReturnSaveBonus(object oItem)
{
    itemproperty ipFirst = GetFirstItemProperty(oItem);
    int nBonus = 0;
    while (GetIsItemPropertyValid(ipFirst) == TRUE)
    {
        if (GetItemPropertyType(ipFirst) == ITEM_PROPERTY_SAVING_THROW_BONUS)
        {
            int nSubType = GetItemPropertyCostTableValue(ipFirst);
            //SpeakString("Found a bonus! SubType = " + IntToString(nSubType));
            nBonus = nBonus + (nSubType);
            return nBonus; // * Quick exit. Got what I need
        }
        ipFirst = GetNextItemProperty(oItem);
    }
    //SpeakString("Attack Bonus = " + IntToString(nBonus));
    return nBonus;
}

void main()
{
    object oKiller=GetLastKiller();
    int nAsc=GetAssociateType(oKiller);
    object oKel=GetObjectByTag("ishadin001");
    object oTalu=GetObjectByTag("talu001");
    object oSnaj=GetObjectByTag("snajagh001");
    object oJal=GetObjectByTag("jalar001");
    int nCount=GetLocalInt(GetModule(),"ARCHCOUNT")+1;

     if (nAsc != ASSOCIATE_TYPE_NONE)
     {
     //The master is responsible for the actions of his associates.
      oKiller=GetMaster(oKiller);
     }

     //Handles NPC killed by trap
    if (GetObjectType(oKiller) == OBJECT_TYPE_TRIGGER)
     {
      if (GetIsObjectValid(GetTrapCreator(oKiller)))
       {
        oKiller=GetTrapCreator(oKiller);
       }
     }

    object oRing=GetItemPossessedBy(oKiller,"tyrring002");
    effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);

    if (nCount >= 8)
     {
      if (ReturnACBonus(oRing)==2)
       IPSafeAddItemProperty(oRing,ItemPropertyACBonus(3));

      else if (ReturnSaveBonus(oRing)==2)
       IPSafeAddItemProperty(oRing,ItemPropertyBonusSavingThrowVsX(IP_CONST_SAVEVS_UNIVERSAL,3));

      /*if (IPGetItemHasProperty(oRing,ItemPropertyACBonus(2),DURATION_TYPE_PERMANENT))
       IPSafeAddItemProperty(oRing,ItemPropertyACBonus(3));

      else if (IPGetItemHasProperty(oRing,ItemPropertyBonusSavingThrowVsX(IP_CONST_SAVEVS_UNIVERSAL,2),DURATION_TYPE_PERMANENT))
       IPSafeAddItemProperty(oRing,ItemPropertyBonusSavingThrowVsX(IP_CONST_SAVEVS_UNIVERSAL,3));*/

      if (IPGetItemHasProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_STR,2),DURATION_TYPE_PERMANENT))
       IPSafeAddItemProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_STR,3));

      else if (IPGetItemHasProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_WIS,2),DURATION_TYPE_PERMANENT))
       IPSafeAddItemProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_WIS,3));

      else if (IPGetItemHasProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CHA,2),DURATION_TYPE_PERMANENT))
       IPSafeAddItemProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CHA,3));

      ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oKiller);
      AssignCommand(oKiller,SpeakString("The powers of your Corrupted Ring of Tyr have increased, perhaps a reward from the dark powers for defeating this celestial attack."));
     }

    SetLocalInt(GetModule(),"ARCHCOUNT",nCount);

    if(GetIsPC(oKiller) && GetAlignmentGoodEvil(oKiller)==ALIGNMENT_GOOD)
    {
     AdjustAlignment(oKiller, ALIGNMENT_EVIL, 3);
     FloatingTextStringOnCreature("You have killed an innocent person.",oKiller);
    }

    else if(GetIsPC(oKiller) && GetAlignmentGoodEvil(oKiller)==ALIGNMENT_NEUTRAL)
    {
     AdjustAlignment(oKiller, ALIGNMENT_EVIL, 2);
     FloatingTextStringOnCreature("You have killed an innocent person.",oKiller);
    }

    else if(GetIsPC(oKiller) && GetAlignmentGoodEvil(oKiller)==ALIGNMENT_EVIL)
    {
     AdjustAlignment(oKiller, ALIGNMENT_EVIL, 1);
     FloatingTextStringOnCreature("You have killed an innocent person.",oKiller);
    }

   if (GetIsPC(oKiller) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oKel)
       && GetLocalInt(oKel,"HENCHBREAK") < 1)
    {
     SetLocalInt(oKel,"HENCHBREAK",1);
    }

   if (GetIsPC(oKiller) && GetAssociateType(oTalu)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oTalu)
       && GetLocalInt(oTalu,"HENCHBREAK") < 1)
    {
     SetLocalInt(oTalu,"HENCHBREAK",1);
    }

   if (GetIsPC(oKiller) && GetAssociateType(oSnaj)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oSnaj)
       && GetLocalInt(oSnaj,"HENCHBREAK") < 1)
    {
     SetLocalInt(oSnaj,"HENCHBREAK",1);
    }

   if (GetIsPC(oKiller) && GetAssociateType(oJal)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oJal)
       && GetLocalInt(oJal,"HENCHBREAK") < 1)
    {
     SetLocalInt(oJal,"HENCHBREAK",1);
    }

    // Call to allies to let them know we're dead
    SpeakString("NW_I_AM_DEAD", TALKVOLUME_SILENT_TALK);

    //Shout Attack my target, only works with the On Spawn In setup
    SpeakString("NW_ATTACK_MY_TARGET", TALKVOLUME_SILENT_TALK);

    /* NOTE: the OnDeath user-defined event does not
    // trigger reliably and should probably be removed
    if(GetSpawnInCondition(NW_FLAG_DEATH_EVENT))
    {
         SignalEvent(OBJECT_SELF, EventUserDefined(1007));
    }*/
	
	ExecuteScript("prc_npc_death", OBJECT_SELF);
	
	ExecuteScript("prc_pwondeath", OBJECT_SELF);
}
