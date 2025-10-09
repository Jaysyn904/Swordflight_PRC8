#include "x2_inc_cutscenep"

int CUTN=1; //6

void main()
{
 object oPC=GetEnteringObject();
 object oZar=GetObjectByTag("zarala001");
 object oKrak=GetObjectByTag("krakach002");
 int nDone=GetLocalInt(OBJECT_SELF,"CUTDONE");
 location lKrak=GetLocation(GetObjectByTag("wp_krak001"));
 effect ePush=EffectKnockdown();
 effect eLand=EffectDisappearAppear(lKrak);

 if (!GetIsPC(oPC))
  return;

 if (nDone > 0)
  return;

 //General Setup
 SetImmortal(oZar,FALSE);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePush,oZar,9.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePush,oPC,8.0);

 //Cutscene Setup
 CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
 CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
 CutSetActiveCutsceneForObject(oKrak,CUTN);
 CutSetCutsceneMode(0.0,oPC,TRUE,FALSE,TRUE,FALSE);
 CutStoreCameraFacing(0.0,oPC);
 CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,150.0,19.0,20.0,CAMERA_TRANSITION_TYPE_SNAP); //150.0,20.0,2.0

 //Cutscene
 //CutApplyEffectToObject2(0.5,DURATION_TYPE_TEMPORARY,ePush,oPC,5.0);
 CutSpeakString(2.5,oPC,"Ungh. What happened?");
 CutSpeakString(3.0,oPC,"The ship got hit by that blast...it's run aground here?");
 CutApplyEffectToObject2(2.0,DURATION_TYPE_TEMPORARY,eLand,oKrak,3.5);
 CutActionStartConversation(4.0,oKrak,oPC,"cl_krakach001");

 //End
 CutDisableCutscene(CUTN,3.5,0.0,RESTORE_TYPE_NONE);
 SetLocalInt(OBJECT_SELF,"CUTDONE",1);
}
