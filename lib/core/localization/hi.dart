// Welcome to hindi language

const Map<String, String> hi = {
//Common Names      -------------------------------------------------------- 

 "app_name"             : "Flow Chat",

"image_pick_failed"     : "छवि चुनने में विफल",
"image_not_selected"    : "कोई छवि चयनित नहीं",
"image_too_large"       : "2 MB से कम आकार की छवि चुनें",

//Url Exceptions     -------------------------------------------------------- 
  "url_launch_failed"  : "लिंक खोलने में असमर्थ",
  "no_internet"        : "कोई इंटरनेट कनेक्शन नहीं मिला",
  "url_invalid"        : "लिंक अमान्य प्रतीत हो रहा है।",
  "invalid_argument"   : "अनुरोध अमान्य है",
  "unknown_error"      : "अप्रत्याशित त्रुटि। पुनः प्रयास करें",
  "platform_error"     : "यह क्रिया यहाँ समर्थित नहीं है",

//OnBoarding Screen Texts   ---------------------------------------------------
  "onb_title_1"        : "FlowChat में आपका स्वागत है",
  "onb_desc_1"         : "FlowChat एक आसान-से-उपयोग होने वाला इंस्टेंट मैसेजिंग ऐप है जो आपको सहजता, आराम और पूरी सुरक्षा के साथ बातचीत करने देता है।",
  "onb_title_2"        : "निजी और सुरक्षित चैट्स",
  "onb_desc_2"         : "FlowChat के साथ आपकी बातचीत पूरी तरह निजी रहती है। उन्नत सुरक्षा आपके संदेशों को दूसरों से सुरक्षित रखती है।",  
  "onb_title_3"        : "मिलें",
  "onb_desc_3"         : "कभी भी आमने-सामने बातचीत शुरू करें। टीम मीटिंग्स में शामिल हों और तुरंत सहयोग करें। FlowChat सभी को एक जगह जोड़ता है।",
  "onb_title_4"        : "जुड़े रहें",
  "onb_desc_4"         : "उन लोगों के करीब रहें जो आपके लिए सबसे महत्वपूर्ण हैं। तुरंत संदेश भेजें और पल साझा करें। FlowChat आपकी बातचीत को हर जगह जारी रखता है।",
  "onb_privacy_txt_1"  : "हमारी ",
  "onb_privacy_txt_2"  : " और ",
  "onb_privacy_txt_3"  : " पढ़ें। 'सहमत हों और जारी रखें' पर टैप करके, आप इन्हें स्वीकार करते हैं।",
  "onb_agreeBtn"       : "सहमत हों और जारी रखें",



//Language Selection Screen Texts ---------------------------------------------------
"lang_title_small" : "हमें अपने बारे में बताएं",
"lang_title_1"     : "आपकी पसंदीदा",
"lang_title_2"     : "भाषा कौन सी है?",
"lang_continueBtn" : "जारी रखें",




//Auth_Sign Up Screen Texts ---------------------------------------------------
 "auth_signup_title"        : "खाता बनाएं",
 "auth_signup_subtitle"     : "अपनी जानकारी दर्ज करें या सोशल मीडिया से साइन अप करें",

//Auth_SIGN UP FIELDS-------------------------------------------------------------
"auth_signup_password_label" : "पासवर्ड",
"auth_signup_confirm_password_label": "पासवर्ड की पुष्टि करें",
"auth_signup_email_label"    : "ईमेल आईडी",
"auth_signup_email_hint"     : "अपनी ईमेल आईडी दर्ज करें",


//Auth_Validation BUTTON  ---------------------------------------------------------------------
"auth_signup_verify_button"  : "ईमेल सत्यापित करें",
"auth_signup_divider_text"   : "या",
"sign_up_with_google"         : "Google से जुड़ें",
"sign_up_with_facebook"      : "Facebook से जुड़ें",
"auth_signup_language_text"  : "भाषा बदलें?",
"auth_signup_already_have_account": "क्या आपके पास पहले से खाता है?",


//Auth_Change Language Sheet
"auth_signup_lang_title"     : "भाषा चुनें",

//Auth_VALIDATION ---------------------------------------------------------------------
"error_email_empty"        : "ईमेल खाली नहीं हो सकता",
"error_invalid_email"      : "अमान्य ईमेल प्रारूप",
"error_password_empty"     : "पासवर्ड खाली नहीं हो सकता",
"error_password_short"     : "पासवर्ड बहुत छोटा है",
"error_password_uppercase" : "पासवर्ड में कम से कम एक बड़ा अक्षर होना चाहिए",
"error_password_special"   : "पासवर्ड में कम से कम एक विशेष वर्ण होना चाहिए",
"error_password_long"      : "पासवर्ड बहुत लंबा है",
"auth_signup_password_mismatch": "पासवर्ड मेल नहीं खाते हैं",
"error_name_empty"         : "नाम खाली नहीं हो सकता",
"error_name_short"         : "नाम में कम से कम 3 अक्षर होने चाहिए",

//Auth_OTP EMAIL VERIFICATION ---------------------------------------------------
"auth_otp_title"         : "अपना ईमेल सत्यापित करें",
"auth_otp_subtitle"      : "आपके ईमेल पर भेजा गया 5-अंकीय कोड दर्ज करें",
"auth_otp_resend_prefix" : "कोड नहीं मिला? ",
"auth_otp_resend_timer"  : "पुनः भेजें ",
"auth_otp_resend_button" : "कोड पुनः भेजें",
'auth_otp_invalid'       : 'अमान्य OTP। कृपया पुनः प्रयास करें',
'auth_otp_expired'       : 'OTP की समय सीमा समाप्त हो गई है। कृपया नया OTP अनुरोध करें',


//Auth_profile details ---------------------------------------------------
"profile_title"         : "प्रोफ़ाइल विवरण",
"profile_subtitle"      : "अपने बारे में बताएं",
"add_photo_title"       : "प्रोफ़ाइल फोटो जोड़ें",
"profile_name_label"    : "नाम",
"profile_name_hint"     : "अपना नाम दर्ज करें",
"profile_last_name_label": "अंतिम नाम",
"profile_last_name_hint": "अपना अंतिम नाम दर्ज करें",
"profile_country_code"  : "देश",
"profile_phone_label"   : "फ़ोन नंबर",
"profile_phone_hint"    : "अपना फोन नंबर दर्ज करें",
"profile_about_label"   : "परिचय",
"profile_about_hint"    : "नमस्ते! मैं FlowChat का उपयोग कर रहा हूँ।",
"profile_secure_title"  : "आपकी जानकारी सुरक्षित है",
"profile_secure_message": "हम आपकी गोपनीयता का सम्मान करते हैं और आपकी जानकारी कभी भी किसी के साथ साझा नहीं करेंगे।",
"profile_back_btn"      : "वापस",
"profile_continue_btn"  : "जारी रखें",
"profile_skip_btn"      : "छोड़ें",
"error_phone_short"     : "वैध फ़ोन नंबर दर्ज करें",
"search_country_hint"   : "देश या कोड खोजें",
"empty_no_data_title"   : "कोई परिणाम नहीं मिला",
"empty_no_data_sub"     : "देश या कोड खोजने का प्रयास करें",
"media_choose_photo"    : "फोटो चुनें",


};