{ RDA Altium AI - controlled schematic placement test
  Target: Altium Designer 25.x
  This test places one resistor from the standard integrated library
  onto the ACTIVE schematic document in the RDA_AI_TEST project.
  Run only in the disposable test project, never on the production design.
}

Procedure RDA_PlaceTestResistor;
Var
    SchDoc : ISch_Document;
Begin
    If SchServer = Nil Then
    Begin
        ShowMessage('RDA test: schematic server is not available.');
        Exit;
    End;

    SchDoc := SchServer.GetCurrentSchDocument;
    If SchDoc = Nil Then
    Begin
        ShowMessage('RDA test: open the test SchDoc and make it active first.');
        Exit;
    End;

    If IntegratedLibraryManager = Nil Then
    Begin
        ShowMessage('RDA test: Integrated Library Manager is not available.');
        Exit;
    End;

    IntegratedLibraryManager.PlaceLibraryComponent(
        'Res2',
        'Miscellaneous Devices.IntLib',
        'ModelType=SIM|ModelParameterName0=Value|' +
        'ModelParameterValue0=1K|Orientation=1|' +
        'Location.X=10000000|Location.Y=20000000'
    );

    SchDoc.GraphicallyInvalidate;
    ShowMessage(
        'RDA test: placement command sent.' + #13#13 +
        'Check whether one resistor appears on the active schematic.' + #13 +
        'If it appears, save only the TEST project.'
    );
End;
