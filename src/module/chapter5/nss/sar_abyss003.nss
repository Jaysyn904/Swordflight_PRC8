#include "x2_inc_toollib"

void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;

 if (!GetIsPC(oPC))
  return;

 TLChangeAreaGroundTilesEx(oArea,X2_TL_GROUNDTILE_CAVEFLOOR,0.01);
 SetLocalInt(oArea,"PCHERE",TRUE);
}
