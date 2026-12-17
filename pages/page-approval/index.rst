Approve pages
===========================================

Omnia can be set up so that someone must approve a page before it's published: a new page, or changes to a page. Approval is set up per page collection, by a page collection administrator. This page describes approval in a single step, by one approver. For approval in several steps, see :doc:`Using multi-step approval </pages/page-approval/using-multi-step-approval/index>`.

What the settings mean, for example who must send pages for approval and who can approve, is described here: :doc:`Page collection settings </pages/page-collections/page-collection-settings/index>`.

The label for the publish button shows whether approval is required. If approval is not required, the label is "Publish":

.. image:: publish-button-publish.png
   :alt: The Publish button in the page editor.

If approval is required, the label is "Send for Approval":

.. image:: send-for-approval-button-send.png
   :alt: The Send for Approval button in the page editor.

Setting up approval
*********************
Do the following to set up approval:

1. Go to the page collection settings in question (see :doc:`Page collection settings </pages/page-collections/page-collection-settings/index>`).
2. Select SETTINGS.
3. Under "Approval", select "Enable Approval" and choose how approval will be executed.

In Omnia 7.12 and later, some users or groups can be allowed to bypass approval. See "Publishing without approval" below.

Sending for approval
*********************
When an author has created a new page or edited a page, these are the steps to send it for approval:

1. Click "Send for Approval".
2. Select the approver, if Omnia does not already show one. Depending on the settings, you can select any colleague, choose from a list, or the approver is set for you.
3. Add a comment about what has been done. A comment is required.

.. image:: send-approval-comments-new2.png
   :alt: The Send for Approval dialog with the Approver and Comment fields.

4. Click SEND.

The approver now gets an email, and the page is added to the approver's "Pending Approval" report. For a user to be able to receive emails, the account must be email enabled.

While the page waits for approval:

+ Nobody can edit the page. To make more changes, cancel the approval first (see below).
+ If the page collection uses scheduling and the page has a publishing date in the future, the page is published at that date once it's approved. If you must send pages for approval, "Schedule" is not offered: set the date and send the page for approval.

Approve or reject
*******************
An approver finds the pages that wait for their approval in the "Pending Approval" report, under "Reports" in the navigation tree:

.. image:: pending-approval-list-new.png
   :alt: The Pending Approval report with one page waiting for approval.

To approve or reject a page, do the following:

1. Click the link in the "Title" column to go to the page. The approver can read the draft, but not edit it.
2. Click "Approval" and check the changes.

.. image:: approva-approve-reject-new2.png
   :alt: The approval dialog with the Comment field and the Reject and Approve buttons.

3. Add a comment. A comment is required for both Approve and Reject.
4. Click APPROVE or REJECT.

If you approve, the page is published, or at its scheduled date if it has one. The colleague who sent the page for approval gets an email.

If you reject, the page is not published, and the colleague who sent it for approval gets an email with your comment. The page stays a draft. The author can make the changes you asked for and send the page for approval again.

Cancel an approval
*******************
"Cancel Approval" stops the approval and removes the page from the "Pending Approval" report. The page stays a draft, and it can be edited and sent for approval again.

These colleagues can cancel an approval: the colleague who sent the page for approval, page collection administrators and publishing app administrators. An administrator can use it when the approver is away, so that the page does not have to wait.

Publishing without approval
****************************
In Omnia 7.12 and later, a page collection can allow some users or groups to bypass approval. For them, the button reads "Publish" (or "Schedule"). When they click it, Omnia asks "What do you want to do?":

+ **Approval**: send the page to an approver as usual.
+ **Bypass Approval**: publish the page without approval.

Notifications
**************
Approval notifications are sent by email only. There are no reminders: if the approver does not act, the page waits until it's approved, rejected or cancelled.

Approval history
*****************
The approval history shows each action, who did it, the comment and the date.

+ While a page waits for approval, the approver clicks HISTORY in the approval dialog.
+ After a page is published, open the version history and click the history icon next to the published version. It shows the approval of that version, including rejected and cancelled approvals since the previous published version. For more information, see :doc:`Version history </pages/version-history/index>`.
