{ RDA Altium AI - enumerate available libraries
  Read-only diagnostic for Altium Designer 25.x.
  Does not install or modify libraries and does not place components.
}

Procedure RDA_ListAvailableLibraries;
Var
    IntMan : IIntegratedLibraryManager;
    I      : Integer;
    N      : Integer;
    Msg    : String;
Begin
    IntMan := IntegratedLibraryManager;
    If IntMan = Nil Then
    Begin
        ShowMessage('ERROR: Integrated Library Manager is not available.');
        Exit;
    End;

    N := IntMan.AvailableLibraryCount;
    Msg := 'Available libraries: ' + IntToStr(N) + #13#13;

    For I := 0 To N - 1 Do
        Msg := Msg + IntToStr(I + 1) + '. ' +
               IntMan.AvailableLibraryPath(I) + #13;

    If N = 0 Then
        Msg := Msg + 'No file-based libraries are currently available.';

    ShowMessage(Msg);
End;
