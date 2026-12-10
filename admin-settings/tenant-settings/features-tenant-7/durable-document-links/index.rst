Durable document links
=======================

A link to a document normally stops working when the document is renamed or moved. The durable document link features keep these links working. They are tenant features, found under **Tenant > Features**, in the **System** category. Activating them requires the Tenant Administrator role.

There are three features. They provide different functionality, and the more a feature can do, the more permissions it needs. Omnia does not stop you from activating more than one, but the intention is to activate only the one that matches your needs.

Which feature to activate
**************************

+ Activate **Document durable Link** if you only link to Office documents and only need the links to survive a rename or a move within the same SharePoint site. It needs the smallest permission.
+ Activate **Durable document links - Omnia connected sites** if you also link to PDF files, and the documents are stored in sites connected to Omnia.
+ Activate **Durable document links - all SharePoint sites** if you also link to PDF files, and the documents can be stored in any SharePoint site in the tenant. It needs the broadest permissions.

Compare the features
**********************

.. list-table::
   :header-rows: 1
   :widths: 22 26 26 26

   * -
     - Document durable Link
     - Durable document links - Omnia connected sites
     - Durable document links - all SharePoint sites
   * - Documents covered
     - Office documents only. PDF files and other file types are not covered.
     - Office documents and PDF files.
     - Office documents and PDF files.
   * - Sites covered
     - The site the document is stored in.
     - Only sites connected to Omnia (see below).
     - Any SharePoint site in the tenant.
   * - How the link works
     - Omnia stores SharePoint's own ID-based address for the document.
     - For PDF files, Omnia saves its own link and finds the document's current location each time the link is opened. Office documents use SharePoint's ID-based address.
     - As for connected sites, in any site in the tenant.
   * - Permissions needed (delegated)
     - Microsoft Graph: ``Files.Read``
     - Microsoft Graph and SharePoint: ``Sites.Selected``. ``Sites.Read.All``, ``Sites.FullControl.All``, ``AllSites.Read`` and ``AllSites.FullControl`` are accepted instead when already granted. Durable links are still limited to connected sites.
     - Microsoft Graph: ``Sites.Read.All``. SharePoint: ``AllSites.Read``. ``Sites.FullControl.All`` and ``AllSites.FullControl`` are accepted instead when already granted.

The permissions are delegated, which means that Omnia uses them on behalf of the signed-in user. Access never exceeds what that user can open. Readers who have no access to a document are refused by SharePoint as usual.

Document durable Link
**********************

This is the original feature. It keeps links to Office documents working after the document is renamed or moved within the same SharePoint site.

When an editor picks an Office document in the link picker, Omnia asks SharePoint for the document's ID-based address and stores it in the page. Opening the link makes no call to Omnia.

Links to PDF files and other file types, and documents moved to another site, are not covered. Use one of the other two features for PDF files.

Permission needed: Microsoft Graph delegated ``Files.Read``. Omnia uses it when an editor picks a document, on behalf of that editor, to read the document's ID-based address.

Durable document links - Omnia connected sites
***********************************************

This feature also covers PDF files, but only for documents stored in SharePoint sites connected to Omnia. These are sites where Omnia has been granted access:

+ publishing and community sites
+ controlled document and process libraries
+ teamwork sites with scheduled synchronization

For a PDF file, Omnia saves its own link. Each time the link is opened, Omnia finds the document's current location and opens it with the reader's own SharePoint access. The link keeps working if the document is renamed or moved within the site, and if the address of the site changes. A document that has been moved to another site is not found. Office documents keep SharePoint's ID-based address, as for Document durable Link.

Documents stored in other sites are saved as normal links, and these stop working if the document is moved.

Permission needed: ``Sites.Selected``, for both Microsoft Graph and SharePoint. Omnia then has access only to the sites it has been granted. If broader permissions (``Sites.Read.All``, ``Sites.FullControl.All``, ``AllSites.Read`` or ``AllSites.FullControl``) are already granted, they are accepted instead, but durable links are still limited to connected sites.

Durable document links - all SharePoint sites
**********************************************

This feature works as the connected sites feature, but for any SharePoint site in the tenant. Use it instead of the connected sites feature when the documents that editors link to are stored outside connected sites. Documents outside the tenant's SharePoint sites, for example in OneDrive, are saved as normal links.

Permissions needed: Microsoft Graph delegated ``Sites.Read.All`` and SharePoint delegated ``AllSites.Read``. ``Sites.FullControl.All`` and ``AllSites.FullControl`` are accepted instead when already granted.

**Note!** Once granted, the Microsoft Graph permission applies to all of Omnia's delegated Microsoft Graph requests, not only to durable links. Consider this before you activate the feature.

If more than one feature is activated
***************************************

The three features are independent of each other. None of them requires or excludes another. If you activate more than one:

+ Omnia uses the widest site coverage of the activated features. If the all sites feature is activated, it applies, whether or not the connected sites feature is also activated.
+ PDF files are covered as soon as the connected sites feature or the all sites feature is activated. Document durable Link alone does not cover PDF files.
+ Every activated feature needs its own permissions to be granted. That is why you should activate only the feature that matches your needs.

Activate a feature
*******************

1. In Omnia Admin, open **Tenant > Features**.
2. Under **System**, expand the feature you want.
3. Activate the feature and complete the consent for the permissions it needs.

You can follow the consent status in :doc:`Azure AD permissions </admin-settings/tenant-settings/system/azure-ad-permissions/index>`.

What editors need to know
***************************

A link is made durable when an editor picks the document in the link picker, in edit mode. Links that were saved before a feature was activated stay normal links. To make them durable, the editor picks the document again, once a feature is activated.

For PDF files, the durable link is used when the document is opened in the browser. If the link is set to download the document, or to open it in the application, no Omnia link is used.

If a link that was saved while a feature was active is opened after the feature is deactivated, Omnia still tries to find the document, but only in sites connected to Omnia.

If Omnia can't find the document, for example because it has been deleted or moved out of its site, the reader sees the message "The document could not be found. It may have been deleted or moved." A reader who is not allowed to open the document sees the message "You don't have permission to open this document."

For information about picking documents, see :doc:`Add link </general-assets/add-link/index>`.
