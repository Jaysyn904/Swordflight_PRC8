//User-Defined Script for Blink Dogs

//const int EVENT_USER_DEFINED_PRESPAWN = 1510;
//const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser=GetUserDefinedEventNumber();
 effect eJump=EffectVisualEffect(VFX_FNF_SUMMON_UNDEAD);
 object oJump;
 string sArea=GetTag(GetArea(OBJECT_SELF));
 int nRndA=Random(6)+1;
 int nRndB=Random(3)+1;
 int nRndC=Random(2)+1;
 object oWaypoint=GetNearestObject(OBJECT_TYPE_WAYPOINT);

 if(nUser==EVENT_HEARTBEAT)
  {
   if (GetLocalInt(OBJECT_SELF,"PCTALK")==2)
    return;

   if (IsInConversation(OBJECT_SELF))
    return;

   if (GetIsInCombat(OBJECT_SELF))
    return;

   if (sArea=="calimport005")
    {
     oJump=GetObjectByTag("wp_blinkport10"+IntToString(nRndA));

     if (GetTag(oWaypoint)==GetTag(oJump))
      return;

     if (nRndC==2)
      return;

     ClearAllActions();
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eJump,OBJECT_SELF);
     DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eJump,OBJECT_SELF));
     DelayCommand(0.3,ActionJumpToObject(oJump));
    }

   else if (sArea=="krakeninn002")
    {
     oJump=GetObjectByTag("wp_blinkport20"+IntToString(nRndB));

     if (GetTag(oWaypoint)==GetTag(oJump))
      return;

     ClearAllActions();
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eJump,OBJECT_SELF);
     DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eJump,OBJECT_SELF));
     DelayCommand(0.3,ActionJumpToObject(oJump));
    }

   else if (sArea=="calimhome003")
    {
     oJump=GetObjectByTag("wp_blinkport30"+IntToString(nRndC));

     if (GetTag(oWaypoint)==GetTag(oJump))
      return;

     ClearAllActions();
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eJump,OBJECT_SELF);
     DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eJump,OBJECT_SELF));
     DelayCommand(0.3,ActionJumpToObject(oJump));
    }

   else if (sArea=="warehouse001")
    {
     oJump=GetObjectByTag("wp_blinkport40"+IntToString(nRndB));

     if (GetTag(oWaypoint)==GetTag(oJump))
      return;

     ClearAllActions();
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eJump,OBJECT_SELF);
     DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eJump,OBJECT_SELF));
     DelayCommand(0.3,ActionJumpToObject(oJump));
    }
  }
}
