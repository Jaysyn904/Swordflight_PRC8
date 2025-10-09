//custom functions related to henchmen.
//#include "x0_i0_henchman"
#include "X0_INC_HENAI"
#include "x2_inc_itemprop"

//DECLARATIONS

//Levels up the henchman assigned to oPC
//Customized for particular henchmen
void LevelUpMyHenchman(object oPC);
//modified version of Bioware's HireHenchman function
void HireHench(object oPC, object oHench=OBJECT_SELF, int bAdd=TRUE);

//DEFINITIONS

//levels up the henchman assigned to oPC
//modified version of Bioware's LevelUpXP1Henchman function
void LevelUpMyHenchman(object oPC)
{
    if ( !GetIsObjectValid(oPC) )
        return;

    int i = 1;
    object oAssociate;
    for (i=1; i<= GetMaxHenchmen(); i++)
    {
        oAssociate = GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC, i);

        if ( GetIsObjectValid(oAssociate) )
        {
            // * Followers do not level up
            if (GetLocalInt(oAssociate, "X2_JUST_A_FOLLOWER") == FALSE)
            {
                int nResult;
                int nLevel = GetHitDice(oPC);
                string sTag = GetStringLowerCase(GetTag(oAssociate));

                /*if (sTag=="zagash001" || sTag=="jalar001")
                 {
                  nLevel==15;
                 }*/

                if (nLevel > 2 && sTag=="nierva001")
                 {
                  nLevel=nLevel-2;
                 }

                else if (nLevel > 1)
                 {
                  //arrange for the Henchman to lag one level behind the player
                  nLevel=nLevel-1;
                 }

                if (sTag == "zarala001")
                {
                 //object oZhide=GetItemPossessedBy(oAssociate,"airgenhide001");
                 object oZgarb=GetItemPossessedBy(oAssociate,"zararm001");
                 object oZcloak=GetItemPossessedBy(oAssociate,"zarcloak001");
                 int nAddpol=X2_IP_ADDPROP_POLICY_REPLACE_EXISTING;

                 LevelHenchmanUpTo(oAssociate, nLevel, CLASS_TYPE_INVALID,0, PACKAGE_NPC_BARD);

                 if (nLevel >= 5 && nLevel < 10 && GetLocalInt(oAssociate,"ITEMLEVEL") < 5)
                  {
                   //IPSafeAddItemProperty(oZhide,ItemPropertyBonusSavingThrowVsX(IP_CONST_SAVEVS_ELECTRICAL,2),0.0,nAddpol,FALSE,TRUE);
                   //IPSafeAddItemProperty(oZhide,ItemPropertyBonusSavingThrowVsX(IP_CONST_SAVEVS_SONIC,2),0.0,nAddpol,FALSE,TRUE);
                   if (GetIsObjectValid(oZgarb))
                    {
                     IPSafeAddItemProperty(oZgarb,ItemPropertyACBonus(2));
                     IPSafeAddItemProperty(oZgarb,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CHA,2),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertyBonusSavingThrow(IP_CONST_SAVEBASETYPE_FORTITUDE,2),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertySkillBonus(SKILL_CONCENTRATION,2),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertyDamageReduction(IP_CONST_DAMAGEREDUCTION_2,IP_CONST_DAMAGESOAK_5_HP),0.0,nAddpol,FALSE,TRUE);
                    }

                   IPSafeAddItemProperty(oZcloak,ItemPropertyBonusSpellResistance(IP_CONST_SPELLRESISTANCEBONUS_12));
                   SetLocalInt(oAssociate,"ITEMLEVEL",5);
                  }

                 else if (nLevel >= 10 && nLevel < 15 && GetLocalInt(oAssociate,"ITEMLEVEL") < 10)
                  {
                   if (GetIsObjectValid(oZgarb))
                    {
                     IPSafeAddItemProperty(oZgarb,ItemPropertyACBonus(3));
                     IPSafeAddItemProperty(oZgarb,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CHA,3),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertyBonusSavingThrow(IP_CONST_SAVEBASETYPE_FORTITUDE,3),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertySkillBonus(SKILL_CONCENTRATION,3),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertyDamageReduction(IP_CONST_DAMAGEREDUCTION_3,IP_CONST_DAMAGESOAK_5_HP),0.0,nAddpol,FALSE,TRUE);
                    }

                   IPSafeAddItemProperty(oZcloak,ItemPropertyBonusSpellResistance(IP_CONST_SPELLRESISTANCEBONUS_16));
                   SetLocalInt(oAssociate,"ITEMLEVEL",10);
                  }

                 else if (nLevel >= 15 && nLevel < 20 && GetLocalInt(oAssociate,"ITEMLEVEL") < 15)
                  {
                   if (GetIsObjectValid(oZgarb))
                    {
                     IPSafeAddItemProperty(oZgarb,ItemPropertyACBonus(4));
                     IPSafeAddItemProperty(oZgarb,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CHA,4),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertyBonusSavingThrow(IP_CONST_SAVEBASETYPE_FORTITUDE,4),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertySkillBonus(SKILL_CONCENTRATION,4),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertyDamageReduction(IP_CONST_DAMAGEREDUCTION_4,IP_CONST_DAMAGESOAK_5_HP),0.0,nAddpol,FALSE,TRUE);
                    }

                   IPSafeAddItemProperty(oZcloak,ItemPropertyBonusSpellResistance(IP_CONST_SPELLRESISTANCEBONUS_18));
                   SetLocalInt(oAssociate,"ITEMLEVEL",15);
                  }

                 else if (nLevel >= 20 && nLevel < 25 && GetLocalInt(oAssociate,"ITEMLEVEL") < 20)
                  {
                   if (GetIsObjectValid(oZgarb))
                    {
                     IPSafeAddItemProperty(oZgarb,ItemPropertyACBonus(5));
                     IPSafeAddItemProperty(oZgarb,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CHA,5),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertyBonusSavingThrow(IP_CONST_SAVEBASETYPE_FORTITUDE,5),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertySkillBonus(SKILL_CONCENTRATION,5),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertyDamageReduction(IP_CONST_DAMAGEREDUCTION_5,IP_CONST_DAMAGESOAK_5_HP),0.0,nAddpol,FALSE,TRUE);
                    }

                   IPSafeAddItemProperty(oZcloak,ItemPropertyBonusSpellResistance(IP_CONST_SPELLRESISTANCEBONUS_22));
                   SetLocalInt(oAssociate,"ITEMLEVEL",20);
                  }

                 else if (nLevel >= 25 && nLevel < 30 && GetLocalInt(oAssociate,"ITEMLEVEL") < 25)
                  {
                   if (GetIsObjectValid(oZgarb))
                    {
                     IPSafeAddItemProperty(oZgarb,ItemPropertyACBonus(6));
                     IPSafeAddItemProperty(oZgarb,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CHA,6),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertyBonusSavingThrow(IP_CONST_SAVEBASETYPE_FORTITUDE,6),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertySkillBonus(SKILL_CONCENTRATION,6),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertyDamageReduction(IP_CONST_DAMAGEREDUCTION_6,IP_CONST_DAMAGESOAK_5_HP),0.0,nAddpol,FALSE,TRUE);
                    }

                   IPSafeAddItemProperty(oZcloak,ItemPropertyBonusSpellResistance(IP_CONST_SPELLRESISTANCEBONUS_24));
                   SetLocalInt(oAssociate,"ITEMLEVEL",25);
                  }

                 else if (nLevel >= 30 && nLevel < 35 && GetLocalInt(oAssociate,"ITEMLEVEL") < 30)
                  {
                   if (GetIsObjectValid(oZgarb))
                    {
                     IPSafeAddItemProperty(oZgarb,ItemPropertyACBonus(7));
                     IPSafeAddItemProperty(oZgarb,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CHA,7),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertyBonusSavingThrow(IP_CONST_SAVEBASETYPE_FORTITUDE,7),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertySkillBonus(SKILL_CONCENTRATION,7),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertyDamageReduction(IP_CONST_DAMAGEREDUCTION_7,IP_CONST_DAMAGESOAK_5_HP),0.0,nAddpol,FALSE,TRUE);
                    }

                   IPSafeAddItemProperty(oZcloak,ItemPropertyBonusSpellResistance(IP_CONST_SPELLRESISTANCEBONUS_28));
                   SetLocalInt(oAssociate,"ITEMLEVEL",30);
                  }

                 else if (nLevel >= 35 && nLevel < 40 && GetLocalInt(oAssociate,"ITEMLEVEL") < 35)
                  {
                   if (GetIsObjectValid(oZgarb))
                    {
                     IPSafeAddItemProperty(oZgarb,ItemPropertyACBonus(8));
                     IPSafeAddItemProperty(oZgarb,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CHA,8),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertyBonusSavingThrow(IP_CONST_SAVEBASETYPE_FORTITUDE,8),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertySkillBonus(SKILL_CONCENTRATION,8),0.0,nAddpol,FALSE,TRUE);
                     IPSafeAddItemProperty(oZgarb,ItemPropertyDamageReduction(IP_CONST_DAMAGEREDUCTION_8,IP_CONST_DAMAGESOAK_5_HP),0.0,nAddpol,FALSE,TRUE);
                    }

                   IPSafeAddItemProperty(oZcloak,ItemPropertyBonusSpellResistance(IP_CONST_SPELLRESISTANCEBONUS_30));
                   SetLocalInt(oAssociate,"ITEMLEVEL",35);
                  }
                 }

                /*else if (sTag=="nierva001")
                 {
                  LevelHenchmanUpTo(oAssociate,nLevel,CLASS_TYPE_PALADIN,40,PACKAGE_NPC_ROGUE,PACKAGE_NPC_ARIBETH_PALADIN);
                 }

                /*else if (sTag=="barghun001")
                 {
                  LevelHenchmanUpTo(oAssociate,nLevel,CLASS_TYPE_DWARVEN_DEFENDER,30,PACKAGE_FIGHTER,PACKAGE_DWARVEN_DEFENDER);
                 }

                else if (sTag=="ishadin001")
                 {
                  LevelHenchmanUpTo(oAssociate,nLevel,CLASS_TYPE_PALADIN,40,PACKAGE_NPC_ROGUE,PACKAGE_NPC_ARIBETH_PALADIN);
                 }

                else if (sTag=="talu001")
                 {
                  LevelHenchmanUpTo(oAssociate,nLevel,CLASS_TYPE_INVALID,0,PACKAGE_NPC_SORCERER);
                 }

                else if (sTag=="snajagh001")
                 {
                  LevelHenchmanUpTo(oAssociate,nLevel,CLASS_TYPE_CLERIC,40,PACKAGE_FIGHTER,PACKAGE_NPC_CLERIC_LINU);
                 }*/

                //Remember to set "X0_L_LEVELRULES" on Henchman to finetune leveling in multiple classes, where appropriate.
                else if (sTag=="chelys001")
                 {
                  LevelHenchmanUpTo(oAssociate,nLevel,CLASS_TYPE_BLACKGUARD,30,PACKAGE_NPC_ROGUE,PACKAGE_NPC_ARIBETH_BLACKGUARD);
                 }

                else if (sTag=="garad001")
                 {
                  LevelHenchmanUpTo(oAssociate,nLevel,CLASS_TYPE_WEAPON_MASTER,28,PACKAGE_NPC_FT_WEAPONMASTER,PACKAGE_NPC_FT_WEAPONMASTER_VALEN_2);
                 }

                //For now at least these henchmen will just be at a preset level
                else if (sTag != "schnella001" && sTag != "jalkesi001" && sTag != "korzob001" && GetStringLeft(sTag,9) != "broadfoot")
                 {
                  LevelHenchmanUpTo(oAssociate,nLevel);
                 }
            }
        }
    }
}

//modified version of Bioware's HireHenchman function
void HireHench(object oPC, object oHench=OBJECT_SELF, int bAdd=TRUE)
{
    if ( !GetIsObjectValid(oPC) || !GetIsObjectValid(oHench) )
    {
        return;
    }
//    SpawnScriptDebugger();

    // Fire the PC's former henchman if necessary
//    object oFormerHench = GetAss*ociate(ASSOCIATE_TYPE_HENCHMAN, oPC, 1);
    int nCountHenchmen = X2_GetNumberOfHenchmen(oPC);
    //*Altered*//int nNumberOfFollowers = X2_GetNumberOfHenchmen(oPC, TRUE);
    // * The true number of henchmen are the number of hired
    //*Altered*//nCountHenchmen = nCountHenchmen ;

    int nMaxHenchmen = GetMaxHenchmen(); //*Altered: should allow use of more than 2 henchmen, if needed.

    // Adding this henchman would exceed the module imposed
    // henchman limit.
    // Fire the first henchman
    // The third slot is reserved for the follower //*Altered
    if ( (nCountHenchmen  >= nMaxHenchmen) && bAdd == TRUE)
    {
        X2_FireFirstHenchman(oPC);
    }

/*    if (GetIsObjectValid(oFormerHench) && bAdd == TRUE)
    {
        DBG_msg("Firing former henchman");
        FireHenchman(oPC, oFormerHench);
    }
    else
    {
        DBG_msg("No valid former henchman");
    }
*/
    // Mark the henchman as working for the given player
    if (!GetPlayerHasHired(oPC, oHench))
    {
        // This keeps track if the player has EVER hired this henchman
        // Floodgate only (XP1). Should never store info to a database as game runs, only between modules or in Persistent setting
        if (GetLocalInt(GetModule(), "X2_L_XP2") !=  1)
        {
            SetPlayerHasHiredInCampaign(oPC, oHench);
        }
        SetPlayerHasHired(oPC, oHench);
    }
    SetLastMaster(oPC, oHench);

    // Clear the 'quit' setting in case we just persuaded
    // the henchman to rejoin us.
    SetDidQuit(oPC, oHench, FALSE);

    // If we're hooking back up with the henchman after s/he
    //  died, clear that.
    SetDidDie(FALSE, oHench);
    SetKilled(oPC, oHench, FALSE);
    SetResurrected(oPC, oHench, FALSE);

    // Turn on standard henchman listening patterns
    SetAssociateListenPatterns(oHench);

    // By default, companions come in with Attack Nearest and Follow
    // modes enabled.
    SetLocalInt(oHench,
                "NW_COM_MODE_COMBAT",ASSOCIATE_COMMAND_ATTACKNEAREST);
    SetLocalInt(oHench,
                "NW_COM_MODE_MOVEMENT",ASSOCIATE_COMMAND_FOLLOWMASTER);

    // Add the henchman
    //*Use Custom Level-Up here and adjust XP scale
    int nScale=GetModuleXPScale()+1;

    if (bAdd == TRUE)
    {
        AddHenchman(oPC, oHench);
        DelayCommand(1.0, AssignCommand(oHench, LevelUpMyHenchman(oPC)));
        SetModuleXPScale(nScale);
        SendMessageToPC(oPC,"XP Scale Adjusted for Added Henchman");
    }

}

//void main() {}
