#include "x0_i0_henchman"
#include "prc_inc_util"

void main()
{
 object oPC=GetFirstPC();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nScale=GetModuleXPScale()-2;
 object oQrd=GetObjectByTag("quord001");
 int nXPA=GetJournalQuestExperience("j_pirate");
 int nXPB=GetJournalQuestExperience("j_pirateB");
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 object oZar=GetObjectByTag("zarala001");
 object oKrak=GetObjectByTag("krakach001");


 if (nTalk==1)
  AddJournalQuestEntry("j_pirate",2,oPC);

 if (nTalk==2)
  {
   AssignCommand(oQrd,ClearAllActions());
   FireHenchman(oPC,oQrd);
   SetPlotFlag(oQrd,TRUE);
   SetModuleXPScale(nScale);
   SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
   SetLocalInt(oQrd,"PCTALK",1);
   GiveXPToCreature(oPC,nXPA);
   SetLocalInt(OBJECT_SELF,"PCTALK",3);
   AddJournalQuestEntry("j_pirate",9,oPC);
  }

 if (fQuest==1.1)
  {
   SendMessageToPC(oPC,"You have assisted the initial assault on the pirates and contributed to its victorious result.");
   GiveXPToCreature(oPC,nXPB/4);
   SetLocalFloat(GetModule(),"MAINQUEST",1.2);
   SetLocalInt(OBJECT_SELF,"PCTALK",6);
  }

 /*if (fQuest==3.1)
  {
   AddJournalQuestEntry("j_book",10,oPC);
   SetCalendar(GetCalendarYear(),GetCalendarMonth(),GetCalendarDay()+16);
   PRCForceRest(oPC);
   PRCForceRest(GetObjectByTag("zarala001"));
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_valkpt005")));
   SetLocalFloat(GetModule(),"MAINQUEST",3.2);
   FadeFromBlack(oPC,FADE_SPEED_SLOW);
  }*/

 if (fQuest==3.3)
  {
   SetImmortal(oZar,TRUE);
   SetIsTemporaryEnemy(oPC,oKrak);
   SetIsTemporaryEnemy(oKrak);
   SetIsTemporaryEnemy(GetNearestObjectByTag("quord004"),oKrak);
   SetIsTemporaryEnemy(GetNearestObjectByTag("valksailor001",OBJECT_SELF,1),oKrak);
   SetIsTemporaryEnemy(GetNearestObjectByTag("valksailor002"),oKrak);
   SetIsTemporaryEnemy(GetNearestObjectByTag("valksailor003"),oKrak);
   SetIsTemporaryEnemy(GetNearestObjectByTag("valksailor001",OBJECT_SELF,2),oKrak);
   SetIsTemporaryEnemy(GetNearestObjectByTag("valksailor001",OBJECT_SELF,3),oKrak);
   SetIsTemporaryEnemy(GetNearestObjectByTag("valksailor001",OBJECT_SELF,4),oKrak);
   SetIsTemporaryEnemy(GetNearestObjectByTag("valksailor001",OBJECT_SELF,5),oKrak);
   AssignCommand(GetNearestObjectByTag("quord004"),DetermineCombatRound());
   AssignCommand(GetNearestObjectByTag("valksailor001",OBJECT_SELF,1),DetermineCombatRound());
   AssignCommand(GetNearestObjectByTag("valksailor002"),DetermineCombatRound());
   AssignCommand(GetNearestObjectByTag("valksailor003"),DetermineCombatRound());
   AssignCommand(GetNearestObjectByTag("valksailor001",OBJECT_SELF,2),DetermineCombatRound());
   AssignCommand(GetNearestObjectByTag("valksailor001",OBJECT_SELF,3),DetermineCombatRound());
   AssignCommand(GetNearestObjectByTag("valksailor001",OBJECT_SELF,4),DetermineCombatRound());
   AssignCommand(GetNearestObjectByTag("valksailor001",OBJECT_SELF,5),DetermineCombatRound());
   AssignCommand(oKrak,DetermineCombatRound());
   DetermineCombatRound();
   SetLocalInt(oKrak,"COMBAT",TRUE);
   ExecuteScript("sk_udkrak002",oKrak);
  }

 /*if (fQuest==1.5 && nTalk < 7)
  {
   object oOchA=GetObjectByTag("ochiram001");
   object oOchB=GetObjectByTag("ochiram002");

   AddJournalQuestEntry("j_pirateB",10,oPC);
   SendMessageToPC(oPC,"With your help, a second band of pirates has been eliminated.");
   GiveXPToCreature(oPC,nXPB);
   SetLocalInt(OBJECT_SELF,"PCTALK",7);
   SetLocalInt(oOchA,"PCTALK",5);
   SetLocalInt(oOchB,"PCTALK",3);
  }*/
}
