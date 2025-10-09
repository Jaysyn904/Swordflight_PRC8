#include "s_library002"

void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 object oMod=GetModule();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nCount==1 && GetLocalInt(oMod,"ZARALA")==FALSE)
  {
   SetPlotFlag(oSelf,FALSE);
   SetImmortal(oSelf,FALSE);
   HireHench(oPC);
   SetLocalInt(oMod,"ZARALA",TRUE);
   DelayCommand(0.75,OpenInventory(oSelf,oPC));
  }

 //WalkWayPoints();
}
