void main()
{
 object oPC=GetLastUsedBy();
 location lSpawn=GetLocation(GetObjectByTag("ruinspawn201"));
 effect eSpawn=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);
 int nTime=GetLocalInt(OBJECT_SELF,"TIME");
 int nSet=GetLocalInt(OBJECT_SELF,"SET");

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
 //ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);

 if (nSet == FALSE)
  {
   ActionStartConversation(oPC);
   //SpeakString("You pull the lever, but nothing happens now. Whatever magical power it taps may have been used up.");
  }

 else if (nTime < 1 && nSet == TRUE)
  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpawn,lSpawn);
   CreateObject(OBJECT_TYPE_CREATURE,"krenshar001",lSpawn);
   SpeakString("You pull the lever, and a strange creature materializes. It does not look friendly.");
   SetLocalInt(OBJECT_SELF,"TIME",nTime+1);
   SetLocalInt(OBJECT_SELF,"SET",FALSE);
  }

 else if (nTime == 1 && nSet == TRUE)
  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpawn,lSpawn);
   CreateObject(OBJECT_TYPE_CREATURE,"eyeball001",lSpawn);
   SpeakString("You pull the lever, and a strange creature materializes. It does not look friendly.");
   SetLocalInt(OBJECT_SELF,"TIME",nTime+1);
   SetLocalInt(OBJECT_SELF,"SET",FALSE);
  }

 else if (nTime == 2 && nSet == TRUE)
  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpawn,lSpawn);
   CreateObject(OBJECT_TYPE_CREATURE,"earthelem001",lSpawn);
   SpeakString("You pull the lever, and a strange creature materializes. It does not look friendly.");
   SetLocalInt(OBJECT_SELF,"TIME",nTime+1);
   SetLocalInt(OBJECT_SELF,"SET",FALSE);
  }
}
