#include "s_library002"

void main()
{
 object oPC=GetPCSpeaker();
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 object oGund=GetObjectByTag("gund001");
 int nXP=GetJournalQuestExperience("j_candlekeep");

 if (fQuest < 1.4)
  {
   SetPlotFlag(oGund,FALSE);
   SetImmortal(oGund,FALSE);

   HireHench(oPC,oGund);
   AddJournalQuestEntry("j_candlekeep",5,oPC);
   AddJournalQuestEntry("j_gund",1,oPC);
   SendMessageToPC(oPC,"You have found the Harper Camp, and learned the next step to complete your quest.");
   GiveXPToCreature(oPC,nXP/10);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   SetLocalFloat(GetModule(),"MAINQUEST",1.4);
  }
}
