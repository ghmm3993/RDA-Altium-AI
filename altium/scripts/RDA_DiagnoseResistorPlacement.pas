{ RDA Altium AI - diagnostic resistor placement
  Target: Altium Designer 25.x
  Run only in the disposable RDA_AI_TEST project.
  This script attempts one placement and reports the actual Boolean result.
}

Procedure RDA_DiagnoseResistorPlacement;
Var
    SchDoc   : ISch_Document;
    IntMan   : IIntegratedLibraryManager;
    I        : Integer;
    LibCount : Integer;
    LibPath  : String;
    Found    : Boolean;
    Placed   : Boolean;
    Report   : String;
Begin
    If SchServer = Nil Then
    Begin
        ShowMessage('ERROR: Schematic server is not available.');
        Exit;
    End;

    SchDoc := SchServer.GetCurrentSchDocument;
    If SchDoc = Nil Then
    Begin
        ShowMessage('ERROR: No active schematic. Open the .SchDoc tab first.');
        Exit;
    End;

    IntMan := IntegratedLibraryManager;
    If IntMan = Nil Then
    Begin
        ShowMessage('ERROR: Integrated Library Manager is not available.');
        Exit;
    End;

    LibCount := IntMan.InstalledLibraryCount;
    Report := 'RDA placement diagnostic' + #13#13 +
              'Active sheet: ' + SchDoc.DocumentName + #13 +
              'Installed libraries: ' + IntToStr(LibCount) + #13;
    Found := False;
    Placed := False;
    LibPath := '';

    For I := 0 To LibCount - 1 Do
    Begin
        If Pos('Miscellaneous Devices.IntLib',
               IntMan.InstalledLibraryPath(I)) > 0 Then
        Begin
            LibPath := IntMan.InstalledLibraryPath(I);
            Found := True;
            Break;
        End;
    End;

    If Not Found Then
    Begin
        Report := Report + #13 +
          'RESULT: target library is NOT installed.' + #13 +
          'No component placement was attempted.' + #13 +
          'Next step: inspect/install a suitable library.';
        ShowMessage(Report);
        Exit;
    End;

    Report := Report + 'Library found: ' + LibPath + #13;
    Placed := IntMan.PlaceLibraryComponent(
        'Res2',
        LibPath,
        'ModelType=SIM|ModelParameterName0=Value|' +
        'ModelParameterValue0=1K|Orientation=1|' +
        'Location.X=10000000|Location.Y=20000000'
    );

    SchDoc.GraphicallyInvalidate;

    If Placed Then
        Report := Report + #13 + 'RESULT: PlaceLibraryComponent returned TRUE.'
    Else
        Report := Report + #13 + 'RESULT: PlaceLibraryComponent returned FALSE.';

    Report := Report + #13 +
      'Check the active sheet for the resistor. Save only the test project if it appears.';
    ShowMessage(Report);
End;
