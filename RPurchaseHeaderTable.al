table 50113 RPurchaseHeaderTable
{
    DataClassification = ToBeClassified;
    LookupPageId = RPurchaseHeaderList;

    fields
    {
        field(1; VDocId; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; VendorId; Code[20])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Vendor.get(VendorId);
                Vendor.TestField(IsBlocked, false)

            end;
        }
        field(3; OrderDate; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(4; TotalAmount; Decimal)
        {
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = Sum("RPurchaseLineTable".LineAmount where(DocumentNo = field(VDocId)));
        }
        field(5; Type; Enum RHeaderEnum)
        {
            DataClassification = ToBeClassified;
        }
        field(6; ExternalDocumentNo; Text[100])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                validateExternalDocumentNo: Codeunit Codeunit_vendorPost;
            begin
                validateExternalDocumentNo.OpenExternalDocument(Rec);
                validateExternalDocumentNo.postedExternalDocument(Rec);
            end;
        }
        field(7; "No Series"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; VDocId)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
        Vendor: Record RVendorTable;

    trigger OnInsert()
    var
        NoSeries: Codeunit "No. Series";
        SetupSeries: Record RSetupTable;
    begin
        if VDocId = '' then begin
            SetupSeries.Get();
            SetupSeries.TestField(VDocId);
            "No Series" := SetupSeries.VDocId;
            VDocId := NoSeries.GetNextNo("No Series");
        end;
    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

    procedure AssistEdit(OldPurchase: Record RPurchaseHeaderTable): Boolean
    var
        Document: Record RPurchaseHeaderTable;
        NoSeries: Codeunit "No. Series";
        SetupSeries: Record RSetupTable;
    begin
        Document := Rec;
        SetupSeries.Get();
        SetupSeries.TestField(VDocId);
        if NoSeries.LookupRelatedNoSeries(SetupSeries.DocId, OldPurchase."No Series", Document."No Series") then begin
            Document.VDocId := NoSeries.GetNextNo(Document."No Series");
            Rec := Document;
            exit(true);
        end;
    end;

}
