//Slightly Modified version of Bioware (HOU Ch.2) script: q3_create_gold
//:: Original Credits:
//:: Created By: Brent
//:: Created On: February 26 2001

//Container gives PC a small, randomized quantity of gold and then destroys itself.
//Place in OnUsed Slot. Use to simulate loose piles of gold lying around.

#include "NW_O2_CONINCLUDE"

void main()

{
    int nWealth=GetGold(GetFirstPC());
    int nStart=GetLocalInt(GetModule(),"STARTGOLD");
    int nLevel=GetHitDice(GetFirstPC());
    string sArea=GetTag(GetArea(OBJECT_SELF));

    int nDoOnce = GetLocalInt(OBJECT_SELF, "DO_ONCE");
    if(nDoOnce == 1)
        return;
    SetLocalInt(OBJECT_SELF, "DO_ONCE", 1);

    int nStack = Random(400) + 200 + (nLevel *2); //(200), 100

    if (nStart < 25000)
      nStack=nStack+30+d12(); //25, d10()

    if (nWealth < 25000)
      nStack=nStack+30+d12();

    if (GetStringLeft(sArea,9)=="ar_dragon")
     nStack=(nStack*4)+500;

    //CreateItemOnObject("nw_it_gold001", OBJECT_SELF, nStack);
    GiveGoldToCreature(GetLastOpenedBy(), nStack);
    AssignCommand(GetLastOpenedBy(), PlaySound("it_coins"));
    DestroyObject(OBJECT_SELF);
    ShoutDisturbed();
}
