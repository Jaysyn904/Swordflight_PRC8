//sar_oeacid001
#include "x2_inc_toollib"

void main()
{
 object oPC=GetEnteringObject();
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 float fSet=GetLocalFloat(oSelf,"MYOFFSET");
 object oDeva=GetObjectByTag("deva201");
 int nAlign=GetAlignmentGoodEvil(oPC);

 if (!GetIsPC(oPC))
  return;

 SetLocalInt(oSelf,"PCHERE",TRUE);
 DelayCommand(5.0,ExecuteScript("s_acid002",oSelf));

 if (nDone==FALSE)
  {
   TLChangeAreaGroundTilesEx(oSelf,X2_TL_GROUNDTILE_SEWER_WATER,fSet);
   SetLocalInt(oSelf,"ONCEDONE",TRUE);

   if (nAlign==ALIGNMENT_EVIL)
    AdjustReputation(oPC,oDeva,-100);
  }
}
