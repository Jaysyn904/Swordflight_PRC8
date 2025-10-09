void main()
{
 object oPC=GetFirstPC();
 object oZar=GetObjectByTag("zarala001");
 object oQrd=GetObjectByTag("quord001");
 object oToth=GetObjectByTag("minotaur502");
 object oSir=GetObjectByTag("valksailor004");
 object oSar=GetObjectByTag("valksailor005");
 location lDump=GetLocation(GetObjectByTag("wp_pirate003"));
 object oMark=GetObjectByTag("wp_piratecut001");
 object oArea=GetArea(oMark);
 location lBodyA=GetLocation(GetObjectByTag("wp_sirdead001"));
 location lBodyB=GetLocation(GetObjectByTag("wp_sirdead002"));
 location lBodyC=GetLocation(GetObjectByTag("wp_sirdead003"));
 //effect eHit=EffectDamage(d4(12),DAMAGE_TYPE_BLUDGEONING);
 int nDone=GetLocalInt(oArea,"CUTDONE");

 if (nDone==2)
  return;

 AssignCommand(oPC,JumpToLocation(lDump));
 DelayCommand(1.5,ApplyEffectToObject(DURATION_TYPE_TEMPORARY,EffectKnockdown(),oPC,6.0));
 DelayCommand(1.5,ApplyEffectToObject(DURATION_TYPE_TEMPORARY,EffectKnockdown(),oZar,6.0));
 DelayCommand(1.5,ApplyEffectToObject(DURATION_TYPE_TEMPORARY,EffectKnockdown(),oQrd,6.0));

 if (ReflexSave(oPC,25,SAVING_THROW_TYPE_TRAP)==0)
  {
   DelayCommand(2.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(d4(20),DAMAGE_TYPE_BLUDGEONING),oPC));
  }

 else
  {
   DelayCommand(2.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(d4(10),DAMAGE_TYPE_BLUDGEONING),oPC));
  }

 if (ReflexSave(oZar,25,SAVING_THROW_TYPE_TRAP)==0)
  {
   DelayCommand(2.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(d4(20),DAMAGE_TYPE_BLUDGEONING),oZar));
  }

 else
  {
   DelayCommand(2.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(d4(10),DAMAGE_TYPE_BLUDGEONING),oZar));
  }

 if (ReflexSave(oQrd,25,SAVING_THROW_TYPE_TRAP)==0)
  {
   DelayCommand(2.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(d4(20),DAMAGE_TYPE_BLUDGEONING),oQrd));
  }

 else
  {
   DelayCommand(2.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(d4(10),DAMAGE_TYPE_BLUDGEONING),oQrd));
  }

 AddJournalQuestEntry("j_pirate",4,oPC);
 DestroyObject(oToth);
 DestroyObject(oSir);
 DestroyObject(oSar);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_bloodpool001",lBodyB);
 CreateObject(OBJECT_TYPE_CREATURE,"valksailor401",lBodyA);
 CreateObject(OBJECT_TYPE_CREATURE,"valksailor402",lBodyB);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_bloodpool001",lBodyA);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_bloodpool001",lBodyC);
 SetLocalInt(oArea,"CUTDONE",2);
}
