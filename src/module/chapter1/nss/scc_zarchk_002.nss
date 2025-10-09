//Check if Zarala is dead and so unable to participate in the conversation.
int StartingConditional()
{
 object oZar=GetNearestObjectByTag("zarala001");
 int nZar=GetLocalInt(GetModule(),"ZARALA");

 if (GetIsObjectValid(oZar) && !GetIsDead(oZar) && nZar >= 1)
  return FALSE;

 return TRUE;
}
