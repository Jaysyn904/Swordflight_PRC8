#include "x2_inc_cutscenep"
//#include "nw_i0_generic"

int CUTN=1; //7 SetLocalInt(oObject, "nCutsceneNumber", nCutNum);

void main()
{
 object oPC=GetLastUsedBy();
 int nDone=GetLocalInt(GetArea(OBJECT_SELF),"CUTDONE");
 location lJump=GetLocation(GetObjectByTag("wp_cultcutpt001"));
 object oGkz=GetObjectByTag("gunkruzelle001");
 object oCultistA=GetObjectByTag("cultist101");
 object oCultistB=GetObjectByTag("cultist102");
 object oCultistC=GetObjectByTag("cultist103");
 object oHran=GetObjectByTag("hrangarak001");
 int nAsc=GetAssociateType(oHran);

 if (nDone==TRUE)
  return;

 //Cutscene Setup
 AssignCommand(oPC,ClearAllActions());
 AssignCommand(oGkz,ClearAllActions());
 AssignCommand(oCultistA,ClearAllActions());
 AssignCommand(oCultistB,ClearAllActions());
 AssignCommand(oCultistC,ClearAllActions());
 CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
 CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
 CutSetActiveCutsceneForObject(oGkz,CUTN);
 CutSetActiveCutsceneForObject(oCultistA,CUTN);
 CutSetActiveCutsceneForObject(oCultistB,CUTN);
 CutSetActiveCutsceneForObject(oCultistC,CUTN);
 CutSetCutsceneMode(0.0,oPC,TRUE,TRUE);
 CutStoreCameraFacing(0.0,oPC);
 CutSetLocation(0.0,oPC);
 CutBlackScreen(0.0,oPC);
 CutJumpToLocation(0.0,oPC,lJump);
 CutSetCamera(0.5,oPC,CAMERA_MODE_TOP_DOWN,180.0,8.0,89.0,CAMERA_TRANSITION_TYPE_FAST);  //180.0,5.0,70.0

 //Cutscene
 CutFadeFromBlack(0.0,oPC,FADE_SPEED_MEDIUM);
 CutSpeakString(4.0,oCultistA,"We are almost ready. Soon we shall make the necessary sacrifice on the seal.");
 CutSpeakString(5.0,oCultistB,"Yes! Then our great teacher will finally be freed.");
 CutSpeakString(5.0,oCultistC,"I can hardly wait.");
 CutSpeakString(5.0,oGkz,"You are all fools! When you release whatever this seal contains its first action will most likely be to kill you all.");
 CutPlayAnimation(5.0,oCultistA,ANIMATION_LOOPING_TALK_FORCEFUL,4.0);
 CutSpeakString(0.0,oCultistA,"Silence! You know nothing! Soon our teacher will be freed, and our liberation will follow soon after.");

 //End
 CutDisableCutscene(CUTN,5.5,0.0,RESTORE_TYPE_NORMAL);
 DelayCommand(30.0,SetIsTemporaryEnemy(oPC,oCultistA));
 DelayCommand(30.0,SetIsTemporaryEnemy(oPC,oCultistB));
 DelayCommand(30.0,SetIsTemporaryEnemy(oPC,oCultistC));

 if (nAsc==ASSOCIATE_TYPE_HENCHMAN)
  {
   DelayCommand(32.0,AssignCommand(oHran,SpeakString("We find princess! We must free her before cultists do ritual.")));
  }

 SetLocalInt(GetArea(OBJECT_SELF),"CUTDONE",TRUE);
}
