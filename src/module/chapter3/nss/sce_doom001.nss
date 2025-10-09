void main()
{
 object oPC=GetFirstPC();
 int nXP=GetJournalQuestExperience("j_dark");
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 location lSelf=GetLocation(OBJECT_SELF);

 AddJournalQuestEntry("j_dark",7,oPC);
 GiveXPToCreature(oPC,nXP/6);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
 DestroyObject(OBJECT_SELF,1.0);
}
