codeunit 50145 "Contact Business Relation No."
{
    [EventSubscriber(ObjectType::Table, Database::Contact, 'OnBeforeCreateCustomer', '', false, false)]
    local procedure OnBeforeCreateCustomer(var Contact: Record Contact; var CustomerNo: Code[20]; var IsHandled: Boolean)
    begin
        GuardCustomerCanUseContactNo(Contact);
        CustomerNo := Contact."No.";
    end;

    [EventSubscriber(ObjectType::Table, Database::Contact, 'OnBeforeCreateVendor', '', false, false)]
    local procedure OnBeforeCreateVendor(var Contact: Record Contact; var VendorNo: Code[20]; var IsHandled: Boolean)
    begin
        GuardVendorCanUseContactNo(Contact);
        VendorNo := Contact."No.";
    end;

    [EventSubscriber(ObjectType::Table, Database::Contact, 'OnCreateCustomerFromTemplateOnBeforeInitCustomerNo', '', false, false)]
    local procedure OnCreateCustomerFromTemplateOnBeforeInitCustomerNo(var Customer: Record Customer; var Contact: Record Contact; CustomerTempl: Record "Customer Templ."; var IsHandled: Boolean)
    begin
        AssignContactNoToCustomer(Customer, Contact);
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::Contact, 'OnCreateCustomerFromTemplateOnBeforeCustomerInsert', '', false, false)]
    local procedure OnCreateCustomerFromTemplateOnBeforeCustomerInsert(var Cust: Record Customer; CustomerTemplate: Code[20]; var Contact: Record Contact)
    begin
        AssignContactNoToCustomer(Cust, Contact);
    end;

    [EventSubscriber(ObjectType::Table, Database::Contact, 'OnCreateVendorFromTemplateOnBeforeInitVendorNo', '', false, false)]
    local procedure OnCreateVendorFromTemplateOnBeforeInitVendorNo(var Vendor: Record Vendor; var Contact: Record Contact; VendorTempl: Record "Vendor Templ."; var IsHandled: Boolean)
    begin
        AssignContactNoToVendor(Vendor, Contact);
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::Contact, 'OnBeforeVendorInsert', '', false, false)]
    local procedure OnBeforeVendorInsert(var Vend: Record Vendor; var Contact: Record Contact; VendorTemplateCode: Code[20])
    begin
        AssignContactNoToVendor(Vend, Contact);
    end;

    local procedure AssignContactNoToCustomer(var Customer: Record Customer; Contact: Record Contact)
    begin
        GuardCustomerCanUseContactNo(Contact);

        Customer."No." := Contact."No.";
        Customer."No. Series" := '';
    end;

    local procedure AssignContactNoToVendor(var Vendor: Record Vendor; Contact: Record Contact)
    begin
        GuardVendorCanUseContactNo(Contact);

        Vendor."No." := Contact."No.";
        Vendor."No. Series" := '';
    end;

    local procedure GuardCustomerCanUseContactNo(Contact: Record Contact)
    var
        ExistingCustomer: Record Customer;
    begin
        if Contact."No." = '' then
            Error('The contact must have a number before it can be converted to a customer.');

        if ExistingCustomer.Get(Contact."No.") then
            Error('A customer with No. %1 already exists. The contact cannot be converted using the same number.', Contact."No.");

        GuardContactBusinessRelationDoesNotExist(Contact, "Contact Business Relation Link To Table"::Customer);
    end;

    local procedure GuardVendorCanUseContactNo(Contact: Record Contact)
    var
        ExistingVendor: Record Vendor;
    begin
        if Contact."No." = '' then
            Error('The contact must have a number before it can be converted to a vendor.');

        if ExistingVendor.Get(Contact."No.") then
            Error('A vendor with No. %1 already exists. The contact cannot be converted using the same number.', Contact."No.");

        GuardContactBusinessRelationDoesNotExist(Contact, "Contact Business Relation Link To Table"::Vendor);
    end;

    local procedure GuardContactBusinessRelationDoesNotExist(Contact: Record Contact; LinkToTable: Enum "Contact Business Relation Link To Table")
    var
        ContactBusinessRelation: Record "Contact Business Relation";
    begin
        ContactBusinessRelation.SetRange("Contact No.", Contact."No.");
        ContactBusinessRelation.SetRange("Link to Table", LinkToTable);

        if not ContactBusinessRelation.IsEmpty() then
            Error('Contact %1 already has a %2 business relation.', Contact."No.", LinkToTable);
    end;

}
