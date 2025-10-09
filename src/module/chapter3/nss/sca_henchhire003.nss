//script for hiring a henchman.

#include "s_library002"

void main()
{
 object oSelf=OBJECT_SELF;
 object oPC=GetPCSpeaker();
 string sTag=GetTag(OBJECT_SELF);
 object oMod=GetModule();
 int nAlign=GetGoodEvilValue(oPC);
 object oTrig=GetNearestObjectByTag("tg_krzbspeak001");

 SetLocalString(oTrig,"MYSPEAKER","X");
 SetPlotFlag(oSelf,FALSE);
 SetImmortal(oSelf,FALSE);
 HireHench(oPC);
 SetLocalInt(oSelf,"PCTALK",1);
}
