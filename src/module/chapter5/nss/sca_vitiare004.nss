void main()
{
 object oPC=GetPCSpeaker();
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nXP=GetJournalQuestExperience("j_vitiare");
 int nPenalty=nTry*10;
 int nReward=(nXP/3)-nPenalty;
 object oDoorLoc=GetObjectByTag("wp_sunkhomeldr001");
 location lDoor=GetLocation(oDoorLoc);
 effect eVis=EffectVisualEffect(VFX_DUR_GLOW_LIGHT_ORANGE);
 object oDoor;

 if (nReward < 10)
  nReward=10;

 oDoor=CreateObject(OBJECT_TYPE_PLACEABLE,"secretdoor005",lDoor);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVis,oDoor,10.0);
 SetMapPinEnabled(oDoorLoc,1);
 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
