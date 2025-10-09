//object oReference=GetObjectByTag("wp_rnddarkN004");
location lSpwnA=GetLocation(GetObjectByTag("wp_rndenc101"));
location lSpwnB=GetLocation(GetObjectByTag("wp_rndenc102"));
location lSpwnC=GetLocation(GetObjectByTag("wp_rndenc103"));
location lSpwnD=GetLocation(GetObjectByTag("wp_rndenc104"));
location lSpwnE=GetLocation(GetObjectByTag("wp_rndenc105"));
location lSpwnF=GetLocation(GetObjectByTag("wp_rndenc106"));
location lSpwnG=GetLocation(GetObjectByTag("wp_rndenc107"));
location lSpwnH=GetLocation(GetObjectByTag("wp_rndenc108"));
location lSpwnI=GetLocation(GetObjectByTag("wp_rndenc109"));
location lSpwnJ=GetLocation(GetObjectByTag("wp_rndenc110"));

void Setup(int nRnd)
{
 switch (nRnd)
  {
   case 1:
   CreateObject(OBJECT_TYPE_CREATURE,"drow101",lSpwnA);
   CreateObject(OBJECT_TYPE_CREATURE,"drow102",lSpwnB);
   CreateObject(OBJECT_TYPE_CREATURE,"drow103",lSpwnC);
   CreateObject(OBJECT_TYPE_CREATURE,"drow104",lSpwnD);
   CreateObject(OBJECT_TYPE_CREATURE,"drow105",lSpwnE);
   CreateObject(OBJECT_TYPE_CREATURE,"drow106",lSpwnF);
   CreateObject(OBJECT_TYPE_CREATURE,"drow107",lSpwnG);
   CreateObject(OBJECT_TYPE_CREATURE,"drow108",lSpwnH);
   CreateObject(OBJECT_TYPE_CREATURE,"drow109",lSpwnI);
   CreateObject(OBJECT_TYPE_CREATURE,"drow110",lSpwnJ);
   break;

   case 2:
   CreateObject(OBJECT_TYPE_CREATURE,"duergar101",lSpwnA);
   CreateObject(OBJECT_TYPE_CREATURE,"duergar102",lSpwnB);
   CreateObject(OBJECT_TYPE_CREATURE,"duergar103",lSpwnC);
   CreateObject(OBJECT_TYPE_CREATURE,"duergar104",lSpwnD);
   CreateObject(OBJECT_TYPE_CREATURE,"duergar105",lSpwnE);
   CreateObject(OBJECT_TYPE_CREATURE,"duergar106",lSpwnF);
   CreateObject(OBJECT_TYPE_CREATURE,"duergar107",lSpwnG);
   CreateObject(OBJECT_TYPE_CREATURE,"duergar108",lSpwnH);
   CreateObject(OBJECT_TYPE_CREATURE,"duergar109",lSpwnI);
   CreateObject(OBJECT_TYPE_CREATURE,"duergar110",lSpwnJ);
   break;
  }

 SetLocalInt(OBJECT_SELF,"DEATHCOUNT",0);
}

void main()
{
 object oPC=GetEnteringObject();
 int nLevel=GetHitDice(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nRndA=Random(2)+1;
 int nRndB=Random(10)+1;
 int nCount=GetLocalInt(OBJECT_SELF,"DEATHCOUNT");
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
   if (nCount > 9)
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
