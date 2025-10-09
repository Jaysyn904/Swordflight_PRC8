//Modified version of X0_CH_HEN_HEART
//OnHeartbeat event handler for henchmen/associates.
//Customized for Zarala

//#include "X0_INC_HENAI"
#include "s_library002"

void main()
{
 object oMast=GetFirstPC();

    /*if (!GetIsDead(OBJECT_SELF) && !IsInConversation(OBJECT_SELF)
        && GetAssociateType(OBJECT_SELF) == ASSOCIATE_TYPE_NONE
        && GetLocalInt(GetModule(),"ZARALA") == 1
        && !GetHasEffect(EFFECT_TYPE_PETRIFY,OBJECT_SELF) && GetTag(GetArea(OBJECT_SELF)) != "ar_ship001")
     {
      AssignCommand(OBJECT_SELF,JumpToLocation(GetLocation(oMast)));
      HireHench(oMast,OBJECT_SELF);
      SpeakString("You're not getting rid of me that easily!");
     }*/

    if (GetHasEffect(EFFECT_TYPE_PETRIFY,OBJECT_SELF))
     {
      FloatingTextStringOnCreature("Zarala has been petrified. You have no more than one or two hours to restore her to life.",oMast);
      DelayCommand(540.0,ExecuteScript("s_zardeath001",GetModule()));
     }

    if (GetItemInSlot(INVENTORY_SLOT_HEAD) != OBJECT_INVALID
        && !GetIsDead(OBJECT_SELF) && !IsInConversation(OBJECT_SELF)
        && GetAssociateType(OBJECT_SELF) == ASSOCIATE_TYPE_HENCHMAN
        && !GetHasEffect(EFFECT_TYPE_PETRIFY,OBJECT_SELF))
     {
      AssignCommand(OBJECT_SELF,ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_HEAD)));
      AssignCommand(OBJECT_SELF,ActionSpeakString("I don't like wearing helmets, they mess up my hair. I'm taking this off."));
     }

     //BMC stuff: Don't do anything if we have have been recently commanded
            if (GetLocalInt(OBJECT_SELF, "bmc_active"))
            {
                return;
            }

    // SpawnScriptDebugger();

    // If the henchman is in dying mode, make sure
    // they are non commandable. Sometimes they seem to
    // 'slip' out of this mode
    int bDying = GetIsHenchmanDying();

    if (bDying == TRUE)
    {
        int bCommandable = GetCommandable();
        if (bCommandable == TRUE)
        {
            // lie down again
            ActionPlayAnimation(ANIMATION_LOOPING_DEAD_FRONT,
                                          1.0, 65.0);
           SetCommandable(FALSE);
        }
    }

    // If we're dying or busy, we return
    // (without sending the user-defined event)
    if(GetAssociateState(NW_ASC_IS_BUSY) ||
       bDying)
        return;

    // Check to see if should re-enter stealth mode
    if (GetIsInCombat() == FALSE)
    {
        int nStealth=GetLocalInt(OBJECT_SELF, "X2_HENCH_STEALTH_MODE");
        if((nStealth == 1 || nStealth == 2)
            && GetActionMode(OBJECT_SELF, ACTION_MODE_STEALTH) == FALSE)
            {
                SetActionMode(OBJECT_SELF, ACTION_MODE_STEALTH, TRUE);
            }
    }

    // * checks to see if a ranged weapon was being used
    // * if so, it equips it back
    if (GetIsInCombat() == FALSE)
    {        //   SpawnScriptDebugger();
        object oRight = GetLocalObject(OBJECT_SELF, "X0_L_RIGHTHAND");
        if (GetIsObjectValid(oRight) == TRUE)
        {    // * you always want to blank this value, if it not invalid
            SetLocalObject(OBJECT_SELF, "X0_L_RIGHTHAND", OBJECT_INVALID);
            if (GetWeaponRanged(oRight) == TRUE)
            {
                ClearAllActions();
                bkEquipRanged(OBJECT_INVALID, TRUE, TRUE);
                //ActionEquipItem(
                return;

            }
        }
    }

 ExecuteScript("nw_ch_ac1", OBJECT_SELF);
}

