const int EVENT_USER_DEFINED_PRESPAWN=1510;
const int EVENT_USER_DEFINED_POSTSPAWN=1511;

void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR, PLAYER_CHAR_IS_PC);
 int nXP=GetJournalQuestExperience("j_descamp");
 object oSelf=OBJECT_SELF;
 int nHP=GetCurrentHitPoints();
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 effect eFly=EffectDisappear();
 object oPort=GetObjectByTag("pl_desport001");

 if(nUser == EVENT_DAMAGED) // DAMAGED
  {
   if (!GetIsDead(oSelf) && (nHP < 75) && nDone==FALSE)
    {
     ClearAllActions();
     SurrenderToEnemies();
     SpeakString("You are fortunate to have come upon me when I was not ready for a fight. I'm not such a fool as to keep fighting when I'm this wounded, so it seems you escape death today.");
     GiveXPToCreature(oPC,nXP/2);
     AddJournalQuestEntry("j_descamp",7,oPC);
     SetLocalInt(oPort,"PCTALK",1);
     SetLocalInt(oSelf,"ONCEDONE",TRUE);
     DelayCommand(3.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,eFly,oSelf));
     DelayCommand(3.0,FloatingTextStringOnCreature("The dragon flees, flying off into the clouds.",oPC));
     //DestroyObject(OBJECT_SELF,2.5);
    }
  }
}
