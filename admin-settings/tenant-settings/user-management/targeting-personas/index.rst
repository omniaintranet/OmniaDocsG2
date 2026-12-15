Targeting personas
================================

A targeting persona is a saved set of targeting values, for example the location of the people in one office. Colleagues who are allowed to use personas can view the intranet as a persona, to check what an audience sees, without using real users for that purpose. Available in Omnia 7.12 and later.

This page describes how to set up targeting personas.

For information on how to use them, see: :doc:`Using targeting personas </admin-settings/tenant-settings/user-management/targeting-personas/using-targeting-personas/index>`

Who can set up personas
************************
Targeting personas administrators and tenant administrators can create, edit, reorder and delete personas. They find the personas in Omnia admin, under **User management** > **Targeting personas**. Other colleagues don't see this option.

Who is a targeting personas administrator is set in the tenant permissions, see the heading "Targeting personas" on this page: :doc:`Permissions for the tenant </admin-settings/tenant-settings/permissions/index>`

The list of personas
*********************
The list will display the targeting personas that have been set up, for example:

.. image:: targeting-personas-list.png
   :alt: The list of targeting personas, with one persona.

+ Select the pen to edit a persona.
+ Select the bin to delete a persona. You are asked to confirm.
+ Drag a persona by its handle to the left to change the order. Colleagues see the personas in this order when they select one.

Create a new targeting persona
*******************************
Select the plus to create a new persona, and use these settings:

.. image:: targeting-personas-new.png
   :alt: The settings for a new targeting persona.

+ **Picture**: optional. Select the pen on the picture to add one. Without a picture, the persona is shown with a default icon. The picture is shown in the list and when colleagues select a persona.
+ **Title** and **Description**: the name of the persona and a short description, in the tenant's languages. Colleagues see both when they select a persona.
+ **Targeting properties**: add one or more targeting filters with the values this persona has. For more information, see: :doc:`Using targeting </general-assets/targeting-in-omnia/index>`

Only the values set here are used when a colleague views the intranet as the persona. A targeting property that the persona has no value for is empty, even if the colleague has a value for it. Add a value for each targeting property that the content you want to check is targeted on.

Here's an example from the danish targeting persona in the list above:

.. image:: targeting-personas-example.png
   :alt: A targeting persona with the location Copenhagen.
