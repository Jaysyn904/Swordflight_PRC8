void main()
{
 object oPC=GetFirstPC();
 int nXP=GetJournalQuestExperience("j_svrftown");
 effect eVis=EffectVisualEffect(VFX_IMP_FEAR_S);
 object oZar=GetObjectByTag("zarala001");
 object oSchnel=GetObjectByTag("schnella001");
 object oArea=GetObjectByTag("ar_udarkb006");

 if (GetHasFeat(FEAT_BATTLE_TRAINING_VERSUS_REPTILIANS,oPC))
  nXP=nXP*2;

 else
  nXP=nXP/2;

 if (GetLocalInt(oArea,"HENCHSPOKE")==FALSE)
  {
   if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN && GetAlignmentGoodEvil(oZar)==ALIGNMENT_EVIL)
    {
     AssignCommand(oZar,SpeakString("[Evil Zarala] Indeed, why bother? That will make the ghosts continually reappear, I think, but who cares? We might even be able to make use of that by practicing our combat skills against them."));
     SetLocalInt(oArea,"HENCHSPOKE",TRUE);
    }

   if (GetAssociateType(oSchnel)==ASSOCIATE_TYPE_HENCHMAN)
    {
     AssignCommand(oSchnel,SpeakString("That was cruel and disrespectful. I do not approve."));
     SetLocalInt(oArea,"HENCHSPOKE",TRUE);
    }
  }

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 DestroyObject(OBJECT_SELF,5.0);
}
