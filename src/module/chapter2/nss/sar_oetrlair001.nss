#include "x2_inc_cutscenep"
//#include "nw_i0_generic"

int CUTNUM=1; //9

void main()
{
 object oPC=GetEnteringObject();
 object oCutpt=GetObjectByTag("wp_runelair001");
 object oDraco=GetObjectByTag("runedraco001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");


 if (GetIsPC(oPC) && nDone==FALSE)
  {
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   //Cutscene Setup
   CutSetActiveCutscene(CUTNUM,CUT_DELAY_TYPE_CUMULATIVE);
   CutSetActiveCutsceneForObject(oPC,CUTNUM,TRUE);
   CutSetActiveCutsceneForObject(oDraco,CUTNUM);
   CutSetCutsceneMode(0.0,oPC,TRUE,FALSE,TRUE,TRUE);
   CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,90.0,10.0,55.0,CAMERA_TRANSITION_TYPE_FAST);

   //Cutscene
   CutSetCamera(1.0,oPC,CAMERA_MODE_TOP_DOWN,180.0,10.0,55.0,CAMERA_TRANSITION_TYPE_VERY_SLOW);
   CutActionMoveToObject(4.0,oPC,oCutpt,FALSE);
   CutBeginConversation(3.0,oDraco,oPC,"cl_twistrune001");
   CutDisableCutscene(CUTNUM,0.0,0.0,RESTORE_TYPE_NONE);
  }
}
