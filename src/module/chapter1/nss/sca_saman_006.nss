void main()
{
 object oPC=GetPCSpeaker();
 object oRug=GetItemPossessedBy(oPC,"samanrug001");
 int nXP=GetJournalQuestExperience("j_guard");
 object oJump=GetObjectByTag("banditpoint007");
 //effect eJump=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 location lSaman=GetLocation(OBJECT_SELF);

 if (GetIsObjectValid(oRug))
  {
   BlackScreen(oPC);
   FloatingTextStringOnCreature("Saman takes his flying carpet and departs.",oPC);
   SendMessageToPC(oPC,"You have rescued Saman and concluded your duties as a caravan guard.");
   GiveXPToCreature(oPC,(nXP/2));
   DestroyObject(oRug);
   //ActionMoveToObject(oJump);
   JumpToObject(GetObjectByTag("samanjump003"));
   //ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eJump,lSaman);
   SetLocalInt(OBJECT_SELF,"PCTALK",6);
   FadeFromBlack(oPC,FADE_SPEED_SLOW);
  }

 else
 {
  ActionSpeakString("You said you had the flying carpet. Where is it?");
 }
}
