void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("wp_desport001");
 effect eJump=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);
 int nXP=GetJournalQuestExperience("j_descamp");

 ActionCastFakeSpellAtObject(SPELL_MAGE_ARMOR,OBJECT_SELF);
 DelayCommand(1.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,eJump,oPC));
 DelayCommand(2.0,AssignCommand(oPC,JumpToObject(oJump)));
 GiveXPToCreature(oPC,nXP/10);
 AddJournalQuestEntry("j_descamp",2,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",4);
}
