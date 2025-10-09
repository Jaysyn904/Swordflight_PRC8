void main()
{
 object oPC=GetPCSpeaker();
 object oTarget=GetObjectByTag("machinetarget001");
 effect eArc=EffectBeam(VFX_BEAM_LIGHTNING,OBJECT_SELF,FALSE);
 int nMachine=GetLocalInt(GetModule(),"CONTRAPTION")+1;
 int nReward=(nMachine*GetJournalQuestExperience("j_machine"))+(nMachine*5);
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 object oPart=GetItemPossessedBy(oPC,"machinepart"+sID);

 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eArc,oTarget);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 GiveXPToCreature(oPC,nReward);

 if (GetIsObjectValid(oPart))
   DestroyObject(oPart);

 if (nMachine >= 4)
  {
   AddJournalQuestEntry("j_machine",4,oPC);
   FloatingTextStringOnCreature("You have repaired the machine!",oPC);
  }

 SetLocalInt(GetModule(),"CONTRAPTION",nMachine);
}
