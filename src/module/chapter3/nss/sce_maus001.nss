#include "s_library001"

void main()
{
 object oPC=GetFirstPC();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nDone=GetLocalInt(OBJECT_SELF,"QUEST");
 object oDoorA=GetObjectByTag("dr_arnsar001");
 object oDoorB=GetObjectByTag("dr_arnsar003");
 object oDoorC=GetObjectByTag("dr_arnsar005");
 object oNote=GetObjectByTag("wp_arnsar001");
 location lSparkA=GetLocation(GetObjectByTag("wp_arnsar002"));
 location lSparkB=GetLocation(GetObjectByTag("wp_arnsar003"));
 object oDoorD=GetObjectByTag("dr_arnsar013");

 if (nTalk==2 && nDone < 1)
  {
   AddJournalQuestEntry("j_arnsar",1,oPC);
   SetLockKeyRequired(oDoorA,FALSE);
   SetLockKeyRequired(oDoorB,FALSE);
   SetLockKeyRequired(oDoorC,FALSE);
   SetLocalInt(oDoorA,"PCTALK",1);
   SetLocalInt(oDoorA,"PCTALK",1);
   SetLocalInt(oDoorA,"PCTALK",1);
   SetMapPinEnabled(oNote,1);
   CreateObject(OBJECT_TYPE_PLACEABLE,"sparkblue001",lSparkA,FALSE,"sparkblue101");
   CreateObject(OBJECT_TYPE_PLACEABLE,"sparkblue001",lSparkB,FALSE,"sparkblue102");
   MakeIndestructible(oDoorD);
   SetLocalInt(OBJECT_SELF,"QUEST",1);
  }

 if (nTalk==3 && nDone < 2)
  {
   AddJournalQuestEntry("j_celestial",1,oPC);
   SetLocalInt(OBJECT_SELF,"QUEST",2);
  }

 if (nTalk==5 && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_celestial") < 3)
  {
   AddJournalQuestEntry("j_celestial",3,oPC);
  }
}
