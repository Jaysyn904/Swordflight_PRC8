#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 string sDest=GetLocalString(OBJECT_SELF,"MYJUMP");
 location lDest=GetLocation(GetObjectByTag(sDest));
 int nDone=GetLocalInt(OBJECT_SELF,"REWARDDONE");
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");

 FullJump(oPC,lDest);

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"REWARDDONE",TRUE);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }
}
