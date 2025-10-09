//script for taking on Zarala as a henchman.

#include "s_henchfuncs001"

void main()
{
 SetPlotFlag(OBJECT_SELF, FALSE);
 SetImmortal(OBJECT_SELF, FALSE);
 SetLocalInt(GetModule(),"ZARALA",1);
 SetLocalInt(GetModule(),"ZARPLOT",1);

 HireHench(GetPCSpeaker());
 DoSinglePlayerAutoSave();
}
