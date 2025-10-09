#include "x2_inc_cutscenep"

int CUTN=1; //2

void main()
{
 object oPC=GetLastOpenedBy();
 int nDone=GetLocalInt(GetArea(OBJECT_SELF),"CUTDONE");
 object oCapt=GetObjectByTag("yuanti010");
 object oCmdr=GetObjectByTag("ytpirate107");
 object oJump=GetObjectByTag("wp_piratecut201");
 object oMove=GetObjectByTag("wp_piratecut202");
 location lJump=GetLocation(oJump);
 location lMove=GetLocation(oMove);

 if (!GetIsPC(oPC))
  return;

 if (nDone > 0)
  return;

 //Cutscene Setup
 CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
 CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
 CutSetActiveCutsceneForObject(oCapt,CUTN);
 CutSetActiveCutsceneForObject(oCmdr,CUTN);
 CutSetCutsceneMode(0.0,oPC,TRUE,TRUE);
 CutStoreCameraFacing(0.0,oPC);
 CutSetLocation(0.0,oPC);
 CutBlackScreen(0.0,oPC);
 CutJumpToLocation(0.0,oPC,lJump);
 CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,133.0,5.0,70.0,CAMERA_TRANSITION_TYPE_FAST); //128.0
 CutFadeFromBlack(0.0,oPC,FADE_SPEED_MEDIUM);

 //Cutscene
 CutPlayAnimation(6.0,oCapt,ANIMATION_LOOPING_TALK_PLEADING,6.0);
 CutSpeakString(0.0,oCapt,"I'm being assailed by pirate hunters. You need to start sending reinforcements through at once.");
 CutSpeakString(6.0,oCmdr,"This is not possible. Our operations in Zazesspur will soon reach a critical stage.");
 CutSpeakString(5.0,oCmdr,"Also, that irritating Chultan archer has been searching for us and will need to be dealt with.");
 CutSpeakString(6.0,oCmdr,"We cannot afford to waste resources rescuing you from your incompetence.");
 CutSpeakString(4.0,oCapt,"But...");
 CutSpeakString(2.0,oCmdr,"You will need to secure your position with the forces you have. If that is too difficult for you, you deserve the consequences.");
 CutActionMoveToLocation(6.0,oCmdr,lMove,FALSE);
 CutApplyEffectAtLocation(3.0,oPC,DURATION_TYPE_INSTANT,VFX_FNF_SUMMON_MONSTER_1,lMove);
 CutDestroyObject(0.0,oCmdr);

 //End
 CutDisableCutscene(CUTN,3.0,0.0,RESTORE_TYPE_NORMAL);
 DelayCommand(41.01,ExecuteScript("s_cutscene002",OBJECT_SELF));
 SetLocalInt(GetArea(OBJECT_SELF),"CUTDONE",1);
}
