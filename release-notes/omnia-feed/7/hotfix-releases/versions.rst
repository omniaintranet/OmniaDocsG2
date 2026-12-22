Release 7.12
============

Release 7.12.11
--------------------------------------

- Fixed missing notifications in Multiple Query tabs when an item has no value for a filtered user property.
- Fixed notifications targeting where "Current user" was used.

Release 7.12.8
--------------------------------------

- Fixed notifications for multiple likes or reactions showing "{1}" instead of the number of other people who reacted.
- Fixed tabs migrated to Multiple Query tabs sending notifications and showing pages in the wrong language when filtered by Variation = [Current user]. The sign-off "Hide finished requests" filter also works again on these tabs.

Release 7.12.5
--------------------------------------

- Fixed top comment likes in My Feed not showing when a commenter was removed. Removed users are now also deleted from the notification targeting index.

Release 7.12.4
--------------------------------------

- Compatibility fixes
- Notification updates for Community apps
- Improvements to the image rendering in the details view

Release 7.11
============

Release 7.11.5
---------------------------------------

- Fix for sign-off request sorting order
- Added link handler support to all links in Omnia Feed
- Added descriptions readable by screen readers on all clickable elements

Release 7.11.3
---------------------------------------

- Fix for broken save logic in the tab configuration.
- WCAG improvements for screen reader compatibility

Release 7.9
===========

Release 7.9.12
---------------------------------------

- Deprecated & disallow Microsoft Fabric tab icon selection. Existing one will continue to work until next configuration change.
- Added support for header title configuration in tabs

Release 7.9.10
---------------------------------------

- Removed unused permissions

Release 7.9.9
---------------------------------------

- Improved handling of authentication flow
- Logic to prevent starting multiple instances of a synchronization job

Release 7.9.6
---------------------------------------

- Added localization support for announcement notifications

Release 7.9.4
---------------------------------------

- Fix for the functionality to clear notifications
- Improvements to the login flow

Release 7.9.3
---------------------------------------

- Update to the permission handling
- Improvements to cleanup job

Release 7.9.2
---------------------------------------

- Security enhancements
- Optimizations of the activity feed synchronization functionality

Release 7.9.1
---------------------------------------

- Fix for publishing to channels and publishing of page collections

Release 7.9.0
---------------------------------------

- Fix for login session timeout when upgrading the app

Release 7.8
===========

Release 7.8.1
----------------------------------------

- Enhanced encryption support for tokens

Release 7.8.0
----------------------------------------

- Fix regarding the sorting capabilities of sign off requests

Release 7.7
===========

Release 7.7.4
----------------------------------------

- Support for adding comments in tabs with multiple queries
- Fix for notifications for important announcements
- Stability improvements to the sync of items to the activity feed
- Fix for the "Mark all as read" functionality

Release 7.7.3
----------------------------------------

- Fix for the user resync button display
- Support for login with external accounts
- Support for documents in sign off requests

Release 7.7.2
----------------------------------------

- Fix for notifications for polls
- Support for sorting multiple queries sign off requests
- Support for filtering sign off requests based on completion status

Release 7.7.1
----------------------------------------

- Fix for sync issues for the news feed
- Support for scheduling of publishing forms
- Improvements to functionality for tabs with multiple queries
- Fix for removing unpublished pages from the feed
- Update to priority settings for notifications
- Support for accented characters in embedded links

Release 7.6
===========

Release 7.6.23
----------------------------------------

- Improve channels targeting time
- Collect logging info sync time for active user
- Improve variation targeting time
- Improve resync user progression SQL query
- Support multilingual tab titles
- Support prefetching channels and prioritize users
- Fix duplicated comments
- Fix deepling to Omnia feed app

Release 7.6.20
----------------------------------------

- Fix deleting page event issue
- Fix internal links in query tabs articles
- Support showing or hiding variation picker for languages in business profile settings
- Fix activity feed not automatically updated
- Fix error with signoff request query that is not filtering items

Release 7.6.19
----------------------------------------

- Support handling event type when all automatics translations are complete when publishing a page
- Support checking and skipping dowloaded images when syncing news
- Improve the http request query logic
- Fix sync page error in tenant config multiple BP
- Fix targeting channels issues

Release 7.6.12
----------------------------------------

- Fix whitelist page events in Extension
- Fiz notification for sign-off continuously pushing

Release 7.6.10
----------------------------------------

- Fix multiple thread issue when get page detail for variation
- Update option newBatchSize

Release 7.6.9
----------------------------------------

- Fix sync message to apply VisibilityTimeout

Release 7.6.8
----------------------------------------

- Fix 64kb queu limit in statistic logging
- Fix notification issue

Release 7.6.7
----------------------------------------

- Fix showing pages that should not be showns
- Fix form scheduling issues
- Fix sync Data range settings

Release 7.6.6
----------------------------------------

- Support retry for job synchrinize process
- Fix issues for creating pages and news

Release 7.6.5
----------------------------------------

- Fixed like behavior
- Support sign-off request in multiple query
- Fix form behavior 

Release 7.6.4
----------------------------------------

- Support Omnia Feed app using Omnia AD for login

Release 7.6.3
----------------------------------------

- Fix downloading files from sharepoint related links
- Support opening MS stream videos correctly

Release 7.6.2
----------------------------------------

- Fix opening news
- Fix notifications when new article published
- Fix sound for notifications

Release 7.6.1
----------------------------------------

- Handle deeplink to display username and domain correctly in guest login page
- Migration to google FireBase

Release 7.5
========================================

- Support Notification Lib to profide an additional option in advance settings screen to remind user to re-login to receive notifications
- Fix returning to login page when token expired

Release 7.1
===========

Release 7.1.8
----------------------------------------

- Support new key in AppSetting

Release 7.1.6
----------------------------------------

- Fix number of likes/comments and last activities shown for non-default variations
- Support mentions in comments 
- Send notifications for mentioned users
- Fix android back button to not close the app
- Support opening link in new window in the device browser for iOS
- New config added stop sending notifications once users logged out
- Handle Omnia Emoticon rendering in page content
- Support having both emoticons and GIFs in comments

Release 7.1.5
----------------------------------------

- Fix opening pdf documents

Release 7.1.4
----------------------------------------

- Fix login issue in OFMC after updating packages
- Fix audit issue in Mobile app
- Support prompt for enabling notifications in Omnia Feed for Android 13
- Fix uploading files
- Fix missing activities feed

Release 7.1.3
----------------------------------------

- Fix LCIDs
- Fix migration configuration problem
- Support "Send push notification to me" in iOS

Release 7.1.2
----------------------------------------

- Fix Omnia user getting stucked in Omnia login screen 

Release 7.1.1
----------------------------------------

- Support to sign in using an Omnia user. 
- Support for targeting rules for Omnia users. 
- Support for the new media gallery feature.
- Videos added to page content now show correctly in Omnia Feed (#147720, #150168).
- Caption of image/video on RTE added to page content
- Support HTML style in comments
- Support showing image from MS Stream
- Handle cascading permission of publishin app admin to read pageCollection permission
- Page image quality in zoom view improved
- Support returning result that match between Omnia Feed Mobile and Page Rollup in Omnia Web when using Option [User] in Taxonomy Filter in Query tab
- Handle WCM batch query limit setting
- System removes default variation page when other variations matched with user
- Fix for embedded link web view
- Fix for new activity notification
- Fix for activity feed tab to be cleared once item read
