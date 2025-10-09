#include "x0_i0_henchman"

void main()
{
 object oPC=GetFirstPC();
 object oZar=GetObjectByTag("zarala001");
 int nScale=GetModuleXPScale()-1;
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oMoveB=GetObjectByTag("wp_tethtoril001");
 location lMoveA=GetLocation(GetObjectByTag("wp_zarala003"));
 location lMoveB=GetLocation(oMoveB);
 object oMod=GetModule();
 float fDist=GetDistanceBetween(OBJECT_SELF,oMoveB);
 object oUlrnt=GetObjectByTag("ulraunt001");

 if (nTalk < 1)
  {
   SetLocalInt(oZar,"X2_HENCH_STEALTH_MODE",0);
   AssignCommand(oZar,ClearAllActions());
   FireHenchman(oPC,oZar);
   SetPlotFlag(oZar,TRUE);

   SetModuleXPScale(nScale);
   SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");

   SetLocalInt(oMod,"ZARALA",FALSE);
   SetLocalFloat(oMod,"MAINQUEST",3.1);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   AddJournalQuestEntry("j_zefad",2,oPC);

   AssignCommand(oUlrnt,ActionMoveAwayFromObject(oPC,FALSE,15.0));
   DestroyObject(oUlrnt,10.0);
   DelayCommand(0.2,AssignCommand(oZar,ActionMoveToLocation(lMoveA)));
   DelayCommand(0.2,ActionMoveToLocation(lMoveB));
   ExecuteScript("s_quest001",OBJECT_SELF);
  }

 else if (nTalk==1)
  {
   if (fDist > 1.0)
    ActionMoveToObject(oMoveB);
  }
}
