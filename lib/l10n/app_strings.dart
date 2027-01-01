
class AppStrings{
 final String locale; const AppStrings(this.locale);
 bool get isFa=>locale=='fa';
 String t(String en,String fa)=>isFa?fa:en;
 String get appName=>'PromptBox';
 String get searchHint=>t('Search prompts…','جستجوی پرامپت…');
 String get home=>t('Home','خانه'); String get favorites=>t('Favorites','علاقه‌مندی‌ها');
 String get settings=>t('Settings','تنظیمات'); String get admin=>t('Admin Panel','پنل مدیریت');
 String get all=>t('All','همه'); String get copy=>t('Copy Prompt','کپی پرامپت');
 String get copied=>t('Copied to clipboard','کپی شد');
 String get unlock=>t('Unlock with rewarded ad (Demo)','باز کردن با تبلیغ جایزه‌دار (نمایشی)');
 String get locked=>t('Locked prompt','پرامپت قفل‌شده');
 String get language=>t('Language','زبان');
 String get remoteUpdate=>t('Check remote updates','بررسی به‌روزرسانی ابری');
 String get updated=>t('Prompts updated','پرامپت‌ها به‌روز شدند');
 String get noResults=>t('No prompts found','پرامپتی پیدا نشد');
 String get chooseLanguage=>t('Choose your language','زبان خود را انتخاب کنید');
 String get persian=>t('Persian (فارسی)','فارسی');
 String get english=>t('English','انگلیسی');
 String get adDemoNote=>t('DEMO AD: reward granted after full watch simulation. Closing early does NOT unlock.','تبلیغ نمایشی: پاداش فقط پس از تماشای کامل داده می‌شود. بستن زودهنگام قفل را باز نمی‌کند.');
 String get splashTagline=>t('Your AI prompt library','کتابخانه پرامپت‌های هوش مصنوعی شما');
 String get splashLoading=>t('Loading prompts…','در حال بارگذاری پرامپت‌ها…');
 String get chooseLanguageSub=>t('You can change it later in Settings','بعداً می‌توانید از تنظیمات تغییر دهید');
 String get continueTxt=>t('Continue','ادامه');
 String get edit=>t('Edit','ویرایش'); String get add=>t('Add','افزودن'); String get delete=>t('Delete','حذف'); String get save=>t('Save','ذخیره');
}
