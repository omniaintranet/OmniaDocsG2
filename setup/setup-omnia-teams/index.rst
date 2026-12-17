Setup Omnia in Microsoft Teams
===============================

To use Omnia in Microsoft Teams, you add Omnia to Teams as an app. Omnia builds the app package for you in the Teams App Generator. You then upload the package to Teams and, if you want to, install it for all users.

The app package that Omnia builds contains:

+ A personal tab that opens your Omnia home page in Teams. Users are signed in to Omnia with their Teams account, and the tenant header is hidden.
+ The Omnia teamwork tab, which can be added to channels in teams.
+ Omnia's icons and Omnia as the developer of the app.

The Teams App Generator is available when Omnia runs on Microsoft 365, not on-premises.

Build the app package
**********************
You need to be a Tenant Administrator in Omnia.

1. In Omnia Admin, select **System**, then **Microsoft 365**, then **Teams App Generator**.
2. On the **Generate Omnia app** tab, check or fill in these fields. All four are required.

   + **Name**: the app's name in Teams, up to 30 characters. Omnia fills in the tenant's title.
   + **Short description**: up to 80 characters. Omnia fills in "Brings your Omnia intranet to Microsoft Teams".
   + **Full description**: up to 4000 characters.
   + **Home Url**: the Omnia page that the app opens. Omnia fills in the tenant's home URL from the tenant's general settings: its **Teams Url** when one is set, otherwise its **Default Url**.

3. Select **Generate**.

The app package is downloaded as a zip file named after the app.

To use your own icons or change other app details, import the zip file in Microsoft's Teams Developer Portal, make the changes there and download the app again. See `Teams Developer Portal <https://learn.microsoft.com/en-us/microsoftteams/platform/concepts/build-and-test/teams-developer-portal>`_ in Microsoft's documentation.

Update an app you already have
*******************************
If you already have a Teams app for Omnia, for example one that was made by hand, the Teams App Generator can add what Omnia needs to it.

1. In **Teams App Generator**, select the **Update existing app** tab.
2. Drop the app's zip file in the upload area, or select **Browse** and choose it.
3. Select **Generate**.

Omnia adds its single sign-on settings, its domains and the Omnia teamwork tab, sets the app's personal tabs that open Omnia to sign users in with their Teams account, and raises the app's version number. The updated zip file is downloaded.

Upload the app to Teams
************************
These steps are done in Microsoft Teams and the Teams admin center. Follow Microsoft's documentation for them:

+ To try the app yourself first, upload it in Teams as a custom app: `Upload your custom app <https://learn.microsoft.com/en-us/microsoftteams/platform/concepts/deploy-and-publish/apps-upload>`_.
+ To make the app available to users in your organization, a Teams administrator uploads it in the Teams admin center: `Manage custom app policies and settings <https://learn.microsoft.com/en-us/microsoftteams/teams-custom-app-policies-and-settings>`_.
+ To install the app for all users, or for a group of users, and pin it in the Teams app bar, add it to an app setup policy: `App setup policies in Microsoft Teams <https://learn.microsoft.com/en-us/microsoftteams/teams-app-setup-policies>`_.
