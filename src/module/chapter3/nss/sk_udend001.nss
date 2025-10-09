const int EVENT_USER_DEFINED_PRESPAWN=1510;
const int EVENT_USER_DEFINED_POSTSPAWN=1511;

void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR, PLAYER_CHAR_IS_PC);
 int nXP=GetJournalQuestExperience("j_perform");
 object oSelf=OBJECT_SELF;
 int nHP=GetCurrentHitPoints();
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 effect ePort=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 int nCount=GetLocalInt(GetModule(),"PDPLGNG")+1;

 if(nUser == EVENT_DAMAGED) // DAMAGED
  {
   if (!GetIsDead(oSelf) && (nHP < 10) && nDone==FALSE)
    {
     ClearAllActions();
     SurrenderToEnemies();
     SpeakString("This is not going at all as planned. Time to leave, I think.");
     GiveXPToCreature(oPC,nXP/2);
     SetLocalInt(GetModule(),"PDPLGNG",nCount);
     SetLocalInt(oSelf,"ONCEDONE",TRUE);
     DelayCommand(2.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,ePort,oSelf));
     DelayCommand(2.5,FloatingTextStringOnCreature("The mysterious assassin teleports away.",oPC));

     if (nCount==5)
      {
       AddJournalQuestEntry("j_perform",5,oPC);
       GiveXPToCreature(oPC,nXP/4);
      }

     DestroyObject(OBJECT_SELF,3.0);
    }
  }
}
