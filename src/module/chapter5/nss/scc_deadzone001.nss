int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(oPC);
 int nDead=GetLocalInt(oArea,"DEADMAGIC");

 if (nDead==TRUE)
  return TRUE;

 return FALSE;
}
