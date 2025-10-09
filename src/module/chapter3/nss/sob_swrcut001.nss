#include "x2_inc_cutscenep"

int CUTN=1; //4

void main()
{
 object oPC=GetLastOpenedBy();
 object oHag=GetObjectByTag("hag101");
 object oOgh=GetObjectByTag("otyugh101");
 int nDone=GetLocalInt(GetArea(OBJECT_SELF),"CUTDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone > 0)
  return;

 //Cutscene Setup
  CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
  CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
  CutSetActiveCutsceneForObject(oHag,CUTN);
  CutSetActiveCutsceneForObject(oOgh,CUTN);
  CutSetCutsceneMode(0.0,oPC,TRUE,FALSE,TRUE,TRUE);
  CutStoreCameraFacing(0.0,oPC);
  CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,15.0,24.0,80.0,CAMERA_TRANSITION_TYPE_MEDIUM);

 //Cutscene
 CutPlayAnimation(6.0,oHag,ANIMATION_LOOPING_TALK_PLEADING,6.0);
 CutSpeakString(0.0,oHag,"Come on, drink your brew. No garbage for you unless you finish all of it. It will make you fast and strong.");
 CutSpeakString(6.0,oOgh,"*Gurgle*");
 CutSetFacingPoint(2.0,oHag,"wp_swrcut001");
 CutSpeakString(2.0,oHag,"It seems we have visitors. We must give them a proper welcome.");

 //End
 CutDisableCutscene(CUTN,3.0,0.0,RESTORE_TYPE_NONE);
 DelayCommand(19.01,ExecuteScript("s_cutscene004",OBJECT_SELF));
 SetLocalInt(GetArea(OBJECT_SELF),"CUTDONE",1);
}
