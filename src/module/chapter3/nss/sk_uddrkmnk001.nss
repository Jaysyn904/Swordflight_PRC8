const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR, PLAYER_CHAR_IS_PC);
 object oSelf=OBJECT_SELF;
 int nHP=GetCurrentHitPoints();
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 //effect eDark = EffectAreaOfEffect(AOE_PER_DARKNESS);
 effect eDark=EffectVisualEffect(VFX_DUR_DARKNESS);
 location lSelf=GetLocation(oSelf);
 int nRnd=d2();
 //object oBag=GetObjectByTag("pl_darkbag001");
 int nLevel=GetHitDice(OBJECT_SELF);

 if(nUser == EVENT_HEARTBEAT)
  {
   //ClearAllActions();
   if (!GetIsInCombat(oSelf) && !IsInConversation(oSelf))
    {
     //ActionPlayAnimation(ANIMATION_LOOPING_SIT_CROSS,1.0,99999999999999.9);
     ActionPlayAnimation(ANIMATION_LOOPING_MEDITATE,1.0,99999999999999.9);

     if (nRnd==2)
      SpeakString("Ohm...");
    }
  }

 else if (nUser == EVENT_DAMAGED)
  {
   if (!GetIsDead(oSelf) && (nHP < 25) && nDone==FALSE)
    {
     ClearAllActions();
     SurrenderToEnemies();
     SendMessageToPC(oPC,"You have provoked an irregular fight.");
     AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
     GiveXPToCreature(oPC,(nLevel*2)+d10());

     //if (GetIsObjectValid(oBag))
      //DestroyObject(oBag);

     if (GetGender(oSelf)==GENDER_FEMALE)
      FloatingTextStringOnCreature("Before you can kill her, this monk appears to simply vanish into a mass of shadows that suddenly appear!",oPC);

     else
      FloatingTextStringOnCreature("Before you can kill him, this monk appears to simply vanish into a mass of shadows that suddenly appear!",oPC);

     SpeakString("Shar will preserve me!");
     DelayCommand(1.0,ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eDark,lSelf,5.0));
     DestroyObject(oSelf,1.5);
     SetLocalInt(oSelf,"ONCEDONE",TRUE);
    }
  }
}
