Add link
===========================================

You can use this asset to add a link to a page or document in the tenant, or create a custom link to any web page. A mailto link can be created using a custom link. Anchors are supported and can be used here, in a Custom link. 

.. image:: add-link-v75.png

In Omnia 7.12 and later, SharePoint page categories and user links can be available here. Here's an example from a test environment with two categories, simply called SP PAGES and SP PAGES 2:

.. image:: add-link-v712.png

For SharePoint pages to available here, it must be set up in Omnia admin, see: :doc:`SharePoint page picker settings </admin-settings/business-group-settings/settings/sharepoint-page-picker/index>`

If no SharePoint categories are set up, the option is simply not shown. For information about user links, see below.

Custom link
************
The following settings are available:

+ **URL**: Paste or type the URL (link) in this field. 
+ **Title**: Type a text to be shown for the clickable link.
+ **Anchor name**: To create a custom link to an anchor, type the anchor name in this field.
+ **Open in new window**: If the link should be opened in a new window, select this option. If not selected the link opens in the same window.
+ **Icon**: In most cases, an icon will be shown for each link. When adding a link in a text block, icons are mot available. If you select "Automatic" the system will select the icon. Choosing "Built-in" you can select an icon from either "Font Awesome", "Microsoft" or "Flags", see below. If you select "Custom" you can use any image as an icon.

For information on how to use anchors, see: :doc:`Using anchors </general-assets/using-anchors/index>`

**Note!** When linking to an anchor you must always start by selecting the page the anchor is on.

Here are some examples of Font Awesome icons:

.. image:: font-awesome-new.png

Here are some examples of Microsoft icons:

.. image:: fabric-new.png

If you select "Flags" you can add a colored flag as an icon, for example:

.. image:: flags-new.png

Save after each link added.

Page
******
To add a link to a page, do the following:

1. Select Publishing app, if needed.

.. image:: add-link-page-1-v75.png

2. Select page collection. 

.. image:: add-link-page-v75.png

If the page collection isn't present in the list, select "Others..." so you can add the URL to any page collection.

.. image:: select-other-v75.png

3. As the next step, navigate to the page and select it. Here's an example:

.. image:: add-link-page-example-v75.png

4. Then use the options as above (Title, Open in new window and Icon).

5. Save after each page link added.

Note that you can also link to an anchor on a page, see above for more information. Anchors can be created by authors in any parts of text on a page, can be set for block headings and are automatically created for sections, steps and accordion sections.

Document
*********
Picking documents here is very similar to using the document picker, but there are som differences. Just as for the document picker, the way you can search and browse for documents depends on settings in Omnia admin. Here's an example:

.. image:: link-picker-documents-1.png

Use the document picker this way:

1. Select tab if more than one is shown.
2. Select a document.
3. Click "OK".

If the list is long, use the navigation at the bottom of the page to go between pages:

.. image:: link-picker-documents-2.png

Depending on settings, a search can be available, and it can also be possible to filter the list on a property, in the example above on document owner. It's also possible to set a date interval for when the document was updated. 

The section to the right is not found in the document picker, they are available in other places, for example in the settings for a document rollup. 

+ **Title**: You can set a title (name) for the link using this field.
+ **Open in browser**: If the document should be opened in the browser, and not in an application on the user's computer, select this option.
+ **Open in brower (New tab)**: As above but also opened in a new tab.
+ **Download**: If it should be possible to download the document from the link, select this option. Note that other settings in the system may prevent download.
+ **Icon**: If you would like to add an icon to the link, use these settings.

Links to documents can keep working after the document is renamed or moved, if a durable document link feature is activated in Omnia admin. See :doc:`Durable document links </admin-settings/tenant-settings/features-tenant-7/durable-document-links/index>`.

User
*****
In Omnia 7.12 and later it can be possible to link to a colleagues user profile:

.. image:: link-picker-user.png

When you click to open the list, the people picker is available, see: :doc:`Using the people picker </general-assets/using-people-picker/index>`

When you have selected a colleague, the person's name is displayed in the "Title" field. This becomes the title of the clickable link. It can be edited if needed.

Settings for the document picker
-----------------------------------
Settings for the document picker is found in the business Profile. As stated above, these settings is also used here. See: :doc:`Document picker settings </admin-settings/business-group-settings/settings/document-picker/index>`

