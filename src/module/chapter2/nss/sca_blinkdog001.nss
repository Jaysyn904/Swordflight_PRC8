void main()
{
 object oPC=GetPCSpeaker();
 int nDog=GetLocalInt(GetModule(),"BLINKCOUNT")+1;
 string sID=IntToString(nDog);
 object oJump=GetObjectByTag("wp_blinkhome00"+sID);
 effect eJump=EffectVisualEffect(VFX_FNF_SUMMON_UNDEAD);

 GiveXPToCreature(oPC,25);
 SendMessageToPC(oPC,"Dogs Retrieved: "+sID);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetLocalInt(GetModule(),"BLINKCOUNT",nDog);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eJump,OBJECT_SELF);
 JumpToObject(oJump);

 if (nDog==7)
  {
   AddJournalQuestEntry("j_animalship",6,oPC);
  }
}
