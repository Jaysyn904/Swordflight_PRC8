void main()
{
 object oPC=GetEnteringObject();
 object oTaras=GetObjectByTag("taras001");
 int nDoneA=GetLocalInt(OBJECT_SELF,"ENTRANCE");
 int nDoneB=GetLocalInt(OBJECT_SELF,"IMPDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDoneA==FALSE)
  {
   DelayCommand(1.0,FloatingTextStringOnCreature("As you enter this house, you see broken furniture strewn about and hear strange noises coming from further in.",oPC));
   SetLocalInt(OBJECT_SELF,"ENTRANCE",TRUE);
  }

 if (nDoneB==TRUE)
  {
   DestroyObject(oTaras);
  }
}
