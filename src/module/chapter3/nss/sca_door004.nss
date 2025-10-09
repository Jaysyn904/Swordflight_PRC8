void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_book");
 int nID=StringToInt(GetStringRight(GetTag(OBJECT_SELF),1));
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);

 SetLocked(OBJECT_SELF,FALSE);
 AssignCommand(OBJECT_SELF,ActionOpenDoor(OBJECT_SELF));
 GiveXPToCreature(oPC,nXP/3);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);

 if (nID==1)
  {
   SetLocked(GetNearestObjectByTag("dr_htomb003"),FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,GetNearestObjectByTag("dr_htomb003"));
  }

 else
  {
   SetLocked(GetNearestObjectByTag("dr_htomb001"),FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,GetNearestObjectByTag("dr_htomb001"));
  }
}
