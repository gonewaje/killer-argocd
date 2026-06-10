# Step 2 - Create Application in UI

In the ArgoCD UI:

1. Click **+ NEW APP** (top left)
2. Fill in the **General** section:
   - **Application Name:** `guestbook-ui`
   - **Project Name:** `default`
   - **Sync Policy:** `Manual`
3. Fill in the **Source** section:
   - **Repository URL:** `https://github.com/argoproj/argocd-example-apps.git`
   - **Revision:** `HEAD`
   - **Path:** `guestbook`
4. Fill in the **Destination** section:
   - **Cluster URL:** `https://kubernetes.default.svc`
   - **Namespace:** `default`
5. Click **CREATE**

The application will appear in the dashboard with `OutOfSync` status.
