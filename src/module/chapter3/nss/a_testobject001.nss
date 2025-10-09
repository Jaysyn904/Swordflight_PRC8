#include "x2_inc_switches"
#include "x2_inc_itemprop"
#include "nw_i0_plot"

void main()
{
    int nEvent =GetUserDefinedItemEventNumber();
    object oPC;
    object oItem;


    if (nEvent == X2_ITEM_EVENT_ACTIVATE)
    {
     oPC = GetItemActivator();
     oItem  = GetItemActivated();

     int nJump=GetLocalInt(GetModule(),"TESTJUMP")+1;
     string sJump=IntToString(nJump);

     object oJump=GetObjectByTag("wp_testpoint00"+sJump);

     if (nJump==1)
      {
       AssignCommand(oPC,JumpToObject(oJump));
       SetLocalInt(GetModule(),"TESTJUMP",nJump);
       SetLocalInt(GetModule(),"FAMILIARBOOST",TRUE);
      }

     else
      {
       AssignCommand(oPC,JumpToObject(oJump));
       SetLocalInt(GetModule(),"TESTJUMP",nJump);
      }

     //object oAreaA=GetObjectByTag("ar_dhallc001");
     //object oAreaB=GetObjectByTag("ar_dhallc002");

     //SetLocalInt(oAreaA,"PCHERE",TRUE);
     //SetLocalInt(oAreaB,"PCHERE",TRUE);

     //AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_valkpt005")));
     //SetLocalFloat(GetModule(),"MAINQUEST",3.2);
    }
}
