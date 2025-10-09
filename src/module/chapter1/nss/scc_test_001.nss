//::///////////////////////////////////////////////
//:: FileName scc_test_001
//:://////////////////////////////////////////////
//:://////////////////////////////////////////////
//:: Created By: Script Wizard
//:: Created On: 12-08-2006 12:52:24 AM
//:://////////////////////////////////////////////
//Have Zarala join immediately for testing purposes.

#include "nw_i0_tool"

int StartingConditional()
{

    // Make sure the PC speaker has these items in their inventory
    if(!HasItem(GetPCSpeaker(), "a_testobject001"))
        return FALSE;

    return TRUE;
}
