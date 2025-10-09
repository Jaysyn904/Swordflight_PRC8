//script for hiring a henchman.

#include "s_library002"

void main()
{
 object oSelf=OBJECT_SELF;
 object oPC=GetPCSpeaker();
 object oNote;

 SetPlotFlag(oSelf,FALSE);
 SetImmortal(oSelf,FALSE);

 HireHench(oPC);
 SetMapPinEnabled(oNote,1);
}
