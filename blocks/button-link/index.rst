Action button
=========================================

Use this block to add one or more actions activated by buttons on a page.

All actions that can be added to an action menu can also be added as an action button. Using this block you can create access to these actions the way that suits your organization.

The following actions are available to add as a button:

+ Add as favourite
+ Add to My calendar
+ Create app
+ Create document
+ Create form
+ Create page
+ Event management
+ Export process
+ Invite co-authors
+ Like
+ Link
+ My links
+ My subscriptions
+ Notification panel
+ Omnia admin
+ Page feedback
+ Print (Omnia 7.11 and later)
+ Process feedback
+ Quick search
+ Share
+ Sign-off requests
+ Statistics export (Omnia 7.11 and later)
+ Strenghten profile
+ Strengthen profile (Classic)
+ Subscribe
+ Teamwork navigation
+ Tutorial

Settings
***********
The following settings are available:

.. image:: action-button-v7-settings-78.png

The analytics option can be available, if analytics is active in the tenant. For more information, see below.

Button Style
--------------
These settings are available under STYLE (available to the right of GENERAL for most buttons, see image below):

.. image:: action-button-style-new.png

and these:

.. image:: action-button-style-2.png

+ **Button style**: You can select Depressed, Flat or Raised as the style. Note that a flat button doesn't have any background color, so the text should normally be black for a flat button.
+ **Size**: The size of the button can be small, medium or large.
+ **Round**: For round button edges, select this option.
+ **Outline**: For an outlined button, select this option. Note that the outline has the same color as the text, and there's no background color, so the text color should normally be black, if you select Outline.
+ **Fill**: If the button should fill the whole width of the block, select this option.
+ **Background color and Text color**: Choose colors here. Note the comments about Flat button style and Outline above.
+ **Icon Type**: To add an icon to the buttton, first select the icon type here.
+ **Icon**: When you have selected the icon type, select the icon in this list. The icon is placed to the left of the button text.
+ **Icon Alignment**: Select the alignment for the icon on the button.
+ **Text alignment**: Select the alignment for the text on the button.
+ **Text uppercase**: If you would like all text on the button to be uppercase, select this option.

Style
-------
These settings are available on the Style tab, below the Actions tab:

.. image:: action-button-style-v711.png

+ **Grouping type**: Here you can choose to group the buttons in the block, by selecting "Dropdown".
+ **Alignment**: Here you can set alignment for alla buttons in the block.

Analytics
----------
This option is available if Matomo analytics is used in the tenant.

.. image:: action-button-analytics-v711.png

If analytics data is collected by Matomo, navigation is always tracked. Here you can add different Matomo events for action buttons, to also be tracked. Also note that analytics data collecting must be on for the business profile for this to work.

When activated, the following can be set:

.. image:: action-button-analytics-activated-v711.png

For more information about how Matomo event tracking works and how to use the settings, see: :doc:`About Matomo event tracking </general-assets/about-matomo-event-tracking/index>`

Some settings are needed for every business profile where analytics data should be collected. More information is found here: :doc:`Analytics (Matomo) settings </admin-settings/business-group-settings/settings/analytics/index>`

Layout
----------
The LAYOUT tab contains general settings, see: :doc:`General block settings </blocks/general-block-settings/index>`

Write
-------
On this tab you decide if settings for the block (the buttons) should be available for editing in Write mode or not. 

.. image:: action-button-write-v711.png

Action button order
----------------------
With several buttons in the block you can decide the order. Click the left-most icon and use drag and drop.

.. image:: action-button-order.png

Edit an action button
-----------------------
To edit a button, click the pen. To delete a button, click the dustbin. 

When editing a button, the same settings as when you create a new button is available, see below.

Add an action button
***********************
Note that you can see a preview of the button/buttons in the block as you're working on it.

To add an action button in this block, do the following:

1. Open Actions.
2. Click ADD BUTTON.
3. Use the settings. Here's an example:

.. image:: action-button-v7-settings-v711.png

General
**********
Available settings differ depending on type of button chosen. The following settings are available for all types:

+ **Type**: Select type of button here. 
+ **Text**: Add text to be shown on the button.
+ **Tool tip**: Add the tool tip text for the button here. 

Available actions
*******************
The following actions can be added to the block:

Add as favourite
------------------
The purpose of this action is for the logged in user to add a favourites link for a page:

.. image:: action-button-favourite-v711.png

+ **Remove link**: When a favourites link has been added, the text on the button changes so the user can remove the page from the favourites list. Add that text here. 
+ **Category**: If the Favourite link should be added to a specific category, type the name of the category here. It can be a new or an existing category.

Add to My calendar
--------------------
Can be placed on any Omnia page. When a user clicks the button, an ics file for the page is created and downloaded to the user's Download folder. The ics file can then be added to the user's calendar. For events, or for som other use.

Settings specific for the button, which all are related to events, are the following:

.. image:: action-button-my-calendar-v711.png

Select property to be used for a description and information on location, event start and end or for an all day event.

Create app
------------
The purpose of this action is to make it possilble for users to create an Omnia app, just like the Create app block.

The following settings are available for this purpose (se above for the general ones):

.. image:: action-button-create-app-v75.png

+ **Dialog position**: Select position for the dialog that will open; Center or Right.
+ **Select app definition**: Select Publishing, Community or Teamwork.
+ **Select template to show**: When you have selected app definition, you can select the template(s) that should be available. A list of all available templates for the definition is shown. You select one or more templates there.

Create document
----------------
The purpose of this action is to make it possible to create a document. When the button is clicked, the Create new document wizard starts. See this page for more information:

:doc:`Using the Create new document wizard </working-with-documents/using-the-document-wizard/index>`

In  7.9 and earlier, only general settings are available.

In Omnia 7.10 and later, you can set available options for the Create new document dialog, for example if only certain document types, or only certain locations for saving a new document, should be available:

.. image:: create-document-settings.png

+ **Is controlled document**: If this option is active, only controlled documents can be created. If not active, only standard documents can be created.
+ **ADD DOCUMENT TYPE**: If "Is controlled document" is active, and just certain document types for controlled documents should be available, add them here. If you don't select anything, all document types for controlled documents will be available.
+ **ADD TEMPLATE**: If "Is controlled document" is NOT active, you can select just certain templates for standard documents to be available. If you don't select anything, all templates for standard documents will be available.
+ **ADD LOCATION**: If just certain locations for storing a document should be available, add them here. If you don't select anything, all locations that the user has permissions to use are available. 

Create form
--------------
The purpose of this button is to make it possible for app administrators to create a form on any page. Note that the administrator must be app administrator for the app where the form is created.

**Important note!** Forms created this way only exist within the app, they can not be found or edited using the form options for the business profile.

The following settings are available:

.. image:: create-form.png

+ **Scope**: Decide where the form should be available. Default is the current app.
+ **Type**: Here you can select the form type to be available to create. The types are set up in Omnia admin.

For an example of how creating a form from an action button may work for the user, see this page: :doc:`Creating a form using an action button </general-assets/creating-form-button/index>`

To be able to edit a form created from an action button, add a form rollup with a list view, somewhere in the app. This can be useful for newly created forms. Once users has started to register answers, only some aspects of the form can be edited.

Create page
-------------
Using this button the action Create page can be executed. The following settings are available (image from Omnia 7.12):

.. image:: action-button-create-page-v712.png

+ **Publishing app**: Select publishing app to create the new page in.
+ **Set default value from current page**: When you select theis option, also choose property in the field shown. When this is selected, the new page receives the value for this property from the current page.
+ **Disable redirect to created page**: Available in Omnia 7.11 and earlier. Normally when a page has been created, the new page is activated so the author can, for example, continue working on the content. If this isn't needed the process can be sonewhat faster if this option is selected.
+ **Navigation mode**: Available in Omnia 7.12 and later. This setting replaces the above setting and "Disable redirect to created page" now is one of the available options, together with "Navigate to Omnia page" and "Navigate to SharePoint full page". If the "Navigate to SharePoint full page" option is selected, the page will open in the full page experience in the SharePoint site where the page is created. More information can be found here: :doc:`The full page experience </use-omnia-in-sharepoint/full-page-experience/index>`
+ **Select page types**: Available in Omnia 7.12 and later. This option is shown when you have selected a specific page collection that has published page types. Select the page types to offer. If you leave the selection empty, all available page types in the page collection are offered. If only one page type is available, it is used automatically.
+ **Open in dialog**: Available in Omnia 7.12 and later, when "Disable redirect to created page" is selected for "Navigation mode". To keep the user on the current page, select a specific page collection in the settings for the button. With "Open in dialog" selected, the new page is then shown in a second dialog when it has been created, also if it is still a draft.
+ **Show edit**: Available when "Open in dialog" is selected. It is not selected by default. When this option is selected, a pencil is shown in the dialog for users who have permission to edit the page. The pencil opens the "Edit page" dialog, described here: :doc:`Page rollup </blocks/page-rollup/index>`, under "Edit a page from the dialog".
+ **Override default settings**: Available when "Open in dialog" is selected. Select this option to choose which properties supply the summary, content, image and date in the dialog. The options "Enable rich text", "Enable view button on dialog" and "Enable mention" are also listed here.

This image shows the settings with a page collection selected and "Open in dialog" and "Show edit" selected:

.. image:: action-button-create-page-dialog-712.png
   :alt: The settings for a Create page button, with a page collection, a page type, Open in dialog and Show edit selected.

Create and publish a page directly from the button
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In Omnia 7.12 and later, a button can be set up so a user creates and publishes a page in one step, without opening the page in the editor. The Create page action can be used in both Omnia and SharePoint. The user needs Author permission in the page collection. Set it up like this:

+ As a page collection administrator or publishing app administrator, select "Auto Publish" in the settings for the page collection. Select "Show Properties" if the user should fill in page properties. Publish the page collection settings. The button in the dialog for creating a page is then named "Publish", and the page is created and published when the user clicks it. If the page collection uses scheduling and its scheduling date is in the future, the button is named "Schedule" instead. See :doc:`Page collection settings </pages/page-collections/page-collection-settings/index>`.
+ If you use "Show Properties", select "Show in new page" in the page type for the properties to include, and publish the page type. Some properties may be hidden or read-only. See :doc:`Page type settings </pages/page-types/page-type-settings/index>`.
+ For the button, select the publishing app and a specific page collection. You can limit the page types. To stay on the current page after publishing, select "Disable redirect to created page" for "Navigation mode".

When the user clicks the button, the dialog can look like this:

.. image:: action-button-create-page-publish-712.png
   :alt: The dialog for creating a page, with a title filled in and the Publish and Cancel buttons.

Event management
------------------
Using this type you can add buttons for Event management actions:

.. image:: action-button-event-management-v75.png

+ **Button type**: Decide what this button will do; Sign up, Sign up other, Add to Outlook or Cancel/Leave:

+ Sign up: Used by the logged in user to register for an event. 
+ Sign up other: Used by the logged in user to register others - colleagues or external partners - for an event.
+ Add to Outlook: In the case event management is set up to use a specific calendar, this button can be added to make it possible for users to add the event to their personal calendar.
+ Cancel/Leave: Used by the logged in user to cancel the registration he or she has made in their own name, ie done by using the button "Sign up". In later Omnia version, this option has been renamed "Leave", meaning Leave the event, as it's a better description of what the result actually is.
+ Open Microsoft Teams meeting: If a Teams Meeting was created when the event was created, this button can be used to open that meeting. If no meeting has been created this option has no effect.

For more information about how the buttons work and more useful tips for event management, see: :doc:`Working with events </working-with-events/index>`

Export process
----------------
This button can be used to print a process. Must be used on a process page to work. See this page for more information: :doc:`Print a process </working-with-processes/print-process/index>`

Invite co-authors
-------------------
This action is available for authors in the action menu, when editing a page. It can also be added as an action button.

For more information, see: :doc:`Invite co-authors </pages/invite-co-authors/index>`

(Only general settings are available, see above).

Like
-------
Page likes and comments can be added as a block on a page, but the Like action can also be added as an action button:

.. image:: action-button-like-v75.png

+ **Unlike text**: When a user has liked a page, the text on the button changes to "Unlike". If you want some other unlike-text, edit the text here.
+ **Target**: Target can only be Page for now and is selected by default.

Link
------
Using this action a link action can be added, meaning a link can be opened:

.. image:: action-button-links-v711.png

+ **URL**: Type or paste the URL to go to when a user clicks the link. 
+ **Anchor name**: Type the anchor name in this field to create a link to an anchor, if needed.
+ **Target**: Choose how to open the link. Current (Navigate) means the same window. Current (Open) is used for pages with anonymous access. You can also choose "New window" and "Dialog".
+ **Close on click-out**: Shown when "Target-Dialog is selected. When this option is active, the dialog closes when the user clicks outside the dialog.
+ **Selected text color/Selected background color**: You know what to do here, if you don't want to use the default colors. 

**Note!** Dialog is not suitable for external links. Select "Current Window" or " New Window" for external links.

For more information about how to work with, and link to anchors, see: :doc:`Using anchors </general-assets/using-anchors/index>`

My links
---------
Using this action the logged in user's My links can be shown.

See this page for more information: :doc:`My links </user-options/my-links/index>`

(Only general settings are available, see above).

My subscriptions
------------------
My subscriptions is available in a person's "My profile" menu but can also be added as an action button.

See this page for more information: :doc:`My subscriptions </user-options/my-subscriptions/index>`

(Only general settings are available, see above).

Notification panel
--------------------
Using this action button a notification panel can be shown just like in the Notification panel block.

.. image:: action-button-notification-panel-v75-frame.png

The settings here are used the same way as in the block, see: :doc:`The Notification panel block </blocks/notification-panel/index>`

Omnia admin
-------------
If you need to add the possibility to go to Omnia admin through a button, for those with the right permissions, you can add it on any page through this block.

(Only general settings are available, see above).

Page feedback
----------------
This action makes it possible for a user to send feedback on a publishing page.

(Only general settings for the button are available, see above).

It works this way:

A user clicks the button, adds a feedback message and clicks SEND.

.. image:: action-button-feedback-send.png

Information about who the feedback is sent to is shown, for example:

.. image:: action-button-feedback-send-who.png

Unlike the Page feedback block (where the feedback can be accessed in the block in Write mode), the feedback sent this way is available in Design mode or Write mode, in the menu:

.. image:: action-button-feedback-menu.png

Here's and example:

.. image:: action-button-feedback-list.png

For this to work, "Receive Email" must be selected in the page contact property settings. 

Print
-----------
Using this action, the actual page can be printed. (Available in Omnia 7.11 and later).

Only general settings for the button are available, see above.

There are a number of print settings available for users, when this button is used, see this page: :doc:`Print a page </pages/print-page/index>`

Process Feedback
----------------------
This action makes it possible for a user to send feedback on a process page.

The feedback will be sent to the process owner and will be available in the teamsite where the process can be edited. Feedback can be accessed on the PUBLISHED tab using the menu option "Feedback". Also note that the button must be placed in a process context to work.

(Only general settings for the button are available, see above).

Quick search
---------------
Using this action quick search can be used as a button.

See above for general settings and style. The following search settings can be used for the button:

.. image:: quick-settings-1.png

+ **Inherit business profile settings**: An administrator can edit both quick search settings and advanced search settings in Omnia admin. If you would like to use them, just active this option and your done.

If you would like to set specific settings for this button, the quick search settings are these:

.. image:: quick-settings-2.png

You use these settings the same way as described on this page: :doc:`Quick search settings </admin-settings/business-group-settings/search/quick-search-612/index>`

The advanced search settings are almost the same, described here: :doc:`Advanced search settings </admin-settings/business-group-settings/search/advanced-search/advanced-search-612/index>`

Share
--------
Share can be available through the Likes and comments block, but can also be added as an action button:

.. image:: action-button-share-v75.png

+ **Share type**: Select in what way users should be able to share a link to this page; Email, Teams or Viva Engage (former Yammer).

**Note!** For sharing through Email to work, the recepient's account must be Email enabled.

Sign-off request
-----------------
Use this to add an action button for sign-off requests.

.. image:: action-button-sign-off-v75.png

+ **Type**: You can choose between "List of requested by me", "End-user sign-off" and "Create new request".

The "List of requested by me" displays all sign-off requests the logged in administrator has sent, indicating what has happened so far. Here's an example:

.. image:: requests-admin-list-v7.png

The colored dots indicates the number of answers: white for none, yellow for some and green for all that the request was sent to.

Also note the NEW REQUEST link at the bottom of the list. That link can be used do create a new sign-off request the same way as in Omnia admin, see the "Requests" link below.

An "End-user sign-off" button is used to make it possible for users to sign-off a page by clicking the button. If there is a sign-off request for a page, the button will be shown there, otherwise not.

The purpose of "Create new request" is to make it possible to create a new sign-off request on any page. When creating the button, select type of request that should be possible to create. The sign-off types are set up in Omnia admin, see: :doc:`Sign-off request types </admin-settings/tenant-settings/sign-off-requests-613/sign-off-types-613/index>`

A new request can be created the same way as described on this page: :doc:`Requests </admin-settings/tenant-settings/sign-off-requests-613/sign-off-request-requests-613/index>`

Statistics export
------------------
Available in Omnia 7.11 and later.

Using this button, an Excel file with decided statistics export can be created and downloaded.

As the first step in the settings, "Search statistics" must be selected as button type:

.. image:: statistics-button-button-type.png

Then scope can be selected and the statistics period (Days to look back) can be set:

.. image:: statistics-button-scope.png

Strengthen profile
----------------------
The button opens the user's profile card for editing. It belongs to the new user profile profile completion functionality, where the settings are done under User types. For more information, see the heading *User profile completion* on this page: :doc:`User types </admin-settings/tenant-settings/user-management/user-types/index>`

One way to use this button is to place it near the block "User profile progress", for a convenient way for the user to open the profile card for editing. For more information about that block, see: :doc:`User profile progress </blocks/user-profile-progress/index>`

(Only general settings for the button are available, see above).

Strengthen profile (Classic)
------------------------------
This button is used for the older strengthen profile functionality. 

Strengthen profile can be available as a (Classic) block, Profile completion. It can also be added as an action button.

It works the same way as in the Profile completion block: :doc:`The Profile completion block </blocks/user-profile-completion/index>`

(Only general settings for the button are available, see above).

Subscribe
-----------
This action can be added to the menu in a community but can also be added as a button on a page for a community or a publishing channel, with these settings:

.. image:: action-button-subscribe-v75.png

+ **Unsubscribe text**: A "Subscribe" button changes the text automatically when a user has clicked the button. Unsubscribe is suggested but you can change the text to something else.  
+ **Subscription scope**: Select the scope here, meaning what the user actually subscribes to; the page in a community (= all changes to the page, even comments and best reply for knowledge pages), the publishing app, meaing the community app (= all new pages in the app, but not changes to existing pages) or the page collection for the community (= all new pages in the page collection, but not changes to existing pages). The scope can also be a publishing channel.
+ **Publishing channel**: If publishing channel was set as scope, use this list to select channel.

**Note!** Regarding publishing apps - subscription is only meant to be used in communities. For more information, see: :doc:`Subscriptions in Communities </using-communities/subscriptions/index>`

Teamwork navigation
---------------------
The purpose of this button is to create a teamwork navigation, like the one that can be availble from the workspace header.

.. image:: teamwork-navigation-button-all-v75-frame.png

You can add categories (tabs) to display and you can work with a number of details for what is actually shown under each category. Using the option "Create teamwork" you can decide if it should be possible to create an app from here, and how it will work in that case.

Note that a category is basically a team collaboration rollup, so if you think along this line when you edit the settings for a category, you're on the right track.

You can add categories this way:

+ Click ADD.

The following settings are available:

.. image:: teamwork-navigation-button-add-settings-v7.png

These are the same settings as used when editing header settings for workspace. See the heading "Teamwork navigation - additional settings" on this page for more information: :doc:`Header for workspace </admin-settings/business-group-settings/workplace/header/index>`

The following is available under "Create teamwork":

.. image:: teamwork-navigation-button-add-create-v75.png

+ **Show Create new site**: If it should not be possible to create a new site here, deselect this option. Note that the default for this option is selected.

When the above option is selected, the following settings are available:

+ **Label**: You can add another label for the option if needed.
+ **Link**: If Omnia default settings are used, this field should be empty. If this link should other an other page than defaul, add the link here.
+ **Select app definition**: Choose the kind of app that should be possible to create here: Publishing, Community or Teamwork.
+ **Select template**: Select one or more templates that should be availble to chose from when creating the app. The templates are set up in Omnia Admin and different templates will be available depending on app definition selected.

You work with the settings here the same way as in the Create app block so additional information kan be found there: :doc:`The Create app block </blocks/create-app/index>`

Tutorial
---------
The purpose of this button is to add the possibility to open the tutorial for this page, if there is one. The button is not shown if there is no tutorial available.

(Only general settings for the button are available, see above).

For more information about tutorials, see: 

+ :doc:`Tutorial </admin-settings/tenant-settings/tutorial/index>`
+ :doc:`Tutorial implementation example </admin-settings/tenant-settings/tutorial/tutorial-implementation/index>`

