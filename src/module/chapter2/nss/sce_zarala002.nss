#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nXPa=GetJournalQuestExperience("j_kadzialetter");
 int nQuestA=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zartrain");
 int nQuestB=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_swordlore");

 if (nCount < 1)
  {
   CreateItemOnObject("zarletter001",oPC);
   SetLocked(GetObjectByTag("dr_zekar001"),FALSE);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   AddJournalQuestEntry("j_kadzialetter",1,oPC);
  }

 /*else if (nCount < 2)
  {
   GiveGoldToCreature(oPC,50);
   GiveXPToCreature(oPC,nXPa);
   AddJournalQuestEntry("j_kadzialetter",6,oPC);
   AddJournalQuestEntry("j_inasletter",1,oPC);
   CreateItemOnObject("zarletter002",oPC);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);

   if (GetLocalInt(GetModule(),"SCHOLARAREA")==FALSE)
    {
     SetLocalInt(GetModule(),"SCHOLARAREA",TRUE);
     SendMessageToPC(oPC,"You now have access to the Scholar's Corner area.");
    }
  }*/
 else if (nCount==3)
  {
   AddJournalQuestEntry("j_inasletter",6,oPC);
  }

 else if (nCount==4 && nQuestA < 1)
  {
   GiveGoldToCreature(oPC,1000);
   AddJournalQuestEntry("j_zartrain",1,oPC);
  }

 else if (nCount==6 && nQuestB < 1)
  {
   AddJournalQuestEntry("j_swordlore",1,oPC);
  }

 else if (nCount==7 && nQuestB < 2)
  {
   AddJournalQuestEntry("j_swordlore",2,oPC);
  }

 WalkWayPoints();
}
