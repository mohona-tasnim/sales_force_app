// Use host IP Address for local DB not http://127.0.0.1:8800 or http://localhost:8800 for local IP

String localBaseUrl = "http://192.168.0.103:3000/sales";
String liveBaseUrl = "";

String baseUrl = localBaseUrl;

String shopImageUrl = "$baseUrl/image";
String productImageUrl = "$baseUrl/product_image/";

String registrationUrl = "$baseUrl/registration";
String logInUrl = "$baseUrl/login";
String updatePasswordUrl = "$baseUrl/update-password";
String updateProfileUrl = "$baseUrl/update-profile";

String addLeadsUrl = "$baseUrl/add-lead";
String getAllLeadsUrl = "$baseUrl/get-leads";
String updateLeadUrl = "$baseUrl/update-lead";
String updateLeadActivityUrl = "$baseUrl/update-lead-activity";
String updateLeadStatusUrl = "$baseUrl/update-status";
String deleteLeadUrl = "$baseUrl/delete-lead";

String setPreformanceUrl = "$baseUrl/set-performance";
String updatePerformanceUrl = "$baseUrl/update-performance";
String getPerformanceUrl = "$baseUrl/get-performance";

String getAllProductItemsUrl = "$baseUrl/getAllProductItems";
String getAllProductCategoryUrl = "$baseUrl/getAllProducts";

String getAllCustomerUrl = "$baseUrl/all-customer";
String getCustomerBySalesmanUrl = "$baseUrl/customer-list";
String createCustomerUrl = "$baseUrl/create-customer";
String updateCustomerUrl = "$baseUrl/update-customer";
String deleteCustomerUrl = "$baseUrl/delete-customer";

String ordersByCustomerUrl = "$baseUrl/getOrdersByCustomer";
String orderDetailsUrl = "$baseUrl/order-details";
String createOrdersUrl = "$baseUrl/createOrders";

String createCollectionUrl = "$baseUrl/createCollection";
String getAllCollectionUrl = "$baseUrl/getAllCollection";

String savedServerLink = "",
    savedUserId = "",
    savedUserName = "",
    savedUserEmail = "",
    savedUserMobile = "",
    savedToken = "";
