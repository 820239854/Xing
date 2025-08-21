/* ========================================================================
   $File: win32_handmade.cpp$
   $Date: $
   $Revision: $
   $Creator: Xing (Learning from Casey Muratori) $
   $Notice: Learning implementation based on Handmade Hero $
   ======================================================================== */

#include <windows.h>

int CALLBACK
WinMain(HINSTANCE hInstance,
        HINSTANCE hPrevInstance,
        LPSTR lpCmdLine,
        int nCmdShow)
{
    MessageBoxA(0, "This is my Handmade Hero learning journey!", "Handmade Hero Learning",
                MB_OK|MB_ICONINFORMATION);
    
    return(0);
}