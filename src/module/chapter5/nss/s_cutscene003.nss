//s_cutscene002
void main()
{
 object oPC=GetFirstPC();
 object oArea=GetArea(oPC);
 int nDone=GetLocalInt(oArea,"CUTDONE");
 object oGnollA=GetObjectByTag("gnoll101");
 object oGnollB=GetObjectByTag("gnoll102");
 object oGnollC=GetObjectByTag("gnoll103");
 object oGnollD=GetObjectByTag("gnoll104");
 object oGnollE=GetObjectByTag("gnoll105");
 object oGnollF=GetObjectByTag("gnoll106");
 object oGnollG=GetObjectByTag("gnoll107");
 object oGnollH=GetObjectByTag("gnoll108");
 object oDemonA=GetObjectByTag("gnolldemon101");
 object oDemonB=GetObjectByTag("gnolldemon102");
 object oDemonC=GetObjectByTag("gnolldemon103");
 object oDemonD=GetObjectByTag("gnolldemon104");
 object oCutA=GetObjectByTag("wp_gnolldemon101");
 object oCutB=GetObjectByTag("wp_gnolldemon102");
 object oCutC=GetObjectByTag("wp_gnolldemon103");
 object oCutD=GetObjectByTag("wp_gnolldemon104");
 object oRockA=GetObjectByTag("pl_cutbldr101");
 object oRockB=GetObjectByTag("pl_cutbldr102");
 object oRockC=GetObjectByTag("pl_cutbldr103");
 object oRockD=GetObjectByTag("pl_cutbldr104");
 object oRockE=GetObjectByTag("pl_cutbldr105");
 object oRockF=GetObjectByTag("pl_cutbldr106");
 object oRockG=GetObjectByTag("pl_cutbldr107");
 object oRockH=GetObjectByTag("pl_cutbldr108");
 object oRockI=GetObjectByTag("pl_cutbldr109");
 object oRockJ=GetObjectByTag("pl_cutbldr110");
 object oRockK=GetObjectByTag("pl_cutbldr111");
 object oRockL=GetObjectByTag("pl_cutbldr112");
 object oRockM=GetObjectByTag("pl_cutbldr113");
 object oRockN=GetObjectByTag("pl_cutbldr114");
 object oRockO=GetObjectByTag("pl_cutbldr115");
 object oRockP=GetObjectByTag("pl_cutbldr116");
 object oRockQ=GetObjectByTag("pl_cutbldr117");
 object oRockR=GetObjectByTag("pl_cutbldr118");
 object oRockS=GetObjectByTag("pl_cutbldr119");
 object oRockT=GetObjectByTag("pl_cutbldr120");
 object oRockU=GetObjectByTag("pl_cutbldr121");
 object oRockV=GetObjectByTag("pl_cutbldr122");

 if (nDone==2)
  return;

 SetIsTemporaryEnemy(oPC,oGnollA);
 SetIsTemporaryEnemy(oPC,oGnollB);
 SetIsTemporaryEnemy(oPC,oGnollC);
 SetIsTemporaryEnemy(oPC,oGnollD);
 SetIsTemporaryEnemy(oPC,oGnollE);
 SetIsTemporaryEnemy(oPC,oGnollF);
 SetIsTemporaryEnemy(oPC,oGnollG);
 SetIsTemporaryEnemy(oPC,oGnollH);

 if (GetIsObjectValid(oRockA))
  DestroyObject(oRockA);

 if (GetIsObjectValid(oRockB))
  DestroyObject(oRockB);

 if (GetIsObjectValid(oRockC))
  DestroyObject(oRockC);

 if (GetIsObjectValid(oRockD))
  DestroyObject(oRockD);

 if (GetIsObjectValid(oRockE))
  DestroyObject(oRockE);

 if (GetIsObjectValid(oRockF))
  DestroyObject(oRockF);

 if (GetIsObjectValid(oRockG))
  DestroyObject(oRockG);

 if (GetIsObjectValid(oRockH))
  DestroyObject(oRockH);

 if (GetIsObjectValid(oRockI))
  DestroyObject(oRockI);

 if (GetIsObjectValid(oRockJ))
  DestroyObject(oRockJ);

 if (GetIsObjectValid(oRockK))
  DestroyObject(oRockK);

 if (GetIsObjectValid(oRockL))
  DestroyObject(oRockL);

 if (GetIsObjectValid(oRockM))
  DestroyObject(oRockM);

 if (GetIsObjectValid(oRockN))
  DestroyObject(oRockN);

 if (GetIsObjectValid(oRockO))
  DestroyObject(oRockO);

 if (GetIsObjectValid(oRockP))
  DestroyObject(oRockP);

 if (GetIsObjectValid(oRockQ))
  DestroyObject(oRockQ);

 if (GetIsObjectValid(oRockR))
  DestroyObject(oRockR);

 if (GetIsObjectValid(oRockS))
  DestroyObject(oRockS);

 if (GetIsObjectValid(oRockT))
  DestroyObject(oRockT);

 if (GetIsObjectValid(oRockU))
  DestroyObject(oRockU);

 if (GetIsObjectValid(oRockV))
  DestroyObject(oRockV);


 if (GetDistanceBetween(oDemonA,oCutA) > 15.0)
  AssignCommand(oDemonA,JumpToObject(oCutA));

 if (GetDistanceBetween(oDemonB,oCutB) > 15.0)
  AssignCommand(oDemonB,JumpToObject(oCutB));

 if (GetDistanceBetween(oDemonC,oCutC) > 15.0)
  AssignCommand(oDemonC,JumpToObject(oCutC));

 if (GetDistanceBetween(oDemonD,oCutD) > 15.0)
  AssignCommand(oDemonD,JumpToObject(oCutD));


 SetLocalInt(oArea,"CUTDONE",2);
}
