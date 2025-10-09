#include "x2_inc_cutscenep"

int CUTN=1; //14

void main()
{
 object oPC=GetEnteringObject();
 object oSlave=GetObjectByTag("sharslave001");
 object oMaster=GetObjectByTag("specacolyte001");
 int nDoneA=GetLocalInt(OBJECT_SELF,"ENTRANCE");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_sharslave");
 object oCutpt=GetObjectByTag("wp_shrslvcutpt001");

 if (!GetIsPC(oPC))
  return;

 if (nJournal==3 || nJournal==4 || nJournal==6)
  {
   if (GetIsObjectValid(oSlave))
    DestroyObject(oSlave);
  }

 if (nDoneA==FALSE)
  {
   SetLocalInt(OBJECT_SELF,"ENTRANCE",TRUE);
   //Cutscene Setup
   CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
   CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
   CutSetActiveCutsceneForObject(oMaster,CUTN);
   CutSetActiveCutsceneForObject(oSlave,CUTN);
   CutSetCutsceneMode(0.0,oPC,TRUE,FALSE);
   CutStoreCameraFacing(0.0,oPC);
   CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,315.0,7.0,55.0,CAMERA_TRANSITION_TYPE_MEDIUM); //45.0,10.0,55.0

   //Cutscene
   CutActionMoveToObject(2.0,oPC,oCutpt,FALSE);
   CutPlayAnimation(0.0,oSlave,ANIMATION_LOOPING_TALK_PLEADING,3.5);
   CutSpeakString(0.0,oSlave,"Please! Don't kill me!");
   CutPlayAnimation(3.5,oMaster,ANIMATION_LOOPING_TALK_FORCEFUL,3.5);
   CutSpeakString(0.0,oMaster,"Shut up! Stop making so much noise!");
   CutBeginConversation(3.5,oMaster,oPC,"cl_sharslaver001");
   CutDisableCutscene(CUTN,0.0,0.0,RESTORE_TYPE_NONE);
  }

 if (nJournal==3 || nJournal==4 || nJournal==6)
  {
   DestroyObject(oSlave);
  }
}
