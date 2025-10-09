void main()
{
 object oPC=GetFirstPC();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_3);
 location lJump=GetLocation(GetObjectByTag("wp_dump001"));

 if (nTalk==2)
  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,GetLocation(OBJECT_SELF));
   SpeakString("I shall depart now.");
   SendMessageToPC(oPC,"His business concluded, the Outsider teleports away.");
   DelayCommand(0.5,ActionJumpToLocation(lJump));
  }

 else if (nTalk <1)
  {
   DelayCommand(60480.0,ExecuteScript("s_curse001",OBJECT_SELF));  //60480.0=7 Days
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   AddJournalQuestEntry("j_tithe",1,oPC);
  }
}
