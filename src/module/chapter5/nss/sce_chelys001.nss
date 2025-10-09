#include "s_library002"

void main()
{
 object oSelf=OBJECT_SELF;
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 int nHench=GetLocalInt(oMod,"HENCHMAN3");
 float fQuest=GetLocalFloat(oMod,"MAINQUEST");
 int nXP=GetJournalQuestExperience("j_candlekeep");


 if (nHench < 1)
  {
   SetPlotFlag(oSelf,FALSE);
   SetImmortal(oSelf,FALSE);

   HireHench(oPC);
   DelayCommand(1.25,ExecuteScript("sca_henchset001",oSelf));
   SetLocalInt(oMod,"HENCHMAN3",1);
   SetLocalFloat(oMod,"MAINQUEST",fQuest+0.1);
   AddJournalQuestEntry("j_candlekeep",9,oPC);
   GiveXPToCreature(oPC,nXP/6);
  }
}
