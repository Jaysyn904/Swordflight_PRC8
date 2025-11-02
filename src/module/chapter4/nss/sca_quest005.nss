void main()
{
 object oPC=GetPCSpeaker();
 effect eKill=SupernaturalEffect(EffectDeath());
 int nXP=GetJournalQuestExperience("j_illusion");

 GiveXPToCreature(oPC,nXP*3);
 SetPlotFlag(OBJECT_SELF,FALSE);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eKill,OBJECT_SELF);
}
