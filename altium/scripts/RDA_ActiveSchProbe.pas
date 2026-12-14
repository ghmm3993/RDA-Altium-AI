{ RDA Altium AI - active schematic probe
  Target: Altium Designer 25.x
  Read-only: does not create, modify, or save design objects.
}

Procedure RDA_ActiveSchProbe;
Var
    SchDoc : ISch_Document;
    Msg    : String;
Begin
    Msg := 'RDA Altium AI - Schematic Probe' + #13#13;

    If SchServer = Nil Then
    Begin
        ShowMessage(Msg + 'Schematic server is not available.');
        Exit;
    End;

    SchDoc := SchServer.GetCurrentSchDocument;
    If SchDoc = Nil Then
    Begin
        ShowMessage(Msg + 'No active schematic document.' + #13 +
                    'Open the project SchDoc tab, then run this probe again.');
        Exit;
    End;

    Msg := Msg + 'Active schematic: ' + SchDoc.DocumentName + #13;
    Msg := Msg + 'Result: active schematic document detected.' + #13#13;
    Msg := Msg + 'This probe is read-only; no design objects were changed.';

    ShowMessage(Msg);
End;
