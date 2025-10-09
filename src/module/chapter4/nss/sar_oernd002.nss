object oReference=GetObjectByTag("wp_rnddarkN002");
object oRubbleA=GetObjectByTag("pl_rubble201");
object oRubbleB=GetObjectByTag("pl_rubble202");
object oBonesA=GetObjectByTag("pl_lootbones201");
object oBonesB=GetObjectByTag("pl_lootbones202");
object oEncA=GetObjectByTag("enc_rustmonster201");
object oEncB=GetObjectByTag("enc_rustmonster202");
object oEncC=GetObjectByTag("enc_grender202");
object oEncD=GetObjectByTag("enc_basilisk201");
object oEncE=GetObjectByTag("enc_basilisk202");
object oEncF=GetObjectByTag("enc_troll201");
object oEncG=GetObjectByTag("enc_troll202");
object oEncH=GetObjectByTag("enc_cube201");
object oEncI=GetObjectByTag("enc_cube202");
object oTrigA=GetObjectByTag("tg_rndspotchk001");
object oBagA=GetObjectByTag("pl_rndruin203");
object oSBag=GetNearestObjectByTag("pl_rndcavebag001",oReference);

void Setup(int nRnd)
{
 switch (nRnd)
  {
   case 1:
   SetEncounterActive(TRUE,oEncA);
   SetEncounterActive(TRUE,oEncB);
   SetEncounterActive(TRUE,oEncC);
   CreateItemOnObject("nw_it_medkit003",oBonesA);
   CreateItemOnObject("nw_ashmsw002",oBonesB);
   break;

   case 2:
   SetEncounterActive(TRUE,oEncD);
   SetEncounterActive(TRUE,oEncE);
   CreateItemOnObject("potionpack",oBonesA);
   CreateItemOnObject("nw_it_medkit002",oBonesB);
   break;

   case 3:
   SetEncounterActive(TRUE,oEncF);
   SetEncounterActive(TRUE,oEncG);
   CreateItemOnObject("x2_it_spdvscr308",oBonesA);
   CreateItemOnObject("earthsummon001",oBonesB);
   break;

   case 4:
   SetEncounterActive(TRUE,oEncH);
   SetEncounterActive(TRUE,oEncI);
   CreateItemOnObject("nw_wmgwn013",oBonesA);
   CreateItemOnObject("potionpack",oBonesB);
   break;
  }

 SetLocalInt(oRubbleA,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oRubbleB,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oBonesA,"ONCEDONE",FALSE);
 SetLocalInt(oBonesB,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oTrigA,"ONCEDONE",FALSE);
 SetLocalInt(oTrigA,"MYDC",22+Random(12));
 SetLocalInt(oBagA,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);

 if (GetIsObjectValid(oSBag))
  DestroyObject(oSBag);
}

void main()
{
 object oPC=GetEnteringObject();
 int nLevel=GetHitDice(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nRndA=Random(4)+1;
 int nRndB=Random(10)+1;
 //object oTrans=GetNearestObject(OBJECT_TYPE_DOOR,oPC);

 if (!GetIsPC(oPC))
  return;

 //Irritatingly enough, it turns out Area OnEnter scripts run when reloading a saved game. This check should stop that.
 //Transport script sets it false.
 if (GetLocalInt(GetModule(),"RNDCHECKA")==TRUE)
  return;

 SetLocalInt(GetModule(),"RNDCHECKA",TRUE);

 if (nDone==FALSE)
  {
   SendMessageToPC(oPC,"Bonus XP for exploration:");
   GiveXPToCreature(oPC,500/nLevel);
   Setup(nRndA);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else if (nRndB >= 7)
  {
   if (!GetEncounterActive(oEncA) && !GetEncounterActive(oEncB) && !GetEncounterActive(oEncC) &&
       !GetEncounterActive(oEncD) && !GetEncounterActive(oEncE) && !GetEncounterActive(oEncF) && !GetEncounterActive(oEncG) &&
       !GetEncounterActive(oEncH) && !GetEncounterActive(oEncI))
    {
     Setup(nRndA);
    }
  }

 /*if (GetLocalInt(GetModule(),"BACKLOST")==TRUE)
  {
   SetLocalInt(oTrans,"BACKCHECK",TRUE);
   SetLocalObject(GetModule(),"BACKTRANS",oTrans);
  }*/
}
