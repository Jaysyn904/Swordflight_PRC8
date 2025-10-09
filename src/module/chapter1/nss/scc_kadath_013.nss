int StartingConditional()
{
 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "kadartifact001")))
     return TRUE;

 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "kadartifact002")))
     return TRUE;

 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "kadartifact003")))
     return TRUE;

 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "kadartifact004")))
     return TRUE;

 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "kadartifact005")))
     return TRUE;

 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "kadartifact006")))
     return TRUE;

 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "kadartifact007")))
     return TRUE;

 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "kadartifact008")))
     return TRUE;

 return FALSE;
}
