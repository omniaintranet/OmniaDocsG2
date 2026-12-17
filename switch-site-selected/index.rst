Switch to site selected
==================================

This guidance is for existing Omnia implementations. To see whether a tenant still needs the switch, open the tenant's Features page: if the feature **Legacy app permissions**, in the category **System**, is activated, Omnia still has full control of all SharePoint sites. New implementations do not have this feature activated: they already give Omnia access only to selected sites.

The recommended standard is to grant Omnia app access only to selected site collections.

If you're on an existing implementation of Omnia, you can switch to site selected this way:

1. On the tenant's Features page, in the category **System**, find the feature **Web Content Management core (full control)**. You need to be a tenant administrator. From version 1.0.2, this feature lets Omnia set up its own access to each site in step 3.

   + If the feature shows that a new version exists, select **Upgrade**.
   + If the feature already shows **Activated version: 1.0.2** or later, select **Reactivate**. A feature at version 1.0.2 whose permissions have not been consented looks the same as one that is ready: it does not show **Waiting for consent...**. **Reactivate** checks the feature's permissions and asks for consent if any are missing.

2. If consent to the feature's permissions is missing, the feature now shows **Waiting for consent...**: select **View**, then **Consent**, and complete the admin consent.

   + If you started from an older version, consenting does not finish the upgrade. The feature returns to its previous version and still shows that a new version exists. Select **Upgrade** again.
   + When consent is in place and the feature shows **Activated version: 1.0.2** or later, steps 1 and 2 are done.

   The feature **Web Content Management core (Sites.Selected)** is a different feature: it does not let Omnia set up its own access to sites. These steps use the full control feature.

3. Give Omnia access to every site that has specific Omnia functionality. For the access that Omnia sets up itself, use an account that is a SharePoint Administrator or higher and also a member of each site:

   + **Apps:** activate the feature **Site Selected Permissions** on each app whose site has Omnia functionality: publishing apps, communities, sites with controlled document libraries, sites with process management authoring, and the document management archive site. The feature is on the app's Features page, in the category **System**. See :doc:`App settings </admin-settings/app-settings/index>`. You also need to be an app administrator of the app. If Omnia cannot get access to the site, the feature is not activated and an error is shown.
   + **The default context site:** in Omnia admin, under **System**, **Default SharePoint Context Url**, Omnia sets up its access to the site when the address is changed. You must be a site collection administrator of that site. If the address stays the same, use **Site access setup script**, under **System**, **Microsoft 365**, to get a script that gives Omnia access to the site.

4. Confirm key Omnia functionality works on all affected sites before you deactivate **Legacy app permissions** in step 5. When you activate **Site Selected Permissions** on an app after steps 1 and 2, the feature is activated only once Omnia has set up its access to the app's site. If the feature was already activated on an app before steps 1 and 2, select **Reactivate** on it, so that Omnia sets up its access to that site too.
5. Deactivate the feature **Legacy app permissions**. It is on the tenant's Features page, in the category **System**, and you need to be a tenant administrator. See :doc:`Features (Tenant) </admin-settings/tenant-settings/features-tenant-7/index>`. If the tenant feature **App-only read access to SharePoint termstore for Omnia users** is not active, the user synchronization then stops filling user properties that use a term set, and no longer offers them in its property mappings. Activate that feature first if you use such properties.
6. Deactivating the feature removes the permissions that no other active feature needs from the permissions Omnia requests. If Omnia then asks you to consent once more to completely remove the requested permission, in Omnia admin, under **System**, open **Azure AD Permissions** and select **Consent link**. See :doc:`Entra ID permissions </admin-settings/tenant-settings/system/azure-ad-permissions/index>`.
7. Select **Consent**, or **Copy to clipboard** to copy the link, and complete the admin consent.

To go back to the earlier setup, open the tenant's Features page and find **Legacy app permissions**, in the category **System**. If it shows **Request consent**, select it, then select **View** and **Consent** and complete the admin consent; then select **Activate**. Otherwise, select **Activate**. The access that Omnia has set up to each site stays in place.

