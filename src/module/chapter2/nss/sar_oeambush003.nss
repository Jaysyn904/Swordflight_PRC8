void main()
{
 object oPC=GetEnteringObject();
 int nRnd=Random(2)+1;
 object oEncA=GetObjectByTag("encspec_blzorc001");
 object oEncB=GetObjectByTag("encspec_ogre001");
 object oEncC=GetObjectByTag("encspec_goblinoid001");
 object oEncD=GetObjectByTag("encspec_giant001");
 int nDone=GetLocalInt(OBJECT_SELF,"SETDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==FALSE)
  {
  switch (nRnd)
   {
    case 1:
    SetEncounterActive(TRUE,oEncA);
    SetEncounterActive(TRUE,oEncB);
    DelayCommand(3.5,FloatingTextStringOnCreature("As you travel along this road on the way to your destination, you hear voices ahead speaking Orcish. You may have to fight your way through a raiding party.",oPC));
    break;

    case 2:
    SetEncounterActive(TRUE,oEncC);
    SetEncounterActive(TRUE,oEncD);
    DelayCommand(3.5,FloatingTextStringOnCreature("As you travel along this road on the way to your destination, you hear voices ahead speaking in the Goblin Tongue. You may have to fight your way through a raiding party.",oPC));
    break;
   }

   SetLocalInt(OBJECT_SELF,"SETDONE",TRUE);
  }
}
