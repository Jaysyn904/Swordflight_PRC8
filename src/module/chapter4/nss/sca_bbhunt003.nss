void main()
{
 object oPC=GetPCSpeaker();
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);
 //object oJump=GetObjectByTag("wp_hellfort001");
 object oJump=GetObjectByTag("wp_zekcut016");

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 DelayCommand(1.0,AssignCommand(oPC,JumpToObject(oJump)));
 AddJournalQuestEntry("j_escapeA",2,oPC);
 AddJournalQuestEntry("j_escapeB",3,oPC);
}
