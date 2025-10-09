void main()
{
 object oPC=GetPCSpeaker();
 int nCount=GetLocalInt(OBJECT_SELF,"SUMMONCOUNT");
 int nReward=15-nCount;
 location lSpwnA=GetLocation(GetNearestObjectByTag("wp_mfspwn001"));
 location lSpwnB=GetLocation(GetNearestObjectByTag("wp_mfspwn002"));
 location lSpwnC=GetLocation(GetNearestObjectByTag("wp_mfspwn003"));
 location lSpwnD=GetLocation(GetNearestObjectByTag("wp_mfspwn004"));
 location lSpwnE=GetLocation(GetNearestObjectByTag("wp_mfspwn005"));
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_CELESTIAL);
 object oArch;

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnC);
 oArch=CreateObject(OBJECT_TYPE_CREATURE,"archon005",lSpwnC,TRUE);

 DelayCommand(3.5,AssignCommand(oArch,SpeakString("Vile Illithids, you were foolish to summon me here...wait, you are not one of the illithids. It seems you are not evil at all. No concern of mine then, carry on with whatever you were doing.")));
 DelayCommand(12.0,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnC));
 DestroyObject(oArch,12.0);
 DelayCommand(12.0,FloatingTextStringOnCreature("The summoned entity departs almost as soon as he arrived.",oPC));
 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"SUMMONCOUNT",nCount+1);
}
