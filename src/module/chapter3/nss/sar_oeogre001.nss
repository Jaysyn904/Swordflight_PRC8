#include "x2_inc_cutscenep"

int CUTN=1; //5(1)

void main()
{
 object oPC=GetEnteringObject();
 location lSpawnA=GetLocation(GetObjectByTag("wp_ogredrop003"));
 location lSpawnB=GetLocation(GetObjectByTag("wp_ogredrop004"));
 location lSpawnC=GetLocation(GetObjectByTag("wp_ogredrop005"));
 location lSpawnD=GetLocation(GetObjectByTag("wp_ogredrop006"));
 location lSpawnE=GetLocation(GetObjectByTag("wp_ogredrop007"));
 location lSpawnF=GetLocation(GetObjectByTag("wp_ogredrop008"));
 location lSpawnG=GetLocation(GetObjectByTag("wp_ogredrop009"));
 location lSpawnH=GetLocation(GetObjectByTag("wp_ogredrop010"));
 object oGhostA=GetObjectByTag("orcghost101");
 object oGhostB=GetObjectByTag("orcghost102");
 object oGhostC=GetObjectByTag("orcghost103");
 object oGhostD=GetObjectByTag("orcghost104");
 object oGhostE=GetObjectByTag("orcghost105");
 int nDone=GetLocalInt(OBJECT_SELF,"CUTDONE");
 object oMove=GetObjectByTag("wp_ogrecut001");
 object oObg=GetObjectByTag("obgron002");
 object oKor=GetObjectByTag("korzob002");

 if (!GetIsPC(oPC))
  return;

 if (nDone > 0)
  return;

 CreateObject(OBJECT_TYPE_PLACEABLE,"sparkpurple001",lSpawnA,FALSE,"sparkpurple203");
 CreateObject(OBJECT_TYPE_PLACEABLE,"sparkpurple001",lSpawnB,FALSE,"sparkpurple204");
 CreateObject(OBJECT_TYPE_PLACEABLE,"sparkpurple001",lSpawnC,FALSE,"sparkpurple205");
 CreateObject(OBJECT_TYPE_PLACEABLE,"sparkpurple001",lSpawnD,FALSE,"sparkpurple206");
 CreateObject(OBJECT_TYPE_PLACEABLE,"sparkpurple001",lSpawnE,FALSE,"sparkpurple207");
 CreateObject(OBJECT_TYPE_PLACEABLE,"sparkpurple001",lSpawnF,FALSE,"sparkpurple208");
 CreateObject(OBJECT_TYPE_PLACEABLE,"sparkpurple001",lSpawnG,FALSE,"sparkpurple209");
 CreateObject(OBJECT_TYPE_PLACEABLE,"sparkpurple001",lSpawnH,FALSE,"sparkpurple210");
 DestroyObject(oGhostA);
 DestroyObject(oGhostB);
 DestroyObject(oGhostC);
 DestroyObject(oGhostD);
 DestroyObject(oGhostE);

 //Cutscene Setup
  CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
  CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
  CutSetActiveCutsceneForObject(oObg,CUTN);
  CutSetActiveCutsceneForObject(oKor,CUTN);
  CutSetCutsceneMode(0.0,oPC,TRUE,FALSE,TRUE,TRUE);
  CutStoreCameraFacing(0.0,oPC);
  CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,90.0,20.0,2.0,CAMERA_TRANSITION_TYPE_SNAP);

 //Cutscene
 CutActionMoveToObject(2.0,oPC,oMove,FALSE);
 CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,90.0,8.0,80.0,CAMERA_TRANSITION_TYPE_FAST);
 CutSpeakString(4.0,oKor,"So your attempts to scare people away with illusory ghosts have only led dangerous adventurers right here.");
 CutSpeakString(7.0,oKor,"I told you this would happen.");
 CutSpeakString(3.0,oObg,"Silence!");
 CutSpeakString(3.0,oKor,"Your incompetent leadership will bring us to ruin!");
 CutSpeakString(3.0,oObg,"Enough! I will tolerate your insubordination no longer.");
 CutSetFacingPoint(0.0,oObg,"wp_ogrecut002");
 //CutActionCastSpellAtObject(3.0,SPELL_LESSER_DISPEL,oObg,oKor,METAMAGIC_ANY,TRUE);
 CutPlayAnimation(3.0,oObg,ANIMATION_LOOPING_CONJURE1,2.0);
 CutApplyEffectToObject(0.0,DURATION_TYPE_INSTANT,VFX_FNF_SUMMON_MONSTER_1,oKor);
 CutDestroyObject(1.0,oKor);
 CutSpeakString(3.0,oObg,"Deal with these intruders. I will go summon reinforcements.");
 CutSetFacingPoint(0.0,oObg,"wp_ogrecut003");
 CutPlayAnimation(3.0,oObg,ANIMATION_LOOPING_CONJURE2,2.0);
 CutApplyEffectToObject(2.0,DURATION_TYPE_INSTANT,VFX_FNF_SUMMON_MONSTER_2,oObg);
 CutDestroyObject(1.0,oObg);


 //End
 CutDisableCutscene(CUTN,3.0,0.0,RESTORE_TYPE_NONE);
 DelayCommand(38.01,ExecuteScript("s_cutscene005",OBJECT_SELF));
 SetLocalInt(OBJECT_SELF,"CUTDONE",1);
}
