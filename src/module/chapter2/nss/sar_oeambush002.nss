void main()
{
 object oPC=GetEnteringObject();
 int nAmbush=GetLocalInt(GetModule(),"AMBUSHB")+1;
 int nRnd=Random(3)+1;
 object oEncA=GetObjectByTag("encspec_beetle001");
 object oEncB=GetObjectByTag("encspec_gelcube001");
 object oEncC=GetObjectByTag("encspec_wererat001");
 object oEncD=GetObjectByTag("encspec_rat001");
 int nDone=GetLocalInt(OBJECT_SELF,"SETDONE");

 if (!GetIsPC(oPC))
  return;

 DelayCommand(3.5,FloatingTextStringOnCreature("You hear strange noises ahead as you pass through this section of the sewers on the way to your destination. You suspect that you should be on your guard here.",oPC));

 if (nDone==FALSE)
  {
  switch (nRnd)
   {
    case 1:
    SetEncounterActive(TRUE,oEncA);
    break;

    case 2:
    SetEncounterActive(TRUE,oEncB);
    break;

    case 3:
    SetEncounterActive(TRUE,oEncC);
    SetEncounterActive(TRUE,oEncD);
    break;
   }

   SetLocalInt(OBJECT_SELF,"SETDONE",TRUE);
  }
}
