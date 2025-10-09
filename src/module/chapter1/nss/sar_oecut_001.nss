//Start Master's Chamber Cutscene

#include "x2_inc_cutscenep"

int CUTNUM=1; //3

void main()
{
 object oPC=GetEnteringObject();
 object oZar=GetObjectByTag("zarala001");
 object oMal=GetObjectByTag("malathar001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 location lPointA=GetLocation(GetObjectByTag("ruincutway001"));
 location lPointB=GetLocation(GetObjectByTag("ruincutway002"));
 location lPointC=GetLocation(GetObjectByTag("ruincutway003"));
 location lPointD=GetLocation(GetObjectByTag("ruincutway004"));
 location lPointE=GetLocation(GetObjectByTag("ruincutway005"));
 location lPointF=GetLocation(GetObjectByTag("ruincutway006"));
 location lCoffin=GetLocation(GetObjectByTag("ruincoffin501"));
 location lMalpt=GetLocation(GetObjectByTag("malatharpt001"));
 location lAssociate=GetLocation(GetObjectByTag("associatecutpt001"));
 //float fConvA=CutGetConvDuration("cl_cutconv01");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN || GetIsDead(oZar))
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("ruindoormark013")));
   DelayCommand(3.0,FloatingTextStringOnCreature("You must have Zarala with you when you enter the Master's Chamber.",oPC));
  }

 else
  {
   //Cutscene Setup
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   SetLocalInt(GetModule(),"ZARALA",0);
   SetLocalInt(GetModule(),"ZARPLOT",4);
   SetPlotFlag(oZar,TRUE);
   RemoveHenchman(oPC,oZar);

   CutSetActiveCutscene(CUTNUM,CUT_DELAY_TYPE_CUMULATIVE);
   //CutDisableAbort(CUTNUM);
   CutSetActiveCutsceneForObject(oPC,CUTNUM,TRUE);
   CutSetActiveCutsceneForObject(oZar,CUTNUM);
   CutSetActiveCutsceneForObject(oMal,CUTNUM);
   CutSetCutsceneMode(0.0,oPC,TRUE,FALSE,TRUE,FALSE);
   CutStoreCameraFacing(0.0,oPC);
   CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,155.0,10.0,60.0,CAMERA_TRANSITION_TYPE_MEDIUM);

   //Cutscene, Part One
   CutJumpAssociateToLocation(0.0,oPC,lAssociate);
   CutActionMoveToLocation(0.5,oPC,lPointA,FALSE);
   CutActionMoveToLocation(0.5,oZar,lPointB,FALSE);
   CutSpeakString(6.0,oPC,"We need to be on guard, Zarala. We don't know what we'll find here.");
   CutActionMoveToLocation(3.0,oPC,lPointC,FALSE);
   CutActionMoveToLocation(0.0,oZar,lPointD,FALSE);
   CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,90.0,20.0,70.0,CAMERA_TRANSITION_TYPE_SLOW);
   CutActionMoveToLocation(15.0,oPC,lPointE,FALSE);
   CutActionMoveToLocation(0.0,oZar,lPointF,FALSE);
   CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,90.0,10.0,60.0,CAMERA_TRANSITION_TYPE_MEDIUM);
   CutSetFacingPoint(9.0,oZar,"ruincoffin501");
   CutBeginConversation(1.0,oZar,oPC,"cl_cutconv01");
   //CutRestoreCameraFacing(0.0,oPC);
   CutDisableCutscene(CUTNUM,0.0,0.0,RESTORE_TYPE_NONE);
  }

}
