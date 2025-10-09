//script for hiring a henchman.

#include "s_library002"

void main()
{
 object oSelf=OBJECT_SELF;
 object oPC=GetPCSpeaker();
 string sTag=GetTag(OBJECT_SELF);
 object oMod=GetModule();
 object oOther;

 SetPlotFlag(oSelf,FALSE);
 SetImmortal(oSelf,FALSE);

 if (sTag=="talu001")
  {
   oOther=GetObjectByTag("snajagh001");

   if (!GetIsDead(oOther))
    SetLocalInt(oOther,"PCTALK",8);
  }

 else if (sTag=="snajagh001")
  {
   oOther=GetObjectByTag("talu001");

   if (!GetIsDead(oOther))
    SetLocalInt(oOther,"PCTALK",8);
  }

 HireHench(oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",4);
 SetLocalInt(OBJECT_SELF,"SPELLSET",FALSE);
}
