//sar_oeacid001
#include "x2_inc_toollib"

void main()
{
 object oPC=GetEnteringObject();
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 float fSet=GetLocalFloat(oSelf,"MYOFFSET");

 if (!GetIsPC(oPC))
  return;

 if (nDone==FALSE)
  {
   TLChangeAreaGroundTilesEx(oSelf,X2_TL_GROUNDTILE_WATER,fSet);
   SetLocalInt(oSelf,"ONCEDONE",TRUE);
  }
}
