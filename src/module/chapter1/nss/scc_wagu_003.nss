#include "nw_i0_tool"

int StartingConditional()
{
 if(HasItem(GetPCSpeaker(), "elixheal001"))
        return TRUE;

    return FALSE;
}
