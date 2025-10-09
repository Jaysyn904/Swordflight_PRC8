#include "x2_inc_cutscenep"
//#include "nw_i0_generic"

int CUTNUM=1; //1

void main()
{
 object oPC=GetEnteringObject();
 location lPC=GetLocation(oPC);
 object oGad=GetObjectByTag("gaduish001");
 object oOrc=GetObjectByTag("orc003");
 object oKob=GetObjectByTag("kobold002");
 object oGobA=GetObjectByTag("goblin002");
 object oGobB=GetObjectByTag("goblin003");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 string sEntrance=GetTag(GetNearestObjectToLocation(OBJECT_TYPE_WAYPOINT,lPC));
 object oCutpt;
 float fcam;

 if (sEntrance=="entrancept001")
  {
   oCutpt=GetObjectByTag("stablept001");
   fcam=0.0;
  }

 else
  {
   oCutpt=GetObjectByTag("stablept002");
   fcam=180.0;
  }

 if (GetIsPC(oPC) && nDone==FALSE)
  {
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   //Cutscene Setup
   CutSetActiveCutscene(CUTNUM,CUT_DELAY_TYPE_CUMULATIVE);
   CutSetActiveCutsceneForObject(oPC,CUTNUM,TRUE);
   CutSetActiveCutsceneForObject(oGad,CUTNUM);
   CutSetActiveCutsceneForObject(oOrc,CUTNUM);
   CutSetActiveCutsceneForObject(oKob,CUTNUM);
   CutSetActiveCutsceneForObject(oGobA,CUTNUM);
   CutSetActiveCutsceneForObject(oGobB,CUTNUM);
   CutSetCutsceneMode(0.0,oPC,TRUE,FALSE,TRUE,FALSE);
   CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,fcam,10.0,55.0,CAMERA_TRANSITION_TYPE_SLOW);

   //Cutscene
   CutActionMoveToObject(2.0,oPC,oCutpt,FALSE);
   CutBeginConversation(2.0,oGad,oPC,"cl_gaduish01");
   CutDisableCutscene(CUTNUM,0.0,0.0,RESTORE_TYPE_NONE);
  }
   /*
   CutSpeakString(3.0,oGad,"I told you to bring my horses here. Where are they?");
   CutSpeakString(2.0,oOrc,"We hungry. We eat horses!");
   CutSpeakString(2.0,oGad,"What? Those horses were valuable property! This sort of behavior is unacceptable. You will have to be severely punished.");
   CutSpeakString(3.0,oOrc,"We not care what 'ceptable! We no take punishments no more! No be slaves no more!");
   CutSpeakString(2.0,oGad,"Don't be a fool! Your status as slaves is the only reason creatures like you have been kept alive. If you run off, the guard will hunt you down and kill you.");
   CutSpeakString(2.0,oOrc,"No! We fight them!");
   CutPlayAnimation(0.0,oOrc,ANIMATION_FIREFORGET_VICTORY1,3.0);
   CutSpeakString(2.0,oGobA,"We kill anyone who gets in our way.");
   CutPlayAnimation(0.0,oGobA,ANIMATION_FIREFORGET_VICTORY1,3.0);
   CutSpeakString(2.0,oGobB,"Kill everyone!");
   CutPlayAnimation(0.0,oGobB,ANIMATION_FIREFORGET_VICTORY1,3.0);
   CutSpeakString(2.0,oKob,"We raze city! Kill all and take much plunder!");
   CutPlayAnimation(0.0,oKob,ANIMATION_FIREFORGET_VICTORY1,3.0);
   CutSpeakString(2.0,oGad,"You are no match for an entire city! You must stop this foolishness at once and obey me, or else you will all end up dead.");
   CutSpeakString(2.0,oOrc,"No obey! We kill you first!");
   CutPlayAnimation(0.0,oOrc,ANIMATION_LOOPING_TALK_FORCEFUL,6.0);
   CutSpeakString(2.0,oGobA,"Yes! Kill cruel slavemaster, then whole city.");
   CutPlayAnimation(0.0,oOrc,ANIMATION_FIREFORGET_VICTORY2,3.0);
   CutSpeakString(2.0,oGobB,"Die! Die!");
   CutPlayAnimation(0.0,oOrc,ANIMATION_FIREFORGET_VICTORY2,3.0);
   CutAdjustReputation(2.0,oGad,oOrc,-100);
   CutAdjustReputation(0.0,oPC,oOrc,-100);

   CutDisableCutscene(CUTNUM,1.5,0.0,RESTORE_TYPE_NONE);

   AssignCommand(oGad,DetermineCombatRound());
   AssignCommand(oOrc,DetermineCombatRound());
   AssignCommand(oGobA,DetermineCombatRound());
   AssignCommand(oGobB,DetermineCombatRound());
   AssignCommand(oKob,DetermineCombatRound());
  }*/
}
