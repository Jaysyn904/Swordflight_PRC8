int StartingConditional()
{
 int nLetter=GetLocalInt(OBJECT_SELF,"LETTER");

 if(nLetter >= 3)
     return TRUE;

 return FALSE;
}
