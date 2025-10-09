const int EVENT_USER_DEFINED_PRESPAWN=1510;
const int EVENT_USER_DEFINED_POSTSPAWN=1511;

void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR, PLAYER_CHAR_IS_PC);
 int nXP=GetJournalQuestExperience("j_zorak");
 object oSelf=OBJECT_SELF;
 int nHP=GetCurrentHitPoints();
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 object oMove=GetObjectByTag("wp_zmaze005");
 int nBig=GetLocalInt(GetModule(),"BIGQUEST");
 effect eTime=EffectTimeStop();
 effect eVis=EffectVisualEffect(VFX_FNF_TIME_STOP);

 if (nBig==FALSE)
  oMove=GetObjectByTag("wp_zmaze006");

 if(nUser == EVENT_DAMAGED) // DAMAGED
  {
   if (!GetIsDead(oSelf) && (nHP < 75) && nDone==FALSE)
    {
     ClearAllActions();
     ActionCastFakeSpellAtObject(SPELL_TIME_STOP,oSelf);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,GetLocation(oSelf));
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eTime,oSelf,9.0);
     //ApplyEffectToObject(DURATION_TYPE_PERMANENT,EffectCutsceneDominated(),oSelf);
     ClearAllActions();
     SurrenderToEnemies();
     ActionSpeakString("You are not easy to defeat. But the same is true of me. If you wish to ever be free of my constant attempts at vengeance, you will need to follow me into my maze and face me there.");
     ActionMoveToObject(oMove,TRUE);
     GiveXPToCreature(oPC,nXP/3);
     AddJournalQuestEntry("j_zorak",2,oPC);
     SetLocalInt(oSelf,"ONCEDONE",TRUE);
     DestroyObject(OBJECT_SELF,4.0);
     DelayCommand(4.0,FloatingTextStringOnCreature("Zorak flees, running into a nearby cave.",oPC));
    }
  }
}
