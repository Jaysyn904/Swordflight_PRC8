#include "s_library002"

void main()
{
 object oPC=GetFirstPC();//GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 object oMod=GetModule();
 //int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nLevel=GetHitDice(oPC);
 int nXPA=500/nLevel;
 object oArea=GetArea(oPC);
 float fQuest=GetLocalFloat(oMod,"MAINQUEST");
 object oTeth=GetObjectByTag("tethtoril001");
 object oSmith=GetObjectByTag("candlesmith001");
 object oWatch=GetObjectByTag("watcher110");
 object oDoorA=GetObjectByTag("dr_candlekeep010");
 object oDoorB=GetObjectByTag("dr_candlekeep018");
 object oMoveA=GetObjectByTag("wp_zarala003");
 object oMoveB=GetObjectByTag("wp_zarala004");
 location lMoveA=GetLocation(oMoveA);
 location lMoveB=GetLocation(oMoveB);
 location lMoveC=GetLocation(GetObjectByTag("wp_tethtoril002"));
 float fDist=GetDistanceBetween(OBJECT_SELF,oMoveA);

 if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_recapA") < 2)
  {
   SetPlotFlag(oSelf,FALSE);
   SetImmortal(oSelf,FALSE);
   HireHench(oPC);
   //SetLocalInt(oMod,"ZARALA",TRUE);
   AddJournalQuestEntry("j_recapA",2,oPC);
   AddJournalQuestEntry("j_recapB",2,oPC);
   DelayCommand(1.25,ExecuteScript("sca_henchset003",oSelf));
   SendMessageToPC(oPC,"You have rejoined Zarala and are now ready to continue your quest.");
   GiveXPToCreature(oPC,nXPA);
   DelayCommand(0.75,OpenInventory(oSelf,oPC));
  }

 else if (fQuest==3.1)
  {
   if (fDist > 1.0)
    ActionMoveToObject(oMoveA);
  }

 else if (fQuest==3.2)
  {
   ClearAllActions();
   AssignCommand(oTeth,ClearAllActions());
   ActionMoveToObject(oDoorA);
   AssignCommand(oTeth,ActionMoveToObject(oDoorA));
   DelayCommand(7.5,ClearAllActions());
   DelayCommand(7.5,AssignCommand(oTeth,ClearAllActions()));
   DelayCommand(8.0,JumpToLocation(lMoveB));
   DelayCommand(8.0,AssignCommand(oTeth,JumpToLocation(lMoveC)));
   AddJournalQuestEntry("j_zefad",3,oPC);
   SetLocked(oDoorB,FALSE);
   SetLocalInt(oTeth,"PCTALK",2);
   SetLocalInt(oWatch,"PCTALK",1);
   SetLocalInt(oSmith,"PCTALK",1);
   SetLocalFloat(oMod,"MAINQUEST",3.3);
   SetMapPinEnabled(oMoveB,1);
  }

 //WalkWayPoints();
}
