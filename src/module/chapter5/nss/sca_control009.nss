void main()
{
 object oPC=GetPCSpeaker();
 object oOrb=GetObjectByTag("pl_tombd004");
 object oSpark=GetObjectByTag("pl_tombd006");
 effect eVis=EffectVisualEffect(VFX_FNF_DISPEL);
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS")+1;
 int nPenalty=nTry * 50;
 int nJournal=GetJournalQuestExperience("j_gorzhunD");
 int nXP=(nJournal/2)-nPenalty;

 if (nXP < 25)
  nXP=25;

 SetLocalInt(oOrb,"DEACTIVATE",TRUE);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,GetLocation(oOrb));
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,GetLocation(OBJECT_SELF));

 if (GetLocalInt(oOrb,"ACTIVATED")==TRUE)
  {
   AssignCommand(oOrb,PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE));
   SetLocalInt(oOrb,"ACTIVATED",FALSE);
  }

 DestroyObject(oSpark);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 AddJournalQuestEntry("j_gorzhunD",2,oPC);
}
