int StartingConditional()
{
 string sID=GetStringRight(GetTag(OBJECT_SELF),1);
 int nRnd=Random(5)+1;

 if (sID=="1" || sID=="3" || sID=="5" || sID=="7")
    return TRUE;

  return FALSE;
}
