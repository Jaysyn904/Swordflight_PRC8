void main()
{
 object oPC=GetEnteringObject();
 object oYast=GetObjectByTag("yastan001");
 int nQuest=GetLocalInt(GetModule(),"GOBLINQUEST");
 int nYast=GetLocalInt(oYast,"QUEST");
 object oMove=GetObjectByTag("wp_yastan001");
 object oDeserter=GetObjectByTag("mirsoldier101");
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nQuest >= 1 && nYast==1)
  {
   AssignCommand(oYast,JumpToLocation(GetLocation(oMove)));
   SetLocalInt(oYast,"QUEST",2);
   SetLocalInt(oYast,"PCTALK",2);
  }

 if (GetIsObjectValid(oDeserter) && !GetIsDead(oDeserter) && GetLocalInt(oDeserter,"PCTALK")==1)
  {
   DestroyObject(oDeserter);
  }

 if (nDone==FALSE && nQuest > 1)
  {
   AmbientSoundChangeDay(oSelf,74);
   AmbientSoundChangeNight(oSelf,74);
   MusicBackgroundChangeDay(oSelf,TRACK_HOTU_WATERDEEP);
   MusicBackgroundChangeNight(oSelf,TRACK_HOTU_WATERDEEP);
   //MusicBackgroundChangeDay(oSelf,TRACK_FORESTDAY2);
   // MusicBattleChange(oSelf,TRACK_BATTLE_FOREST2);
   SetLocalInt(oSelf,"ONCEDONE",TRUE);
  }
}
