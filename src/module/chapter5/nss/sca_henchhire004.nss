//script for hiring a henchman.

#include "s_library002"

void main()
{
 object oSelf=OBJECT_SELF;
 object oPC=GetPCSpeaker();
 string sTag=GetTag(OBJECT_SELF);
 object oMod=GetModule();

 SetPlotFlag(oSelf,FALSE);
 SetImmortal(oSelf,FALSE);

 HireHench(oPC);

 if (sTag=="zarala001")
  {
   SetLocalInt(oMod,"ZARALA",TRUE);
  }

 SetLocalInt(oSelf,"HARPPLOT",1);
}
