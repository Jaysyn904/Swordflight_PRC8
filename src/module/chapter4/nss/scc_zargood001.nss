int StartingConditional()
{
 object oZar=GetObjectByTag("zarala001");
 int nAlign=GetAlignmentGoodEvil(oZar);

 if (nAlign==ALIGNMENT_GOOD)
  return TRUE;

 return FALSE;
}
