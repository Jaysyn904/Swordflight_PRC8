#include "x2_inc_toollib"

void main()
{
 object oPC=GetEnteringObject();
 int nSewer=GetLocalInt(GetModule(),"SEWERAREA4");
 object oArea=OBJECT_SELF;

 if (GetIsPC(oPC) && nSewer==FALSE)
  {
   TLChangeAreaGroundTiles(oArea,X2_TL_GROUNDTILE_SEWER_WATER,13,7,2.9);
   SetLocalInt(GetModule(),"SEWERAREA4",TRUE);
  }
}
