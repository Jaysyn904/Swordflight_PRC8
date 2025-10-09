void main()
{
 object oPC=GetFirstPC();
 object oMod=GetModule();
 int nCount=GetLocalInt(oMod,"UCANDLEDEATH")+1;
 int nJXP=GetJournalQuestExperience("j_zefad");
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 location lSelf=GetLocation(OBJECT_SELF);
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nXP=10+d10();

 if (nCount==10)
  {
   AddJournalQuestEntry("j_zefad",4,oPC);
   GiveXPToCreature(oPC,nJXP/3);
  }

 if (nTalk < 1)
  {
   nXP=nXP+40;
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }

  GiveXPToCreature(oPC,nXP);
 SetLocalInt(oMod,"UCANDLEDEATH",nCount);
 AssignCommand(oPC,ActionAttack(OBJECT_SELF));
 DelayCommand(0.75,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf));
 DelayCommand(1.0,SpeakString("Sylenda teleports away."));
 DestroyObject(OBJECT_SELF,1.5);
}
