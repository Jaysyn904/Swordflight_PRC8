#include "x2_inc_toollib"

void main()
{
 object oPC=GetEnteringObject();
 object oSelf=OBJECT_SELF;
 object oMod=GetModule();
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 float fSet=GetLocalFloat(oSelf,"MYOFFSET");
 int nCount=GetLocalInt(oMod,"ORCUSCOUNT");


 if (!GetIsPC(oPC))
  return;

 SetLocalInt(oSelf,"PCHERE",TRUE);
 DelayCommand(5.0,ExecuteScript("s_cold001",oSelf));

 if (nDone==FALSE)
  {
   TLChangeAreaGroundTilesEx(oSelf,X2_TL_GROUNDTILE_ICE,fSet);
   SetLocalInt(oSelf,"ONCEDONE",TRUE);
   SetLocalInt(oMod,"ORCUSCOUNT",nCount+1);
  }
}
