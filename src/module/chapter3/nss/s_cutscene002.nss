void main()
{
 object oPC=GetFirstPC();
 object oArea=GetArea(GetObjectByTag("wp_piratecut201"));
 int nDone=GetLocalInt(oArea,"CUTDONE");
 object oCapt=GetObjectByTag("yuanti010");
 object oCmdr=GetObjectByTag("ytpirate107");
 object oYtA=GetObjectByTag("ytpirate104");
 object oYtB=GetObjectByTag("ytpirate105");
 object oYtC=GetObjectByTag("ytpirate106");

 if (nDone==2)
  return;

 if (GetIsObjectValid(oCmdr))
  DestroyObject(oCmdr);

 SetIsTemporaryEnemy(oPC,oCapt);
 SetIsTemporaryEnemy(oPC,oYtA);
 SetIsTemporaryEnemy(oPC,oYtB);
 SetIsTemporaryEnemy(oPC,oYtC);
 SetLocalInt(oArea,"CUTDONE",2);
}
