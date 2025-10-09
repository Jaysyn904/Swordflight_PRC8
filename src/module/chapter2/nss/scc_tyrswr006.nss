int StartingConditional()
{
 int nTalk=GetLocalInt(GetArea(OBJECT_SELF),"TYRSWRTALK");

 if (nTalk==TRUE)
  return TRUE;

 return FALSE;
}
