//object oReference=GetObjectByTag("wp_rnddarkN005");
object oInteractA=GetObjectByTag("pl_umushroom202");
object oInteractB=GetObjectByTag("pl_quartzblue202");
object oInteractC=GetObjectByTag("pl_rocksearch201");
object oRubbleA=GetObjectByTag("pl_rubble209");
object oEncA=GetObjectByTag("enc_mflayer201");
object oEncB=GetObjectByTag("enc_mflayer202");
object oEncC=GetObjectByTag("enc_mflayer203");
object oEncD=GetObjectByTag("enc_beholder201");
object oEncE=GetObjectByTag("enc_beholder202");
object oEncF=GetObjectByTag("enc_beholder203");
object oInteractD=GetObjectByTag("pl_umushroom203");
object oInteractE=GetObjectByTag("pl_umushroom204");
object oInteractF=GetObjectByTag("pl_umushroom205");
object oInteractG=GetObjectByTag("pl_umushroom206");
object oInteractH=GetObjectByTag("pl_umushroom207");
int nTypeRnd=Random(5)+1;


void Setup(int nRnd)
{
 switch (nRnd)
  {
   case 1:
   SetEncounterActive(TRUE,oEncA);
   SetEncounterActive(TRUE,oEncB);
   SetEncounterActive(TRUE,oEncC);
   break;

   case 2:
   SetEncounterActive(TRUE,oEncD);
   SetEncounterActive(TRUE,oEncE);
   SetEncounterActive(TRUE,oEncF);
   break;
  }

 SetLocalInt(oInteractA,"PCTALK",0);
 SetLocalInt(oInteractB,"PCTALK",0);
 SetLocalInt(oInteractB,"ONCEDONE",0);
 SetLocalInt(oInteractB,"ONCEDONE2",0);
 SetLocalInt(oInteractC,"PCTALK",0);
 SetLocalInt(oRubbleA,"X0_TREASURE_HAS_BEEN_GENERATED",FALSE);
 SetLocalInt(oInteractD,"ONCEDONE",0);
 SetLocalInt(oInteractE,"ONCEDONE",0);
 SetLocalInt(oInteractF,"ONCEDONE",0);
 SetLocalInt(oInteractG,"ONCEDONE",0);
 SetLocalInt(oInteractH,"ONCEDONE",0);

 switch (nTypeRnd)
  {
   case 1:
   SetLocalInt(oInteractD,"SHROOMTYPE",1);
   SetLocalInt(oInteractE,"SHROOMTYPE",2);
   SetLocalInt(oInteractF,"SHROOMTYPE",3);
   SetLocalInt(oInteractG,"SHROOMTYPE",0);
   SetLocalInt(oInteractH,"SHROOMTYPE",0);
   break;

   case 2:
   SetLocalInt(oInteractD,"SHROOMTYPE",0);
   SetLocalInt(oInteractE,"SHROOMTYPE",1);
   SetLocalInt(oInteractF,"SHROOMTYPE",2);
   SetLocalInt(oInteractG,"SHROOMTYPE",3);
   SetLocalInt(oInteractH,"SHROOMTYPE",0);
   break;

   case 3:
   SetLocalInt(oInteractD,"SHROOMTYPE",0);
   SetLocalInt(oInteractE,"SHROOMTYPE",0);
   SetLocalInt(oInteractF,"SHROOMTYPE",1);
   SetLocalInt(oInteractG,"SHROOMTYPE",2);
   SetLocalInt(oInteractH,"SHROOMTYPE",3);
   break;

   case 4:
   SetLocalInt(oInteractD,"SHROOMTYPE",3);
   SetLocalInt(oInteractE,"SHROOMTYPE",0);
   SetLocalInt(oInteractF,"SHROOMTYPE",0);
   SetLocalInt(oInteractG,"SHROOMTYPE",1);
   SetLocalInt(oInteractH,"SHROOMTYPE",2);
   break;

   case 5:
   SetLocalInt(oInteractD,"SHROOMTYPE",2);
   SetLocalInt(oInteractE,"SHROOMTYPE",3);
   SetLocalInt(oInteractF,"SHROOMTYPE",0);
   SetLocalInt(oInteractG,"SHROOMTYPE",0);
   SetLocalInt(oInteractH,"SHROOMTYPE",1);
   break;
  }
}

void main()
{
 object oPC=GetEnteringObject();
 int nLevel=GetHitDice(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nRndA=Random(2)+1;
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
       !GetEncounterActive(oEncD) && !GetEncounterActive(oEncE) && !GetEncounterActive(oEncF))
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
