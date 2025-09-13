
class AppLinks{
  static const String ip="192.168.90.71";
 // static const String baseUrl="http://$ip:8000";
  static const String baseUrl="https://kccd.bitfusiontec.com";
  //...........................................................................
  static const String server="$baseUrl/api";

  //.....................................................................
  static const String login="$server/auth/login";
  static const String register="/auth/register";
  static const String logout="$server/auth/logout";
  static const String voluntaryRequest="$server/SendVolunteerRequest";
  static const String getMyTasks="$server/GetMyTasks";
  static const String updateTaskStatus="$server/UpdateVolunteerTaskStatus";
  //....................Library......................................
  static const String getSections="/library-sections/Show_All_Section";//static const String getSectionById="/library-sections/showOnSectionByID/";
  static const String searchSection="/library-sections/search";
  static const String searchBook="/books/search";
  static const String getBooks="/Show_All_Books/";
  static const String getBookById="/showOneBookByID/";
  static const String mySubscriptionStatus="/subscription/status";
  static const String subscriptionRequest="$server/subscription_Request";

  //....................finished........................
  static const String getDetectionTasks="/volunteer/GetMySponsorshipTask";
  static const String getFamilyDetectionById="/GetFamilyDetectionByID";
  static const String getTaskById="/GetSponsorshipTaskByID";

  //......................................

  static const String confirmDetection="$server/CompleteDetection";
  static const String saveFcm="$server/notifications/save-token";

  ///.....................today...................

  static const String borrowBook="$server/borrowings/request";
  static const String myBorrowedBooks="$server/borrowings/my-borrowed-books";

  static const String getDistributions="";
  static const String getDistributionDetails="";
  static const String receive="";
  static const String getMyPrograms="";
  static const String getMyVoluntaryRequestStatus="";
  static const String joinProgram="";











}