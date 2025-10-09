void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_imp");
 effect eDest=EffectVisualEffect(VFX_COM_HIT_FIRE);
 object oEye=GetItemPossessedBy(oPC,"quasiteye001");

 DestroyObject(oEye);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDest,OBJECT_SELF);
 SendMessageToPC(oPC,"You have closed the portal.");
 GiveXPToCreature(oPC,nXP/2);
 SetLocalInt(GetArea(OBJECT_SELF),"PORTALCLOSE",TRUE);
 DelayCommand(1.0,DestroyObject(OBJECT_SELF));
}
