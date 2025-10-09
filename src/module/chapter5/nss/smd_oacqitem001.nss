/*OnAcquire script for the module (written using x2_mod_def_aqu as a base).
Adjusts PCs Alignment for stealing.
*/

#include "x2_inc_switches"
void main()
{
     object oItem=GetModuleItemAcquired();
     string sItemA=GetStringLeft(GetTag(oItem),10);
     string sItemB=GetStringLeft(GetTag(oItem),4);
     object oPC=GetModuleItemAcquiredBy();
     int nAsc=GetAssociateType(oPC);
     int nRndA=Random(5)+1;
     int nRndB=6+Random(23);
     int nCheck=GetLocalInt(oItem,"ONCESTOLEN");
     int nChkB=GetLocalInt(oItem,"SPECSTOLEN");
     int nSpecCount=GetLocalInt(GetModule(),"SPECSTOLEN");

     int nGund=GetLocalInt(GetModule(),"GUNDDONE");

     if (GetTag(oPC)=="gund001" && GetTag(oItem)=="gobrecall001" && nGund==FALSE)
      {
       SetDroppableFlag(oItem,FALSE);
       SetLocalInt(GetModule(),"GUNDDONE",TRUE);
      }

     else if (nAsc != ASSOCIATE_TYPE_NONE)
       {
        //The master is responsible for the behavior of his henchmen.
        oPC=GetMaster(oPC);
       }

     //Special items for which normal rules won't work
     if (GetTag(oItem)=="cultbook001")
      return;

     if (GetStolenFlag(oItem)==TRUE && GetPlotFlag(oItem)==FALSE
         && sItemA != "NW_IT_TRAP" && sItemA !="X2_IT_TRAP" && sItemA != "legittheft"
         && nCheck==FALSE && nChkB==FALSE && sItemA != "debtbag001" && sItemA != "sandarbone"
         && sItemA != "kozjump001")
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

       if (nRndA==5 && sItemB != "stln")
        {
         GiveXPToCreature(oPC,nRndB);
         SendMessageToPC(oPC,"You are becoming a more accomplished thief.");
        }

       /*
        object oKel=GetObjectByTag("ishadin001");
        object oTalu=GetObjectByTag("talu001");
        object oSnaj=GetObjectByTag("snajagh001");
        object oJal=GetObjectByTag("jalar001");

        int nCountA=GetLocalInt(oKel,"HENCHTHEFT");
        int nCountB=GetLocalInt(oTalu,"HENCHTHEFT");
        int nCountC=GetLocalInt(oSnaj,"HENCHTHEFT");
        int nCountD=GetLocalInt(oJal,"HENCHTHEFT");

       if (GetIsPC(oPC) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oKel)
           && GetLocalInt(oKel,"HENCHBREAK") < 1 && nCountA > 5)
        {
         SetLocalInt(oKel,"HENCHBREAK",1);
        }

       else if (GetIsPC(oPC) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oKel)
           && GetLocalInt(oKel,"HENCHBREAK") < 1)
        {
         SetLocalInt(oKel,"HENCHTHEFT",nCountA+1);
         AssignCommand(oKel,SpeakString("You have no business stealing that! If you wish to remain on friendly terms with me you will cease such actions."));
        }



       if (GetIsPC(oPC) && GetAssociateType(oJal)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oJal)
           && GetLocalInt(oJal,"HENCHBREAK") < 1 && nCountD > 5)
        {
         SetLocalInt(oJal,"HENCHBREAK",1);
        }

       else if (GetIsPC(oPC) && GetAssociateType(oJal)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oJal)
           && GetLocalInt(oJal,"HENCHBREAK") < 1)
        {
         SetLocalInt(oJal,"HENCHTHEFT",nCountD+1);
         AssignCommand(oJal,SpeakString("I don't see that we have adequate reason to be stealing things like this. Please desist."));
        }*/
      }

     if (sItemB != "stln")
      {
       SetStolenFlag(oItem,FALSE);
      }

     else if (sItemB== "stln" && nCheck==FALSE) //&& GetTag(oItem) != "stlnlotus001")
      {
       SetLocalInt(oItem,"ONCESTOLEN",TRUE);
      }

     if (nChkB==TRUE)
      {
       SetLocalInt(oItem,"SPECSTOLEN",FALSE);
       SetLocalInt(GetModule(),"SPECSTOLEN",nSpecCount+1);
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
