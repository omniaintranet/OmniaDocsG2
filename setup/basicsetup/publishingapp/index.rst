4. Publishing
===========================================

1. Go into Omnia Admin.
2. Click on "Web Content Management" in the left-hand navigation.
3. Click on "Page Types".
4. Create a new page type "Web Page".

.. image:: createnewpagetype.png

5. Open the tool for "Layout Templates" in the far-hand toolbar of the layout.
6. Open the "Pages" accordion and select "Content Page - Grey". 

.. image:: layouttemplates-contentpagegrey.png

7. Publish the page type.
8. Create a new page type "News Article".
9. Repeat step 5 - 7, but select the template "News Page - Grey".

10. Click on "Business Profiles" in the left-hand navigation and select the newly created Business Profile from the previous step.
11. Click on "Publishing" on the business profile in the left-hand navigation and open the "Templates" tab.
12. Click "Add template", select the type "Omnia publishing app", give the template a title and save it.
13. On the "Features" tab of the template, turn on "Navigation bar" and "Publishing app infrastructure", and click "Save".

.. image:: publishingapp-template-features-712.png
   :alt: The Features tab of a publishing app template, with "Publishing app infrastructure" and "Navigation bar" turned on.

14. Open the "Directory" tab.
15. Click "Create new" and create a publishing app from the new template.

.. image:: publishingapp-create-app-712.png
   :alt: The Information step of the wizard that creates a publishing app, after the template is selected.

16. Browse to the newly created publishing app.
17. Open the editor and create a page collection named "Start" with the "+" button in the "Page collections" panel.

.. image:: createpagecollection.png

18. Select the template "Intranet - Grey" under the category "Start Pages".
19. Open the "Settings" tab, and under "Page types" select "Web Page (Tenant)" in "Add page type" and click "+".
20. Publish the page collection.
21. Create a new flat page collection for news articles.

.. image:: newflatpagecollection.png

22. Select the template "News Center - Grey" under the category "News Centers".
23. Open the "Settings" tab, and under "Page types" select "News Article (Tenant)" in "Add page type" and click "+".
24. Publish the page collection.

25. Click "Settings" at the bottom of the editor's navigation, open the "Advanced" tab and select "Start" as "Default page collection".
26. Under "Reports", select "Page contact" as "Contact property" and "Review date" as "Review date property".
27. Click "Save".

28. Set up the mega menu of the Business Profile under "Workspace" > "Navigation bar", see :doc:`Navigation bar </admin-settings/business-group-settings/workplace/navigation-bar/index>`. To show the pages of the publishing app in the mega menu, add a "Mega menu" block to a mega menu layout, see :doc:`Mega menu </blocks/mega-menu/index>`.
29. If the Business Profile uses the classic mega menu ("Classic action menu & mega menu" is turned on for it), go to "Workspace" > "Header" instead and open "Classic mega menu". Under "Query", click "Add filter", pick the "Start" page collection of the publishing app, and click "Save". This needs the Business Profile Administrator role.

