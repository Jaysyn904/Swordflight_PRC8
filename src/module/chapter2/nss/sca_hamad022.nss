//#include "nw_i0_generic"
#include "x2_inc_cutscenep"

int CUTN=1; //13

void main()
{
 object oPC=GetFirstPC();
 int nXP=GetJournalQuestExperience("j_zefsword");
 location lJump=GetLocation(GetObjectByTag("wp_valkdock001"));
 object oZar=GetObjectByTag("zarala001");
 object oHamad=GetObjectByTag("hamad001");
 object oTor=GetObjectByTag("toradak002");
 object oElcd=GetObjectByTag("elcalden002");
 object oKeb=GetObjectByTag("kebur002");
 object oNaf=GetObjectByTag("nafzaren002");
 object oGem=GetObjectByTag("gemarak001");
 location lSpwnA=GetLocation(GetObjectByTag("wp_finalcut004"));
 location lSpwnB=GetLocation(GetObjectByTag("wp_finalcut005"));
 location lMoveA=GetLocation(GetObjectByTag("wp_finalcut002"));
 location lMoveB=GetLocation(GetObjectByTag("wp_finalcut003"));
 object oZarcopy=GetObjectByTag("zarala003");
 object oChest=GetObjectByTag("pl_yourchest001");
 location lChest=GetLocation(GetObjectByTag("wp_yourchest001"));
 //location lJumpB=GetLocation(GetObjectByTag("wp_zarpt001"));
 //location lJumpC=GetLocation(GetObjectByTag("wp_finalcut001"));

 SetLocalInt(GetModule(),"MAINQUEST",6);
 SetLocalInt(oZar,"PCTALK",1);
 SetPlotFlag(oZar,TRUE);
 SetPlotFlag(oHamad,FALSE);
 SetImmortal(oHamad,FALSE);
 SetPlotFlag(oTor,FALSE);
 SetImmortal(oTor,FALSE);
 SetPlotFlag(oElcd,FALSE);
 SetImmortal(oElcd,FALSE);
 SetPlotFlag(oKeb,FALSE);
 SetImmortal(oKeb,FALSE);
 SetPlotFlag(oNaf,FALSE);
 SetImmortal(oNaf,FALSE);

 //Cutscene Setup
 AssignCommand(oPC,ClearAllActions());
 CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
 CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
 CutSetCutsceneMode(0.0,oPC,TRUE,TRUE,TRUE,VANISH);
 object oHero=CutCreatePCCopy(oPC,lSpwnA,"herocopy001");
 CutSetActiveCutsceneForObject(oZarcopy,CUTN);
 CutSetActiveCutsceneForObject(oHamad,CUTN);
 CutSetActiveCutsceneForObject(oGem,CUTN);
 CutStoreCameraFacing(0.0,oPC);
 CutJumpToLocation(0.0,oZarcopy,lSpwnB);
 CutBlackScreen(0.0,oPC);
 //CutJumpToLocation(0.0,oPC,lJumpC);
 CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,90.0,13.0,1.0,CAMERA_TRANSITION_TYPE_SNAP);

 //Cutscene
 CutSetMusic(1.0,oPC,TRACK_BATTLE_ARIBETH);
 CutFadeFromBlack(4.5,oPC,FADE_SPEED_MEDIUM);
 CutAdjustReputation(0.5,oGem,oHamad,-100);
 CutActionAttack(0.0,oHamad,oGem);
 CutSpeakString(3.0,oHero,"Quick, Zarala. We need to run.");
 CutActionMoveToLocation(2.0,oZarcopy,lMoveA,TRUE);
 CutActionMoveToLocation(0.0,oHero,lMoveA,TRUE);
 CutActionMoveToLocation(0.0,oZarcopy,lMoveB,TRUE);
 CutActionMoveToLocation(0.0,oHero,lMoveB,TRUE);
 CutSetCamera(31.0,oPC,CAMERA_MODE_TOP_DOWN,90.0,8.0,1.0,CAMERA_TRANSITION_TYPE_SLOW);
 CutDisableCutscene(CUTN,18.0,0.0,RESTORE_TYPE_NONE);

 DelayCommand(60.0,AssignCommand(oPC,JumpToLocation(lJump)));
 DelayCommand(60.0,AddJournalQuestEntry("j_zefsword",6,oPC));
 DelayCommand(60.0,AddJournalQuestEntry("j_calescape",1,oPC));
 DelayCommand(60.0,GiveXPToCreature(oPC,nXP/2));
}
