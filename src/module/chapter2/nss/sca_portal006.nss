void main()
{
 object oPC=GetPCSpeaker();
 string sTag=GetLocalString(OBJECT_SELF,"MYJUMP");
 object oJump=GetObjectByTag(sTag);
 location lJump=GetLocation(oJump);
 int nXP=GetJournalQuestExperience("j_zatlab");
 effect eJump=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);

 DelayCommand(1.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eJump,oPC));
 GiveXPToCreature(oPC,nXP);
 AssignCommand(oPC,JumpToLocation(lJump));
}
