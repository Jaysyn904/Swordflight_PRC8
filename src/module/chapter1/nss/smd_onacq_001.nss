/*OnAcquire script for the module (written using x2_mod_def_aqu as a base).
Adjusts PCs Alignment for stealing.
Need to insure that alignment is not adjusted just for recovering traps,
or for plot items that PC has a presumably legitimate reason for pickpocketing.
Possible problems if "Stolen" Flag is needed for other purposes,
as "Stolen" flag is unchecked to prevent constant alignment changes
caused by dropping and reacquiring the item-this may require modification.
Also possible problem if there is a plot item which should trigger alignment change for stealing.
*/

#include "x2_inc_switches"
void main()
{
     object oItem=GetModuleItemAcquired();
     string sItemA=GetStringLeft(GetTag(oItem),10);
     string sItemB=GetStringLeft(GetTag(oItem),4);
     object oPC=GetModuleItemAcquiredBy();
     int nAsc=GetAssociateType(oPC);

      if (nAsc != ASSOCIATE_TYPE_NONE)
       {
        //The master is responsible for the behavior of his henchmen.
        oPC=GetMaster(oPC);
       }

     if (GetStolenFlag(oItem)==TRUE && GetPlotFlag(oItem)==FALSE
         && sItemA != "NW_IT_TRAP" && sItemA !="X2_IT_TRAP")
      {
       if (GetIsPC(oPC) && GetAlignmentGoodEvil(oPC)==ALIGNMENT_GOOD)
        {
         AdjustAlignment(oPC,ALIGNMENT_EVIL,2);
         FloatingTextStringOnCreature("You have stolen something.",oPC);
         //SetStolenFlag(oItem,FALSE);
        }

       else if (GetIsPC(oPC))
        {
         AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
         FloatingTextStringOnCreature("You have stolen something.",oPC);
         //SetStolenFlag(oItem,FALSE);
        }
      }

     if (sItemB != "stln")
      {
       SetStolenFlag(oItem,FALSE);
      }


     // * Generic Item Script Execution Code
     // * If MODULE_SWITCH_EXECUTE_TAGBASED_SCRIPTS is set to TRUE on the module,
     // * it will execute a script that has the same name as the item's tag
     // * inside this script you can manage scripts for all events by checking against
     // * GetUserDefinedItemEventNumber(). See x2_it_example.nss
     if (GetModuleSwitchValue(MODULE_SWITCH_ENABLE_TAGBASED_SCRIPTS) == TRUE)
     {
        SetUserDefinedItemEventNumber(X2_ITEM_EVENT_ACQUIRE);
        int nRet =   ExecuteScriptAndReturnInt(GetUserDefinedItemEventScriptName(oItem),OBJECT_SELF);
        if (nRet == X2_EXECUTE_SCRIPT_END)
        {
           return;
        }

     }

}
