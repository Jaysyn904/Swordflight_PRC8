#include "s_library001"
void main()
{
 object oPC=GetPCSpeaker();
 string sDest=GetLocalString(OBJECT_SELF,"MYJUMP");
 location lDest=GetLocation(GetObjectByTag(sDest));
 int nDone=GetLocalInt(OBJECT_SELF,"PCTALK");

 FullJump(oPC,lDest);

 if (nDone < 1)
  {
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   FloatingTextStringOnCreature("This portal only takes you to the other side of this same room. Given how useless this is, you suspect it can be configured to take one other places, but no means of doing so is apparent.",oPC);
   GiveXPToCreature(oPC,10);
  }
}
