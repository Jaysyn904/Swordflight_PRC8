void main()
{
 object oPC=GetEnteringObject();
 object oToth=GetObjectByTag("minotaur501");
 object oZar=GetObjectByTag("zarala001");
 object oRunA=GetObjectByTag("wp_pirate002");
 object oRunB=GetObjectByTag("wp_pirate004");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oWallA=GetObjectByTag("pl_piratewall101");
 object oWallB=GetObjectByTag("pl_piratewall102");
 object oWallC=GetObjectByTag("pl_piratewall103");
 object oWallD=GetObjectByTag("pl_piratewall104");
 object oWallE=GetObjectByTag("pl_piratewall105");
 object oWallF=GetObjectByTag("pl_piratewall106");
 object oWallG=GetObjectByTag("pl_piratewall107");
 object oWallH=GetObjectByTag("pl_piratewall108");
 object oWallI=GetObjectByTag("pl_piratewall109");
 object oWallJ=GetObjectByTag("pl_piratewall110");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_pirate");

 if (!GetIsPC(oPC))
  return;

 if (nDone==0)
  {
   DelayCommand(1.5,AssignCommand(oToth,SpeakString("Enemies! Fight them, I will go summon reinforcements.")));
   DelayCommand(2.5,AssignCommand(oToth,ActionMoveToObject(oRunB,TRUE)));
   DelayCommand(3.0,AssignCommand(oToth,ActionMoveToObject(oRunA,TRUE)));
   DelayCommand(4.0,AssignCommand(oZar,SpeakString("That minotaur captain is getting away. We should chase him down when we have the chance.")));
   DestroyObject(oToth,13.0);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",1);
  }

 if (nJournal > 3 && nDone==1)
  {
   DestroyObject(oWallA);
   DestroyObject(oWallB);
   DestroyObject(oWallC);
   DestroyObject(oWallD);
   DestroyObject(oWallE);
   DestroyObject(oWallF);
   DestroyObject(oWallG);
   DestroyObject(oWallH);
   DestroyObject(oWallI);
   DestroyObject(oWallJ);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",2);
  }
}
