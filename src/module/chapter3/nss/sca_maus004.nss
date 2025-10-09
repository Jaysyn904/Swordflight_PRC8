void main()
{
 object oPC=GetPCSpeaker();
 location lPC=GetLocation(oPC);
 location lJump=GetLocation(GetObjectByTag("wp_celestial001"));
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 int nXP=GetJournalQuestExperience("j_celestial");

 AddJournalQuestEntry("j_celestial",4,oPC);
 DelayCommand(1.0,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lPC));
 DelayCommand(2.0,AssignCommand(oPC,JumpToLocation(lJump)));
 SetLocalInt(OBJECT_SELF,"PCTALK",6);
 SendMessageToPC(oPC,"You have invaded the celestial planes!");
 GiveXPToCreature(oPC,nXP/2);
}
