{ RDA Altium AI - read-only project probe
  Target: Altium Designer 25.x
  Purpose: report the focused project and its physical documents.
  This script does not create, modify, compile, or save design documents.
}

Procedure RDA_ProjectProbe;
Var
    WorkSpace : IWorkSpace;
    Project   : IProject;
    Doc       : IDocument;
    I         : Integer;
    Report    : String;
Begin
    Report := 'RDA Altium AI - Project Probe' + #13#13;

    WorkSpace := GetWorkSpace;
    If WorkSpace = Nil Then
    Begin
        ShowMessage(Report + 'Workspace not available.');
        Exit;
    End;

    Project := WorkSpace.DM_FocusedProject;
    If Project = Nil Then
    Begin
        ShowMessage(Report + 'No focused project. Click the test project in the Projects panel and run again.');
        Exit;
    End;

    Report := Report + 'Project: ' + Project.DM_ProjectFileName + #13;
    Report := Report + 'Project path: ' + Project.DM_ProjectFullPath + #13;
    Report := Report + 'Physical document count: ' + IntToStr(Project.DM_PhysicalDocumentCount) + #13#13;

    For I := 0 To Project.DM_PhysicalDocumentCount - 1 Do
    Begin
        Doc := Project.DM_PhysicalDocuments(I);
        If Doc <> Nil Then
            Report := Report + IntToStr(I + 1) + '. ' + Doc.DM_FullPath + #13;
    End;

    ShowMessage(Report);
End;
