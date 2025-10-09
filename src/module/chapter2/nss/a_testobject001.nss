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

     //object oJump=GetObjectByTag("wp_ambushentrance001");
     //object oJump=GetObjectByTag("wp_hideoutexit001");
     object oJump=GetObjectByTag("wp_testpoint00"+sJump);

     //GiveXPToCreature(oPC,3000);
    //AddJournalQuestEntry("j_inasletter",6,oPC);
     AssignCommand(oPC,JumpToObject(oJump));
     SetLocalInt(GetModule(),"TESTJUMP",nJump);

    }
}
