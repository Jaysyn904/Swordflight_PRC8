#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nLevel=GetXP(oPC);
 int nXPA=100;
 int nXPB=0;

 if (nLevel < 120000)
  {
   nXPB=120000-nLevel;
  }

 int nXP=nXPA+nXPB;

 if (nCount==1)
  {
   AddJournalQuestEntry("j_calescape",2,oPC);
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"PCTALK",0);
  }

 WalkWayPoints();
}
