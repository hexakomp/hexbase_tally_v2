/// Centralized user-facing strings, labels, and error messages.
class AppStrings {
  AppStrings._();

  static const String appTitle = 'Hexbase-Tally';
  static const String appTagline = 'Complete GST Ready Accounting Solution';

  // ── Brand / Sidebar ─────────────────────────────────────────────────────────
  /// Application brand name shown in the navigation sidebar.
  static const String sidebarBrandName = 'Hexbase-Tally';
  /// Application subtitle / product line shown below the brand name.
  static const String sidebarBrandSubtitle = 'Complete GST Ready Accounting Solution';

  // ── Navigation ───────────────────────────────────────────────────────────────
  static const String navHome = 'Dashboard';
  static const String navProducts = 'Products';
  static const String navOrders = 'Orders';
  static const String navCustomers = 'Customers';
  static const String navInvoices = 'Invoices';
  static const String navEntities = 'Entities';
  static const String navSettings = 'Settings';
  static const String navLogout = 'Logout';

  // ── Auth ──────────────────────────────────────────────────────────────────────
  static const String loginTitle = 'Welcome Back';
  static const String loginSubtitle = 'Sign in to access your dashboard and records';
  static const String registerTitle = 'Create Account';
  static const String registerSubtitle = 'Join today and get started';
  static const String emailLabel = 'Email Address';
  static const String passwordLabel = 'Password';
  static const String nameLabel = 'Full Name';
  static const String loginButton = 'Sign In';
  static const String registerButton = 'Sign Up';
  static const String noAccountPrompt = "Don't have an account? Sign Up";
  static const String haveAccountPrompt = 'Already have an account? Sign In';

  // ── Entity ────────────────────────────────────────────────────────────────────
  static const String entitiesTitle = 'Entity Management';
  static const String createEntity = 'New Entity';
  static const String editEntity = 'Edit Entity';
  static const String entityTitleLabel = 'Title';
  static const String entityDescriptionLabel = 'Description';
  static const String entityCategoryLabel = 'Category';
  static const String entityStatusLabel = 'Status';
  static const String entityFileLabel = 'Attachments';
  static const String saveEntity = 'Save Entity';
  static const String updateEntity = 'Update Entity';
  static const String deleteEntity = 'Delete Entity';
  static const String deleteEntityConfirmation = 'Are you sure you want to delete this entity? This action cannot be undone.';
  static const String noEntitiesFound = 'No entities found.';

  // ── Dashboard metrics ─────────────────────────────────────────────────────────
  /// Customize these for your domain (e.g. 'CUSTOMERS', 'ORDERS', 'INVOICES').
  static const String dashMetric1Label = 'PRODUCTS';
  static const String dashMetric1Subtitle = 'In catalog';
  static const String dashMetric2Label = 'ORDERS';
  static const String dashMetric2Subtitle = 'Total orders';
  static const String dashMetric3Label = 'CUSTOMERS';
  static const String dashMetric3Subtitle = 'Registered clients';
  static const String dashMetric4Label = 'INVOICES';
  static const String dashMetric4Subtitle = 'GST bills issued';

  // ── General Actions & Feedback ────────────────────────────────────────────────
  static const String searchHint = 'Search records...';
  static const String cancel = 'Cancel';
  static const String confirm = 'Confirm';
  static const String save = 'Save';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String retry = 'Retry';
  static const String success = 'Success';
  static const String error = 'Error';
  static const String loading = 'Loading...';
}
