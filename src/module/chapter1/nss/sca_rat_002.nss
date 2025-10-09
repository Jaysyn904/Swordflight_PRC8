void main()
{
 object oTrash=GetNearestObjectByTag("sewertrash002");
 object oNote=GetNearestObjectByTag("swrratnote001");

 CreateItemOnObject("nw_it_gem003",oTrash,1);
 CreateItemOnObject("nw_it_gem010",oTrash,1);
 SetMapPinEnabled(oNote,1);
}
