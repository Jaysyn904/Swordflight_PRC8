void main()
{
 object oPC=GetPCSpeaker();
 int nGoldA=GetLocalInt(GetModule(),"GOLDLOSS");
 float fGoldA=IntToFloat(nGoldA);
 float fGoldB=fGoldA * 0.60;
 int nGoldB=FloatToInt(fGoldB);
 int nXP=GetJournalQuestExperience("j_vitiare");

 CreateItemOnObject("nw_it_gold001",OBJECT_SELF,500+nGoldB);
 AddJournalQuestEntry("j_vitiare",8,oPC);
 GiveGoldToCreature(oPC,500+nGoldB);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
