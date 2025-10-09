#include "x2_inc_cutscenep"

int CUTN=1; //12

void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"CUTDONE");
 object oUlaz=GetObjectByTag("ulaz002");
 object oMove=GetObjectByTag("wp_gobport003");

 if (!GetIsPC(oPC))
  return;

 if (nDone==FALSE)
  {
   //Setup
   AssignCommand(oPC,ClearAllActions());
   AssignCommand(oUlaz,ClearAllActions());
   CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
   CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
   CutSetActiveCutsceneForObject(oUlaz,CUTN);
   CutSetCutsceneMode(0.0,oPC,TRUE,FALSE);
   CutStoreCameraFacing(0.0,oPC);
   CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,0.0,8.0,70.0,CAMERA_TRANSITION_TYPE_FAST);

   //Cutscene
   CutSpeakString(4.0,oUlaz,"You are persistent.");
   CutSpeakString(3.0,oUlaz,"Not that it will help you. You are still too late to prevent my escape.");
   CutSpeakString(5.0,oUlaz,"Nor will you find anything of value here. I long since plundered this place of its magical treasures, inlcuding the recall stones that make it impossible that I should be finally defeated.");
   CutSpeakString(7.0,oUlaz,"But though they no longer have anything to guard, you will still not find this place completely free of guardians. Hehehe.");
   CutActionMoveToObject(6.0,oUlaz,oMove,TRUE);
   CutDestroyObject(5.5,oUlaz);

   //End
   CutDisableCutscene(CUTN,0.5,0.0,RESTORE_TYPE_NONE);
   SetLocalInt(OBJECT_SELF,"CUTDONE",TRUE);
  }
}
