#include "x2_inc_toollib"

void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 int nDone=GetLocalInt(oArea,"ONCEDONE");

 if (GetIsPC(oPC) && nDone==FALSE)
  {
   TLChangeAreaGroundTiles(oArea,X2_TL_GROUNDTILE_WATER,5,6,1.9);
   SetLocalInt(oArea,"ONCEDONE",TRUE);
  }
}
