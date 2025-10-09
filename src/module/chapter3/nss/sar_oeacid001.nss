#include "x2_inc_toollib"

void main()
{
 object oPC=GetEnteringObject();
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 float fSet=GetLocalFloat(oSelf,"MYOFFSET");

 if (!GetIsPC(oPC))
  return;

 SetLocalInt(oSelf,"PCHERE",TRUE);
 DelayCommand(5.0,ExecuteScript("s_acid001",oSelf));

 if (nDone==FALSE)
  {
   TLChangeAreaGroundTilesEx(oSelf,X2_TL_GROUNDTILE_SEWER_WATER,fSet);
   SetLocalInt(oSelf,"ORBSTATUS",1);
   SetLocalInt(oSelf,"ONCEDONE",TRUE);
  }
}
