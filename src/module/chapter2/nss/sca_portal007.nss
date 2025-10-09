void main()
{
 object oPC=GetPCSpeaker();
 location lJump=GetLocalLocation(GetModule(),"TEMPLEJUMP");
 int nXP=GetJournalQuestExperience("j_tyrring");
 effect eJump=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);

 DelayCommand(1.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eJump,oPC));
 AssignCommand(oPC,JumpToLocation(lJump));
 GiveXPToCreature(oPC,nXP/5);
 SendMessageToPC(oPC,"You have returned to the temple.");
}
