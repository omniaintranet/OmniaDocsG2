Setup Process management
===========================================

Below you will find the steps needed in order to create a basic setup of Process management. The tenant-level steps in Omnia admin need a tenant administrator.

Process management feature
-------------------------------------------

1. Go to Omnia admin > Features.
2. Under Add-ons, expand Process Management. If the button says Request consent, click it and give the consent. Then click Activate.

Process types
--------------------------------------------

3. Go to the SharePoint admin center.
4. Click on Content services > Term store in the left-hand navigation.
5. Make sure to add the Working Languages that you would like to support in Process management. Note! This is a global setting. It will affect all services dependent on the term store. Process type names in a language that the term store does not have are not written to the term set.

.. image:: termstore-workinglanguages.png

6. Create a new term set for Process Types. Use it for process types only: Omnia keeps the term set in sync with the process types and removes terms that are not process types.

.. image:: processtypes.png

7. Go to Omnia admin > Properties > Enterprise Properties.
8. Find the property Process Type, under Processes, and click on the edit icon.
9. Select the term set Process Types under Term Set and save.

.. image:: processtypes2.png

.. note:: Once the term set is saved, it can't be changed in the UI.

Process archive
-------------------------------------------

10. Go to the business profile in which you want to host the process archive.

.. note:: If this business profile already has a SharePoint Team Site template for system sites, for example from the Document management setup, use it and skip step 11.

11. Go to Teamwork > Templates, click Add Template and create a template of the type SharePoint Team Site that can be used for system sites.

.. image:: provisioningtemplate-system-613.png

12. Go to Teamwork > Directory, click Create new and create a new site for the process archive based on the system site template.

.. image:: create-process-archive-613.png

13. Open the menu of the new site, click Features and activate the feature Process archive. The feature is listed only for sites created from a template of the type SharePoint Team Site.

.. image:: process-archive-613-feature.png

14. Go to Omnia admin > Process Management > Settings.
15. On the General tab, add the full URL of the new site in Archive Site Url and save.

.. image:: process-archive-613-url.png

A process type can use another archive site, set on its Archive tab. When that field is empty, the site set here is used.

Basic process template
---------------------------------------------

16. Go to Omnia admin > Process Management > Process Templates.
17. Click + to create a new process template, and add shapes to it with Add Shape. Include the shapes Freeform and Media if process authors should be able to draw their own shapes and add images as shapes.

For more information, see :doc:`Process templates </admin-settings/tenant-settings/process-management/process-templates-omnia-7/index>`.

Basic property set
---------------------------------------------

18. Go to Omnia admin > Properties > Enterprise Properties. Create a new Person property for Process Owner. An example:

.. image:: setup-processowner-new.png
   :alt: A new enterprise property Process Owner of the type Person, in the category Processes

19. Go to Omnia admin > Properties > Queryable Properties > Processes. Add the Process Owner property, so that it can be used to filter and query processes in a Process Rollup.
20. Go to Omnia admin > Properties > Property Sets. Create a new property set for your processes and include the Process Owner property.

.. image:: setup-process-propertyset.png

Basic process type
---------------------------------------------

21. Go to Omnia admin > Process Management > Process Types.
22. Select the top folder and click + to create a new process type. On the General tab, select the property set and the process template. Then set the Publish, Review and Archive tabs.

.. image:: setup-processtype-general.png

.. image:: setup-processtype-publish.png

.. image:: setup-processtype-review.png

.. image:: setup-processtype-archive.png

For more information, see :doc:`Process types </admin-settings/tenant-settings/process-management/process-types/index>`.

First process site
---------------------------------------------

Process authors need a site with a process library, and readers need a page that shows the processes. Set them up with these instructions:

.. toctree::
   :titlesonly:

   processlibrary/index
   processdirectory/index
