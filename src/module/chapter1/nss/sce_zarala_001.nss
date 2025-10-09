//script for aborted conversation with Zarala.

#include "s_henchfuncs001"

void main()
{
 int nZar=GetLocalInt(GetModule(),"ZARALA");
 int nPlot=GetLocalInt(GetModule(),"ZARPLOT");

 if (nZar==0)
 {
  if (nPlot==3)
   {
    SetPlotFlag(OBJECT_SELF, FALSE);
    SetImmortal(OBJECT_SELF, FALSE);
    SetLocalInt(GetModule(),"ZARALA",1);
    SetModuleXPScale(6);
    SendMessageToPC(GetPCSpeaker(),"XP Scale Adjusted for Added Henchman");

    HireHench(GetPCSpeaker());
   }
 }
}
