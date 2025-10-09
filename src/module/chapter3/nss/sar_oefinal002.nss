#include "x2_inc_cutscenep"

int CUTN=1; //7

void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC) && GetTag(oPC)=="krakach002")
  {
   SetImmortal(oPC,FALSE);
   SetPlotFlag(oPC,FALSE);
   DestroyObject(oPC,0.1);
  }

 if (GetIsPC(oPC) && nDone==FALSE)
  {
   //General
   AddJournalQuestEntry("j_book",12,oPC);
   SendMessageToPC(oPC,"You have escaped the dragon.");
   GiveXPToCreature(oPC,500);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   //Cutscene Setup
   CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
   CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
   CutSetCutsceneMode(0.0,oPC,TRUE,FALSE,TRUE,FALSE);
   CutStoreCameraFacing(0.0,oPC);
   CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,150.0,5.0,20.0,CAMERA_TRANSITION_TYPE_SNAP);

   //Cutscene
   CutSpeakString(1.5,oPC,"You rush into the cave to escape the dragon.");
   CutBeginConversation(3.0,oPC,oPC,"c_final001");

   //End
   CutDisableCutscene(CUTN,1.5,0.0,RESTORE_TYPE_NONE);
   SetLocalInt(OBJECT_SELF,"CUTDONE",1);
  }
}
