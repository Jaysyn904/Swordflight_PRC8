#include "s_library002"

void main()
{
 object oSelf=OBJECT_SELF;
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 float fQuest=GetLocalFloat(oMod,"MAINQUEST");
 int nXP=GetJournalQuestExperience("j_calimreturn");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nScale=GetModuleXPScale()-1;
 object oHpot=GetItemPossessedBy(oSelf,"NW_IT_MPOTION012");
 object oCpot=GetItemPossessedBy(oSelf,"curesevpot001");

 if (fQuest < 3.5)
  {
   SetPlotFlag(oSelf,FALSE);
   SetImmortal(oSelf,FALSE);

   HireHench(oPC);
   DelayCommand(1.25,ExecuteScript("sca_henchset001",oSelf));
   AddJournalQuestEntry("j_calimreturn",3,oPC);
   GiveXPToCreature(oPC,nXP/6);
   SetLocalFloat(oMod,"MAINQUEST",3.5);
   SetItemStackSize(oHpot,10);
   SetItemStackSize(oCpot,10);
  }

 else if (fQuest==3.6)
  {
   SetLocalInt(OBJECT_SELF,"X2_HENCH_STEALTH_MODE",0);
   ClearAllActions();
   FireHenchman(oPC);
   SetPlotFlag(OBJECT_SELF,TRUE);

   SetModuleXPScale(nScale);
   SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");

   SetLocalFloat(oMod,"MAINQUEST",3.7);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }
}
