void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_book");
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);

 SetLocked(OBJECT_SELF,FALSE);
 AssignCommand(OBJECT_SELF,ActionOpenDoor(OBJECT_SELF));
 GiveXPToCreature(oPC,nXP/3);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
}
