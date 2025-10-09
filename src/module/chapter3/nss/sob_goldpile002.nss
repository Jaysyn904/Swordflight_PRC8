//Slightly Modified version of Bioware (HOU Ch.2) script: q3_create_gold
//:: Original Credits:
//:: Created By: Brent
//:: Created On: February 26 2001

//Container gives PC a small, randomized quantity of gold and then destroys itself.
//Place in OnUsed Slot. Use to simulate loose piles of gold lying around.

#include "NW_O2_CONINCLUDE"

void main()

{
    int nDoOnce = GetLocalInt(OBJECT_SELF, "DO_ONCE");
    if(nDoOnce == 1)
        return;
    SetLocalInt(OBJECT_SELF, "DO_ONCE", 1);

    int nStack = Random(200) + 100;
    //CreateItemOnObject("nw_it_gold001", OBJECT_SELF, nStack);
    GiveGoldToCreature(GetLastOpenedBy(), nStack);
    AssignCommand(GetLastOpenedBy(), PlaySound("it_coins"));
    DestroyObject(OBJECT_SELF);
    ShoutDisturbed();
}
