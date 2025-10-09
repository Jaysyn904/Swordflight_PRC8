#include "x2_inc_cutscenep"

int CUTN=1; //1

void main()
{
 object oPC=GetEnteringObject();
 int nGender=GetGender(oPC);
 object oMage=GetObjectByTag("cutmage001");
 object oHamad=GetObjectByTag("hamad002");
 object oKal=GetObjectByTag("kalomas002");
 object oElydra=GetObjectByTag("elydra001");
 object oSword=GetObjectByTag("specsword002");
 object oCutptA=GetObjectByTag("wp_startcut002");
 object oCutptB=GetObjectByTag("wp_startcut003");
 object oCutptC=GetObjectByTag("wp_startcut004");
 object oCutptD=GetObjectByTag("wp_startcut005");
 location lJump;

 if (!GetIsPC(oPC))
  return;

 if (nGender==GENDER_FEMALE)
   lJump=GetLocation(GetObjectByTag("pt_start003"));

 else
   lJump=GetLocation(GetObjectByTag("pt_start001"));

 //Cutscene Setup
 AssignCommand(oPC,ClearAllActions());
 CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
 CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
 CutSetCutsceneMode(0.0,oPC,TRUE,TRUE,TRUE,VANISH);
 CutSetActiveCutsceneForObject(oMage,CUTN);
 CutSetActiveCutsceneForObject(oHamad,CUTN);
 CutSetActiveCutsceneForObject(oKal,CUTN);
 CutSetActiveCutsceneForObject(oElydra,CUTN);
 CutSetActiveCutsceneForObject(oSword,CUTN);
 CutStoreCameraFacing(0.0,oPC);
 CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,135.0,5.0,75.0,CAMERA_TRANSITION_TYPE_SNAP);

 //Cutscene
 CutSpeakString(2.0,oMage,"Soon I will have uncovered the secrets of this sword. Then I shall be invincible.");
 CutPlayAnimation(0.0,oSword,ANIMATION_LOOPING_TALK_FORCEFUL,29.0);
 CutJumpToObject(1.0,oHamad,oCutptA);
 CutActionMoveToObject(0.0,oElydra,oCutptB,FALSE);
 CutActionMoveToObject(0.0,oKal,oCutptC,FALSE);
 CutSetCamera(1.0,oPC,CAMERA_MODE_TOP_DOWN,45.0,6.0,75.0,CAMERA_TRANSITION_TYPE_MEDIUM);
 CutSpeakString(4.0,oHamad,"It will not be soon enough, Necromancer, for we are here to end your evil now.");
 CutSetPlotFlag(0.0,oMage,FALSE);
 CutSetCamera(1.0,oPC,CAMERA_MODE_TOP_DOWN,90.0,7.0,75.0,CAMERA_TRANSITION_TYPE_MEDIUM);
 CutSpeakString(7.0,oMage,"You may be a match for my undead minions, but you still have my spells to face!");
 CutActionCastSpellAtObject(3.0,SPELL_MAGIC_MISSILE,oElydra,oMage,METAMAGIC_EMPOWER);
 CutActionCastSpellAtObject(0.0,SPELL_FLAME_ARROW,oKal,oMage);
 CutSpeakString(3.0,oElydra,"That works both ways.");
 CutSpeakString(5.0,oHamad,"Indeed, my love. You have brought this villain's schemes to a fitting end.");
 CutSpeakString(6.0,oElydra,"But what of this sword he was speaking of, that floats before us? If it is as powerful as our late foe seemed to think, it may still be dangerous.");
 CutPlayAnimation(0.0,oSword,ANIMATION_LOOPING_TALK_LAUGHING,7.0);
 CutSpeakString(6.0,oKal,"I shall take the sword and examine it. Perhaps its power can be used for good. If not, I shall see it is kept safely contained.");
 CutActionMoveToObject(3.0,oKal,oCutptD,FALSE);
 CutPlayAnimation(6.0,oKal,ANIMATION_FIREFORGET_STEAL,0.0);
 CutDestroyObject(0.0,oSword);
 CutActionEquipItem(1.0,oKal,GetItemPossessedBy(oKal,"zefsword001"),INVENTORY_SLOT_RIGHTHAND);
 CutSpeakString(1.0,oHamad,"Very well, Kalomas. I can think of none better suited for such a task than you.");

 //Cutscene Finish
 CutDisableCutscene(CUTN,4.0,0.0,RESTORE_TYPE_NONE);
 DelayCommand(54.0,AddJournalQuestEntry("j_story",2,oPC));
 DelayCommand(54.01,AssignCommand(oPC,JumpToLocation(lJump)));
}
