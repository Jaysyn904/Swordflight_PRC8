void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 effect eBump=EffectVisualEffect(VFX_FNF_SCREEN_BUMP);
 effect eShake=EffectVisualEffect(VFX_FNF_SCREEN_SHAKE);
 effect eRock=EffectVisualEffect(VFX_COM_CHUNK_STONE_MEDIUM);
 object oDrop=GetObjectByTag("wp_abaserubble001");
 location lDropA=GetLocation(oDrop);
 location lDropB=GetLocation(GetObjectByTag("wp_abaserubble002"));
 location lDropC=GetLocation(GetObjectByTag("wp_abaserubble003"));
 location lDropD=GetLocation(GetObjectByTag("wp_abaserubble004"));
 object oBar=GetObjectByTag("barghun001");
 object oKel=GetObjectByTag("ishadin001");
 object oChel=GetObjectByTag("chelys001");
 object oSnaj=GetObjectByTag("snajagh001");
 object oTalu=GetObjectByTag("talu001");
 object oZag=GetObjectByTag("zagash001");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 AssignCommand(oPC,PlaySound("as_na_rockfalgl2"));
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eBump,GetLocation(oPC));
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eShake,GetLocation(oPC));
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,lDropA);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,lDropB);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,lDropC);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,lDropD);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_abrubble001",lDropA);
 CreateObject(OBJECT_TYPE_PLACEABLE,"plc_boulder",lDropB);
 CreateObject(OBJECT_TYPE_PLACEABLE,"plc_boulder",lDropC);
 CreateObject(OBJECT_TYPE_PLACEABLE,"x0_cityrubble1",lDropD);
 AssignCommand(oPC,SpeakString("You hear a rumbling crash, as the path through the rock you came down collapses behind you."));
 AddJournalQuestEntry("j_swamp",6,oPC);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

 if (GetIsObjectValid(oBar) && !GetIsDead(oBar) && GetAssociateType(oBar)==ASSOCIATE_TYPE_HENCHMAN)
  {
   if (GetDistanceBetween(oDrop,oBar) < 5.0)
     AssignCommand(oBar,JumpToObject(oPC));

   AssignCommand(oBar,SpeakString("I thought there was something a bit off about the stonework in that passage. Must have been rigged to collapse."));
  }

 if (GetIsObjectValid(oKel) && !GetIsDead(oKel) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   if (GetDistanceBetween(oDrop,oKel) < 5.0)
     AssignCommand(oKel,JumpToObject(oPC));

   AssignCommand(oKel,SpeakString("The passage behind us has collapsed. We were fortunate to get through it in time."));
  }

 if (GetIsObjectValid(oChel) && !GetIsDead(oChel) && GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   if (GetDistanceBetween(oDrop,oChel) < 5.0)
     AssignCommand(oChel,JumpToObject(oPC));

   AssignCommand(oChel,SpeakString("What was that? What's going on?"));
  }

 if (GetIsObjectValid(oSnaj) && !GetIsDead(oSnaj) && GetAssociateType(oSnaj)==ASSOCIATE_TYPE_HENCHMAN)
  {
   if (GetDistanceBetween(oDrop,oSnaj) < 5.0)
     AssignCommand(oSnaj,JumpToObject(oPC));

   AssignCommand(oSnaj,SpeakString("*Snarl* What is that noise? What happened?"));
  }

 if (GetIsObjectValid(oTalu) && !GetIsDead(oTalu) && GetAssociateType(oTalu)==ASSOCIATE_TYPE_HENCHMAN)
  {
   if (GetDistanceBetween(oDrop,oTalu) < 5.0)
     AssignCommand(oTalu,JumpToObject(oPC));

   AssignCommand(oTalu,SpeakString("The passage out has collapsed? Are we trapped here, then?"));
  }

 if (GetIsObjectValid(oZag) && !GetIsDead(oZag) && GetAssociateType(oZag)==ASSOCIATE_TYPE_HENCHMAN)
  {
   if (GetDistanceBetween(oDrop,oZag) < 5.0)
     AssignCommand(oZag,JumpToObject(oPC));

   AssignCommand(oZag,SpeakString("They seek to collapse our passage out? Even if they drop the whole cave on us, it will not stop me."));
  }
}
