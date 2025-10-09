void main()
{
 int nEvent = GetUserDefinedEventNumber();
 object oCntrl=GetObjectByTag("pl_batzu001");
 object oPC=GetFirstPC();

 if (nEvent==100)
  {
   AdjustReputation(oPC,oCntrl,-100);
   //SetLocalInt(OBJECT_SELF,"HOSTILE",TRUE);
  }
}
