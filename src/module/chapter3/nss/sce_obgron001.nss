#include "s_library002"

void main()
{
 object oPC=GetFirstPC();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ogredungeon");
 object oSelf=OBJECT_SELF;
 object oTrig=GetNearestObjectByTag("tg_krzbspeak001");
 int nScale=GetModuleXPScale()-2;
 object oMod=GetModule();
 int nXP=GetJournalQuestExperience("j_ogredungeon");


 if (nQuest <= 3)
  {
   SetPlotFlag(oSelf,FALSE);
   SetImmortal(oSelf,FALSE);
   HireHench(oPC);
   AddJournalQuestEntry("j_ogredungeon",4,oPC);
   SetLocalString(oTrig,"MYSPEAKER","X");
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }

 else if (nQuest==6)
  {
   ClearAllActions();
   FireHenchman(oPC);
   SetPlotFlag(OBJECT_SELF,TRUE);
   SetModuleXPScale(nScale);
   SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
   AddJournalQuestEntry("j_ogredungeon",7,oPC);
  }
}
