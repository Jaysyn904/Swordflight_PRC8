void main()
{
 object oPC=GetFirstPC();
 object oArea=GetObjectByTag("ar_udarkb006");
 int nXP=GetJournalQuestExperience("j_svrftown");
 effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);
 location lSelf=GetLocation(OBJECT_SELF);
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 int nCount=GetLocalInt(GetModule(),"SVRFBURYCOUNT")+1;

 if (GetHasFeat(FEAT_BATTLE_TRAINING_VERSUS_REPTILIANS,oPC))
  nXP=nXP*2;

 else
  nXP=nXP/2;

 SetLocalInt(oArea,"SVRFGHOST"+sID,2);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_cairn001",lSelf);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 GiveXPToCreature(oPC,nXP/2);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);

 if (nCount==10)
  {
   AddJournalQuestEntry("j_svrftown",3,oPC);
   SendMessageToPC(oPC,"You have buried all the bones that can be found.");
   GiveXPToCreature(oPC,nXP);
  }

 SetLocalInt(GetModule(),"SVRFBURYCOUNT",nCount);
 DestroyObject(OBJECT_SELF,6.0);
}
