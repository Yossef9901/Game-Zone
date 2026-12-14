# دليل المذاكرة العملي لمشروع GameZone

GameZone متجر تعليمي لعرض عروض Steam الحقيقية من CheapShark. تقدر تعمل Sign in بإيميل عينة وكلمة سر من 6 حروف على الأقل، أو تدخل كضيف. الدخول بيتنفذ على الجهاز وبيحفظ الإيميل أو علامة الضيف بس. عملية Checkout محاكاة بتفضّي السلة بعد التأكيد. مفيش Backend للحسابات أو طلب حقيقي أو دفع، وكلمة السر مش بتتخزن.

## خريطة الملفات والمسؤوليات

| الملف | الكلاسات والدوال المهمة |
| --- | --- |
| `lib/main.dart` | `main` بتشغّل `GameZoneApp`. `initState` بتنشئ الـ router مرة واحدة. `_restore` تفتح التخزين وترجع الثيم قبل الجلسة. `build` بيركب MultiProvider وMaterialApp.router. |
| `lib/routes/app_router.dart` | `AppRoutes` فيها أسماء المسارات. `createAppRouter` بتعمل redirect وStatefulShellRoute للتبويبات. `_destinationAfterSplash` بتراجع المسار المطلوب قبل ما تسمح بالرجوع له. `_RouteMessage` تعرض طريق رجوع للروابط غير الصالحة. |
| `lib/models/game_model.dart` | `Game.fromJson` يحوّل Map لكائن. `_parsePrice` بتحوّل السعر وتتحقق منه. `_text` و`_score` و`_rating` بيتعاملوا مع النصوص والتقييمات. `toJson` يحضّر التخزين. `usd` و`ratingLabel` للتنسيق. |
| `lib/services/api_service.dart` | `ApiService.fetchGames` بتعمل GET باستخدام Dio. `_messageFor` بتحوّل DioException لرسالة قابلة للعرض. `ApiException` بينقل الرسالة للـ provider. |
| `lib/services/storage_service.dart` | `open` تفتح SharedPreferences. `sessionEmail` و`prefersDark` يرجعوا إعدادات مكتوبة صح. `signIn` و`signOut` و`saveTheme` يعدلوا المفاتيح. `readGames` و`saveGames` يحولوا القوائم من وإلى JSON. |
| `lib/providers/games_provider.dart` | `visibleGames` تطلع نسخة مفلترة وترتبها. `search` و`changeSort` يحدثوا الفلاتر. `loadOnce` لبدء الصفحة أول مرة. `refresh` و`_load` للتحميل وإعادة المحاولة. |
| `lib/providers/session_provider.dart` | `restore` ترجع جلسة قديمة صالحة. `signIn` يحفظ الإيميل و`continueAsGuest` يحفظ علامة الضيف. `signOut` يمسح الجلسة ويبلّغ الـ router. |
| `lib/providers/theme_provider.dart` | `restore` تقرأ الثيم. `setDark` تبدّله فورًا وتحفظه، ولو الحفظ فشل بترجع الاختيار السابق. |
| `lib/providers/cart_provider.dart` | `add` يمنع نفس الـ ID مرتين، `remove` يشيله، `total` يجمع بالسنت، و`clear` تحفظ سلة فاضية وتمسح العناصر بعد التأكيد. |
| `lib/providers/favorites_provider.dart` | `contains` تحدد حالة القلب. `toggle` تضيف أو تشيل وترسل إشعار وتكتب القائمة. |
| `lib/screens/splash_screen.dart` | `SplashScreen` تعرض اللوجو والتحميل. `_start` تستدعي تهيئة التطبيق وتعرض Retry لو التخزين فشل. |
| `lib/screens/login_screen.dart` | `LoginScreen` فيها Form وvalidators وController للإيميل. `_signIn` تفصل بين إرسال الفورم والضيف. `dispose` تنظف Controller. |
| `lib/screens/main_screen.dart` | `MainScreen` تعرض العنوان وعداد السلة وBottomNavigationBar فوق فرع المسار النشط. |
| `lib/screens/home_screen.dart` | `HomeScreen` فيها Controller للبحث وRefreshIndicator وGridView. `_DealsBanner` تعرض مصدر البيانات واللوجو. |
| `lib/screens/game_details_screen.dart` | `open` تبعت Game للـ route. `build` تعرض اللعبة والأسعار والتقييم والقلب وزر السلة. |
| `lib/screens/favorites_screen.dart` | `FavoritesScreen` تعرض Empty State أو ListView.builder وتسمح بفتح التفاصيل وإزالة اللعبة. |
| `lib/screens/cart_screen.dart` | `CartScreen` تعرض العناصر والإجمالي. `_remove` تشيل عنصر. `_checkout` تنتظر قرار المستخدم وتعرض Order Confirmed عند التنفيذ. |
| `lib/screens/profile_screen.dart` | `ProfileScreen` تعرض الجلسة والإعدادات. `_logout` ينهي الجلسة. `_changeTheme` تبدّل الثيم. `_message` تعرض مشكلة الحفظ. |
| `lib/widgets/game_card.dart` | `GameCard` كارت العرض. `GameThumbnail` تحمّل الصورة أو البديل. `DealThumbnail` مقاس القوائم. `DiscountBadge` و`GamePrices` لعرض السعر. `FavoriteButton` و`AddToCartButton` للحالة المشتركة. |
| `lib/widgets/custom_button.dart` | `CustomButton` يعيد استعمال ElevatedButton مع أيقونة وعنوان وcallback. |
| `lib/utils/app_theme.dart` | `AppTheme._build` يكوّن ThemeData وColorScheme. `dark` و`light` يحتفظوا بهوية البنفسجي. |
| `assets/images/`، `android/`، `test/` | اللوجو الأصلي، ملفات Android والـ Manifest، واختبارات الموديل والشبكة وحالة البيع والتنقل والتجاوب. `pubspec.yaml` يسجل الصورة والحزم. |

## تشغيل التطبيق ومسار البيانات

1. `main()` بتشغّل الجذر. أول مسار Splash. التطبيق يفتح SharedPreferences مرة واحدة ويرجع الثيم الأول. بعد ده SessionProvider يحدد إذا فيه جلسة صالحة.
2. `refreshListenable: session` بيفهم go_router إن لازم يعيد تقييم `redirect` لما الجلسة تتغير. لو route محمي والمستخدم خارج، بيروح Login. الضغط على Continue as guest بيحفظ جلسة ضيف فعلًا.
3. واجهة `MaterialApp.router` مبنية بإعدادات راوتر بدل `home:`. الـ StatefulShellRoute بيدير تبويب Home وFavorites وCart وProfile. `goBranch` يحافظ على حالة التبويبات. `pushNamed` يفتح تفاصيل اللعبة و`pop` يرجع لنفس التبويب.
4. `HomeScreen.initState` تجهز Controller وتحدد callback بعد أول frame. أول طلب بيطلع من `GamesProvider.loadOnce` ثم `ApiService.fetchGames`. استدعاء الشبكة جوه build يعمل طلبات متكررة، عشان كده حطيناه في مرحلة البداية دي.
5. Dio بيبعت HTTP GET للـ CheapShark API بمعاملات Steam والصفحة الأولى. هو بيفك JSON، والموديل يحوّل الأسعار لو جاية كنص. `Game.fromJson` بيرفض سعر غير صالح ويقبل الحقول الاختيارية حتى لو ناقصة. `toJson` تحفظ نفس شكل البيانات في المفضلة والسلة.
6. `refresh` بتسجّل Future قبل ما `_load` تبدأ وتنبّه الشاشة. لو حصل Retry أو سحب للتحديث والطلب لسه شغال، الاتنين بيستنّوا نفس Future. البحث بيلمّ الألعاب المطابقة في قائمة جديدة، والترتيب بيتعمل على النسخة دي عشان Featured يفضل بترتيب الـ API.
7. فتح الكارت يبعت Game في `extra` مع ID في المسار. الراوتر يتحقق إنهم متطابقين. لما اللعبة مش موجودة في المسار، تظهر رسالة ترجعك للمتجر. صفحة التفاصيل بتستخدم نفس Providers عشان التغيير يبان في Home وFavorites والعداد.
8. السلة والمفضلة بتستخدم Map بمفتاح Game ID. تخزينهم عبارة عن List من نصوص JSON. عند Logout بنشيل مفتاح الجلسة لوحده. `ThemeProvider` بيحفظ boolean منفصل؛ `themeMode` يحدد مجموعة ألوان ورسومات Material 3 لكل الشاشات.

## مفاهيم تشرحها في العملي

| المفهوم | الشرح بالمصري |
| --- | --- |
| StatelessWidget وStatefulWidget وState | الأول بيستقبل المدخلات أو يقرأ Provider. التاني معاه كائن State يعيش عبر كذا build، زي كلمة السر باينة ولا مخفية. |
| BuildContext وbuild() | Context هو مكان الـ widget في الشجرة. `build` بيرسم بالمدخلات الحالية وممكن يتكرر كتير. |
| initState() وdispose() وsetState() | initState تهيئة مرة، dispose للتنضيف. setState يبلغ Flutter بتغيير محلي ويعيد بناء الجزء صاحب الحالة. بعد async راجع `mounted` قبل استخدام واجهة ممكن تكون اتقفلت. |
| Row وColumn وStack | Row جنْب بعض، Column تحت بعض، Stack حاجات فوق الصورة زي قلب وخصم. |
| Expanded وFlexible وWrap | Expanded بياخد الحيّز المتبقي، Flexible يسمح للعنوان يصغر، وWrap ينقل السعر لسطر تاني لو العرض ضيق. |
| ListView.builder وGridView | الأول يبني صفوف عند الحاجة، زي Favorites. GridView تبني كروت في أعمدة وعددها يتغير حسب عرض الشاشة وحجم النص. |
| Form وTextFormField وGlobalKey وController | Form تجمع الحقول. GlobalKey<FormState> توصلنا لـ validate. TextFormField فيه validator. Controller بيديك النص وصاحب الـ State ينظفه. |
| Future وasync وawait | Future وعد بنتيجة بعدين. async يسمح باستخدام await، والواجهة تقدر تكمل الرسم وهي مستنية الشبكة أو التخزين. |
| JSON وfromJson وAPI Service | JSON شكل تبادل البيانات. الخدمة تجيب الرد، وfactory `fromJson` يبني Game بدل ما نبعت Map للواجهات. |
| Dio وDioException وHTTP GET | Dio عميل الشبكة. GET بيجيب البيانات. DioException فيه نوع المشكلة والرد لو موجود. |
| Loading وError وEmpty وRetry | Loading يعني الطلب شغال. Error فيه رسالة وإعادة محاولة. Empty معناته طلب ناجح بلا عروض أو بحث بلا تطابق. |
| Provider وChangeNotifier وnotifyListeners | Provider يوصل للحالة من الشجرة. ChangeNotifier بيسمح بالاستماع. notifyListeners تقول للمستمعين إن الحالة اتغيرت. |
| MultiProvider وConsumer وread وwatch | MultiProvider يجمع الـ providers. Consumer يحدّ إعادة البناء زي العداد. watch يسجل اشتراك، read يشغّل فعل من callback. |
| shared_preferences | تخزين قيم بسيطة على الجهاز. الإيميل وحالة الضيف والثيم والقوائم لهم مفاتيح منفصلة. |
| go_router وMaterialApp.router وredirect | الراوتر يحدد المسار من الـ URL والجلسة. redirect هو الحارس. تمرير اللعبة بيتم من خلال extra. |
| ThemeData وColorScheme وThemeMode | ThemeData تجمع الألوان والخطوط والستايل. ColorScheme يحدد أدوار الألوان. ThemeMode يختار light أو dark. |
| ThemeProvider وDark Mode وLight Mode | Provider بيغير الاختيار فورًا ويحفظه؛ الثيم الداكن الافتراضي، واللايت له ألوان خاصة وتباين واضح. |
| Image.asset وImage.network | الأولى من ملف متسجل في pubspec، والثانية رابط من API. لو التحميل فشل بنعرض اللوجو المحلي. |
| RefreshIndicator وonRefresh وAlwaysScrollableScrollPhysics | Flutter بيعرض المؤشر لحد ما Future تخلص، والـ physics تسمح بالسحب حتى لو القائمة فاضية. |
| Responsive UI وLayoutBuilder وMediaQuery | LayoutBuilder يقيس ارتفاع السلة، وMediaQuery بيقرأ عرض الكتالوج وحجم النص عشان نغيّر عدد الأعمدة وارتفاع الكارت. |
| const وsuper.key وprivate | const بيسمح بإنشاء قيم ثابتة. super.key بيمرر هوية الـ widget للأب. الاسم اللي يبدأ بـ _ خاص بمكتبة Dart الحالية. |

## 65 سؤال متوقع وإجابته

| # | السؤال | الإجابة |
| --- | --- | --- |
| 1 | فكرة المشروع إيه؟ | عرض عروض Steam وتخزين المفضلة والسلة محليًا. |
| 2 | أول ملف بيشتغل؟ | `lib/main.dart` والدالة `main()`. |
| 3 | إيه اللي بيحصل في Splash؟ | التطبيق يقرأ إعدادات الجهاز والجلسة قبل فتح متجر أو Login. |
| 4 | فين طلب الـ API؟ | `ApiService.fetchGames` في `lib/services/api_service.dart`. |
| 5 | ليه Dio؟ | عميل HTTP فيه timeouts وأنواع أخطاء واضحة، وهو مطلوب في التكليف. |
| 6 | أي HTTP method هنا؟ | GET لجلب العروض. |
| 7 | ليه storeID قيمته 1؟ | CheapShark بيعبر عن Steam بالـ ID ده. |
| 8 | pageSize بيحدد إيه؟ | الحد الأقصى لعدد السجلات في الصفحة المطلوبة. |
| 9 | ليه مفيش pagination؟ | الشاشة تعرض صفحة مختارة فيها لحد 30 عرض. |
| 10 | User-Agent فايدته؟ | بيعرف CheapShark باسم التطبيق اللي عامل الطلب. |
| 11 | فرق اتصال وreceive timeout؟ | الأولى انتظار إنشاء الاتصال، والتانية انتظار بيانات الرد. |
| 12 | DioException بيتعالج فين؟ | داخل ApiService باستخدام النوع وكود HTTP لو موجود. |
| 13 | HTTP 429 معناه إيه؟ | الطلبات كتير خلال وقت قصير. |
| 14 | لو النت اتفصل؟ | تظهر رسالة اتصال. لو كانت فيه بيانات سابقة تفضل متاحة. |
| 15 | أمتى يظهر Loading؟ | في أول طلب، ومؤشر السحب في التحديث اليدوي. |
| 16 | فرق empty catalog وno results؟ | واحدة السيرفر رجّع فيها صفر، والتانية الفلتر ملاقاش تطابق. |
| 17 | Retry بيعمل إيه؟ | بيسأل الـ provider يجيب العروض من الشبكة تاني. |
| 18 | إيه اللي يمنع اتنين refresh في نفس الوقت؟ | استدعاء جديد يرجع نفس Future طول ما الطلب شغال. |
| 19 | البحث بيستدعي الشبكة؟ | لأ، بيفلتر العناوين الموجودة في الذاكرة. |
| 20 | ترتيب السعر على أنهي قيمة؟ | salePrice. |
| 21 | JSON يعني إيه؟ | صيغة نصية لتبادل بيانات منظمة. |
| 22 | `fromJson` فايدتها؟ | تبني Game مكتوب الأنواع من خريطة JSON. |
| 23 | ليه double.tryParse؟ | السعر ساعات بيرجع String. الدالة ترجع null لو القيمة بايظة. |
| 24 | ليه steamRating اختيارية؟ | بعض الألعاب مفيهاش تقييم. |
| 25 | gameID وdealID إيه الفرق؟ | اللعبة لها معرف والعرض له معرف منفصل. |
| 26 | toJson بيودّي البيانات فين؟ | لخريطة نقدر نحولها لنص قبل التخزين. |
| 27 | ليه Provider بدل Riverpod؟ | المشروع صغير وفيه Providers شغالة، وProvider بيدي نفس المطلوب ببنية سهلة للشرح. |
| 28 | ChangeNotifier ده إيه؟ | نوع من Flutter للكلاسات اللي تحتاج تنبّه مستمعين. |
| 29 | notifyListeners بتعمل إيه؟ | بتبلغ الوسائل المشتركة زي watch وConsumer إن البيانات اتغيرت. |
| 30 | MultiProvider فايدته؟ | يحط أكتر من Provider فوق الراوتر والشاشات. |
| 31 | read نستخدمه امتى؟ | لو هننفذ أمر زي toggle عند الضغط. |
| 32 | watch نستخدمه امتى؟ | لما نص أو زر يعتمد على قيمة وعايزينه يتحدث. |
| 33 | Consumer فين؟ | حوالين عداد السلة في MainScreen. |
| 34 | Stateless ممكن يتبني تاني؟ | آه، لما المدخل أو Provider المشترك يتغير. |
| 35 | مثال Stateful؟ | شاشة الدخول عشان حالة كلمة السر والـ Controller. |
| 36 | setState بتستخدم فين؟ | لما نبدّل ظهور كلمة السر أو نغيّر حالة الزر أثناء الحفظ. |
| 37 | إيه BuildContext؟ | مكان widget في الشجرة، منه نلاقي Theme أو Router أو Provider. |
| 38 | ليه dispose مهم؟ | ينضف الـ Controller والمستمعين بعد إزالة الشاشة. |
| 39 | mounted بيتحقق من إيه؟ | إن الـ State أو context لسه متوصل بالشجرة بعد await. |
| 40 | GlobalKey<FormState> بيعمل إيه؟ | بيوصل لدالة validate بتاعة الفورم. |
| 41 | التحقق من كلمة السر بيطلب إيه؟ | قيمة موجودة وطولها 6 على الأقل بعد حذف المسافات على الأطراف. |
| 42 | كلمة السر بتتخزن؟ | لأ، بنستخدمها للتحقق من الفورم بس. |
| 43 | go_router غير إيه في الجذر؟ | الجذر بقى MaterialApp.router. |
| 44 | Route Guard بيشتغل إزاي؟ | redirect يبص على جاهزية الجلسة وهل مسموح بالدخول. |
| 45 | ليه refreshListenable؟ | عشان الراوتر يعيد تقييم الحارس بعد الدخول والخروج. |
| 46 | لو فتحت Cart من غير دخول؟ | الراوتر يودّيك Login. |
| 47 | الضغط على Continue as guest بيعمل إيه؟ | بيكتب علامة ضيف في SharedPreferences. |
| 48 | إزاي بنمرر لعبة؟ | pushNamed يبعت Game في extra وID في pathParameters. |
| 49 | لو تفاصيل اتفتحت من غير Game؟ | تظهر رسالة رجوع للمتجر. |
| 50 | التبويبات بتحافظ على إيه؟ | حالة التنقل والصفحات داخل كل branch. |
| 51 | Logout بيمسح إيه؟ | مفتاح الجلسة فقط. |
| 52 | المفضلة بتفضل بعد الريستارت إزاي؟ | القائمة بتتقرأ من التخزين لما FavoritesProvider يتعمل. |
| 53 | ليه السلة مفيهاش تكرار؟ | Map بمفتاح game.id وcontains قبل الإضافة. |
| 54 | الإجمالي بيتحسب إزاي؟ | بنجمع بالسنت، وبعدها نحول لدولار. |
| 55 | Cancel بيغير السلة؟ | لأ، نتيجة الحوار false. |
| 56 | Confirm بيعمل إيه؟ | بيمسح السلة المحلية ويظهر Order Confirmed. |
| 57 | إيه الثيم الافتراضي؟ | Dark، لحد ما المستخدم يغيّر اختياره. |
| 58 | التطبيق بيفتكر الثيم إزاي؟ | ThemeProvider بيحفظ boolean وبيرجعه من SharedPreferences. |
| 59 | ليه ColorScheme مهم؟ | بيحدد لون السطح والنص والـ primary حسب الثيم بدون اختيار عشوائي في كل شاشة. |
| 60 | Image.asset متسجلة فين؟ | تحت assets في pubspec.yaml وبنشوفها في Splash وLogin والبانر. |
| 61 | لو Thumbnail مش شغالة؟ | GameThumbnail تعرض الملف المحلي كبديل. |
| 62 | Pull-to-Refresh بيعمل طلب بجد؟ | آه، onRefresh بينادي refresh ويستنى طلب Dio. |
| 63 | إزاي نسحب والقائمة فاضية؟ | AlwaysScrollableScrollPhysics على CustomScrollView. |
| 64 | إيه اللي بيمنع عنوان طويل يبوّظ الكارت؟ | سطرين وellipsis للعنوان، وWrap للسعر، ومقاسات تتغير حسب العرض والنص. |
| 65 | ليه const وsuper.key؟ | const للقيم الثابتة، وsuper.key بيمرر المفتاح وبيحافظ على هوية الـ widget. |

## 10 تمارين عملية بالحل

1. **غيّر طول كلمة السر لـ 8.** في validator حقل Password في `login_screen.dart` غيّر شرط `length < 6` والرسالة. غيّر بيانات الاختبار لو كانت بتتوقع النص القديم.
2. **ابدأ بأقل سعر.** خَلّي القيمة الابتدائية لـ `sort` في `GamesProvider` هي `GameSort.lowestPrice`. الـ PopupMenu هتعرض الاختيار الحالي تلقائيًا.
3. **اعمل ترتيب بالاسم.** ضيف `byTitle('Name')` في `GameSort`، وضيف case في `visibleGames` ترتب بــ `a.title.toLowerCase().compareTo(b.title.toLowerCase())`. الـ PopupMenu بتقرأ `GameSort.values` فالاختيار هيظهر تلقائي.
4. **أضف زر مسح البحث.** ضيف suffixIcon في InputDecoration ينفّذ `_search.clear(); context.read<GamesProvider>().search('');`. مسح Controller بالكود محتاج تحديث Provider بنفسك.
5. **اختبر عدم التكرار.** في `shopping_providers_test.dart` ابعت كائنين بنفس ID وأرقام صفقات مختلفة. استخدم `expect(cart.count, 1)` قبل إضافة لعبة تانية.
6. **اختبر رسالة السيرفر.** في network test استخدم `DioExceptionType.badResponse` مع `statusCode: 500`. توقّع `ApiException` ورسالة فيها `temporarily`.
7. **اعرض مبلغ التوفير في السلة.** ابدأ بـ `var savings = 0.0;` واعمل loop على `cart.games`. في كل لفة زوّد `game.normalPrice - game.salePrice` على `savings`، واعرض الناتج بـ `Game.usd(savings)`.
8. **اعرض عداد مفضلة.** داخل مكان العنوان في MainScreen استخدم `Consumer<FavoritesProvider>` وخلي النص يعرض `favorites.games.length` للتاب المناسب.
9. **جرّب الضيف بعد الخروج.** ادخل كضيف، احفظ لعبة، اعمل Log out، ادخل تاني. الاختبار البرمجي يفتح `Preferences` بعد `signOut` ويقارن قائمة favorites قبل وبعد.
10. **اختبر ثبات الثيم بعد إعادة التشغيل.** اختار Light ثم اقفل وافتح التطبيق. في unit test نادِ `await themes.setDark(false)` وبعدين اعمل `ThemeProvider()..restore(storage)` وتوقّع `ThemeMode.light`.

## شرح المصدر سطر بسطر

الملحق تحت بيطابق أرقام سطور ملفات `lib/` بعد التنسيق. السطور الفاضية مسافات للتنظيم.


### `lib/main.dart`

<details>
<summary>افتح شرح 87 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>import 'package:flutter/material.dart';</code> | استيراد Widgets وMaterial 3 والثيم والـ dialogs. |
| 2 | <code>import 'package:go_router/go_router.dart';</code> | استيراد المسارات وعمليات التنقل والحارس. |
| 3 | <code>import 'package:provider/provider.dart';</code> | استيراد Consumer وMultiProvider وقراءة الحالة من context. |
| 4 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 5 | <code>import 'providers/cart_provider.dart';</code> | استيراد الأنواع والدوال من ملف cart_provider.dart. |
| 6 | <code>import 'providers/favorites_provider.dart';</code> | استيراد الأنواع والدوال من ملف favorites_provider.dart. |
| 7 | <code>import 'providers/games_provider.dart';</code> | استيراد الأنواع والدوال من ملف games_provider.dart. |
| 8 | <code>import 'providers/session_provider.dart';</code> | استيراد الأنواع والدوال من ملف session_provider.dart. |
| 9 | <code>import 'providers/theme_provider.dart';</code> | استيراد الأنواع والدوال من ملف theme_provider.dart. |
| 10 | <code>import 'routes/app_router.dart';</code> | استيراد الأنواع والدوال من ملف app_router.dart. |
| 11 | <code>import 'services/api_service.dart';</code> | استيراد الأنواع والدوال من ملف api_service.dart. |
| 12 | <code>import 'services/storage_service.dart';</code> | استيراد الأنواع والدوال من ملف storage_service.dart. |
| 13 | <code>import 'utils/app_theme.dart';</code> | استيراد الأنواع والدوال من ملف app_theme.dart. |
| 14 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 15 | <code>void main() =&gt; runApp(const GameZoneApp());</code> | بيشغّل واجهة Flutter ويحط Widget الجذر. |
| 16 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 17 | <code>class GameZoneApp extends StatefulWidget {</code> | بداية تعريف GameZoneApp، Widget لها State خاص. |
| 18 | <code>const GameZoneApp({super.key, this.api, this.initialLocation});</code> | بيحدد نقطة الدخول للـ router قبل فحص الجلسة. |
| 19 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 20 | <code>final ApiService? api;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 21 | <code>final String? initialLocation;</code> | بيحدد نقطة الدخول للـ router قبل فحص الجلسة. |
| 22 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 23 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 24 | <code>State&lt;GameZoneApp&gt; createState() =&gt; _GameZoneAppState();</code> | بيربط StatefulWidget بكائن State الخاص بها. |
| 25 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 26 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 27 | <code>class _GameZoneAppState extends State&lt;GameZoneApp&gt; {</code> | بداية تعريف _GameZoneAppState، الحالة اللي بتفضل موجودة طول ما الشاشة مركبة. |
| 28 | <code>final _session = SessionProvider();</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 29 | <code>final _theme = ThemeProvider();</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 30 | <code>late final GoRouter _router;</code> | بنعرف متغير للراوتر يتعيّن مرة واحدة وقت تهيئة الـ State. |
| 31 |  | سطر فاضي للتنظيم. |
| 32 | <code>@override</code> | بيكمل الشرط أو قيمة العنصر اللي اتحدد في السطور اللي فوق. |
| 33 | <code>void initState() {</code> | بنجهز الراوتر مرة واحدة لما الـ State تتعمل. |
| 34 | <code>super.initState();</code> | بنجهز الراوتر مرة واحدة لما الـ State تتعمل. |
| 35 | <code>_router = createAppRouter(</code> | بنربط الراوتر بالجلسة، ودالة الاسترجاع، والمسار الأول. |
| 36 | <code>_session,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 37 | <code>onRestore: _restore,</code> | بيربط شاشة Splash بتهيئة التخزين والجلسة والثيم. |
| 38 | <code>initialLocation: widget.initialLocation ?? '/',</code> | بيحدد نقطة الدخول للـ router قبل فحص الجلسة. |
| 39 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 40 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 41 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 42 | <code>Future&lt;void&gt; _restore() async {</code> | بيفتح التخزين المحلي قبل الانتقال لشاشة تانية. |
| 43 | <code>final storage = await StorageService.open();</code> | بيفتح التخزين المحلي قبل الانتقال لشاشة تانية. |
| 44 | <code>if (!mounted) return;</code> | يتأكد إن الواجهة لسه مركبة قبل لمس سياقها أو حالتها. |
| 45 |  | سطر فاضي للتنظيم. |
| 46 | <code>// Restore the theme before the session sends the router past the splash screen.</code> | بيوضح ليه لازم الثيم يتجهز قبل ما الراوتر يفتح شاشة بعد Splash. |
| 47 | <code>_theme.restore(storage);</code> | بيستدعي _theme.restore بالوسائط اللي بعده. |
| 48 | <code>await Future&lt;void&gt;.delayed(const Duration(milliseconds: 650));</code> | بيسيب شاشة Splash ظاهرة وقت قصير قبل استعادة الجلسة. |
| 49 | <code>if (mounted) _session.restore(storage);</code> | يتأكد إن الواجهة لسه مركبة قبل لمس سياقها أو حالتها. |
| 50 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 51 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 52 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 53 | <code>void dispose() {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 54 | <code>_router.dispose();</code> | بينظف كائن أو الاشتراك الخاص به من الذاكرة عند الإزالة. |
| 55 | <code>_theme.dispose();</code> | بينظف كائن أو الاشتراك الخاص به من الذاكرة عند الإزالة. |
| 56 | <code>_session.dispose();</code> | بينظف كائن أو الاشتراك الخاص به من الذاكرة عند الإزالة. |
| 57 | <code>super.dispose();</code> | بينظف كائن أو الاشتراك الخاص به من الذاكرة عند الإزالة. |
| 58 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 59 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 60 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 61 | <code>Widget build(BuildContext context) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 62 | <code>return MultiProvider(</code> | بيعرض كل الـ Providers للشاشات اللي تحتها. |
| 63 | <code>providers: [</code> | بيحدد قيمة الوسيط المسمّى providers للعنصر المفتوح. |
| 64 | <code>ChangeNotifierProvider.value(value: _session),</code> | بيشارك Provider موجود وملكيته عند صاحب الجذر. |
| 65 | <code>ChangeNotifierProvider.value(value: _theme),</code> | بيشارك Provider موجود وملكيته عند صاحب الجذر. |
| 66 | <code>// These stores are created lazily, after the router has restored the session.</code> | تعليق بيوضح سبب اختيار التنفيذ من غير ما يتنفذ. |
| 67 | <code>ChangeNotifierProvider(create: (_) =&gt; CartProvider(_session.storage)),</code> | بيعمل Provider تحت MultiProvider لما أول مستهلك يطلبه. |
| 68 | <code>ChangeNotifierProvider(</code> | بيعمل Provider تحت MultiProvider لما أول مستهلك يطلبه. |
| 69 | <code>create: (_) =&gt; FavoritesProvider(_session.storage),</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 70 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 71 | <code>ChangeNotifierProvider(</code> | بيعمل Provider تحت MultiProvider لما أول مستهلك يطلبه. |
| 72 | <code>create: (_) =&gt; GamesProvider(widget.api ?? ApiService()),</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 73 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 74 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 75 | <code>child: Consumer&lt;ThemeProvider&gt;(</code> | بيرسم الجزء اللي يعتمد على Provider ويعيد بناءه مع تغيّر القيمة. |
| 76 | <code>builder: (context, theme, child) =&gt; MaterialApp.router(</code> | بيربط Material 3 بمسارات go_router بدل اختيار صفحة ثابتة. |
| 77 | <code>title: 'GameZone – Gaming Store',</code> | بيضبط خاصية title للعنصر الحالي. |
| 78 | <code>debugShowCheckedModeBanner: false,</code> | بيحدد قيمة الوسيط المسمّى debugShowCheckedModeBanner للعنصر المفتوح. |
| 79 | <code>theme: AppTheme.light,</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 80 | <code>darkTheme: AppTheme.dark,</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 81 | <code>themeMode: theme.mode,</code> | بيختار Light أو Dark على مستوى التطبيق. |
| 82 | <code>routerConfig: _router,</code> | بيربط Material 3 بمسارات go_router بدل اختيار صفحة ثابتة. |
| 83 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 84 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 85 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 86 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 87 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>


### `lib/models/game_model.dart`

<details>
<summary>افتح شرح 113 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>class Game {</code> | بداية تعريف Game ومسؤوليته موضحة في خريطة الملفات. |
| 2 | <code>const Game({</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 3 | <code>required this.id,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 4 | <code>required this.dealId,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 5 | <code>required this.title,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 6 | <code>required this.thumbnail,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 7 | <code>required this.salePrice,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 8 | <code>required this.normalPrice,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 9 | <code>required this.discount,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 10 | <code>this.steamRating,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 11 | <code>this.steamRatingText,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 12 | <code>this.metacriticScore,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 13 | <code>});</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 14 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 15 | <code>final String id;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 16 | <code>final String dealId;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 17 | <code>final String title;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 18 | <code>final String? thumbnail;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 19 | <code>final double salePrice;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 20 | <code>final double normalPrice;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 21 | <code>final double discount;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 22 | <code>final int? steamRating;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 23 | <code>final String? steamRatingText;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 24 | <code>final int? metacriticScore;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 25 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 26 | <code>factory Game.fromJson(Map&lt;String, dynamic&gt; json) {</code> | بيحوّل بين كائن Game وخرائط JSON والنص اللي ينفع يتخزن. |
| 27 | <code>final id = _text(json['gameID']);</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 28 | <code>final dealId = _text(json['dealID']);</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 29 | <code>final title = _text(json['title']);</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 30 | <code>if (id == null &#124;&#124; dealId == null &#124;&#124; title == null) {</code> | بيتأكد إن معرف اللعبة ومعرف العرض والعنوان موجودين قبل ما يكمل. |
| 31 | <code>throw const FormatException('Missing or invalid game deal fields');</code> | بيفصل البيانات غير المتوقعة عن نجاح الطلب أو نقص سجل واحد. |
| 32 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 33 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 34 | <code>final sale = _parsePrice(json['salePrice']);</code> | بيحوّل سعر من السجل لرقم صالح. |
| 35 | <code>final normal = _parsePrice(json['normalPrice']);</code> | بيحوّل سعر من السجل لرقم صالح. |
| 36 |  | سطر فاضي للتنظيم. |
| 37 | <code>final savings = double.tryParse('${json['savings']}');</code> | بيتحقق من تحويل أرقام العرض أو النطاق المطلوب من غير انهيار. |
| 38 | <code>double discount = 0;</code> | بيبدأ الخصم بصفر لو مفيش نسبة ولا فرق بين السعرين. |
| 39 | <code>if (savings != null &amp;&amp; savings.isFinite) {</code> | بيستخدم النسبة اللي رجعت من الـ API لو هي رقم صالح. |
| 40 | <code>discount = savings.clamp(0, 100).toDouble();</code> | بيخلي النسبة بين صفر ومية. |
| 41 | <code>} else if (normal &gt; sale) {</code> | لو سعر البيع أقل من السعر العادي، نقدر نحسب نسبة الخصم. |
| 42 | <code>discount = (normal - sale) / normal * 100;</code> | بيقسم الفرق على السعر الأصلي ويضربه في مية. |
| 43 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 44 |  | سطر فاضي للتنظيم. |
| 45 | <code>// Saved deals omit the count. Hide the rating only when the count is zero.</code> | بيوضح إن السجل المحفوظ ممكن يكون فيه تقييم حتى من غير عدد المراجعات. |
| 46 | <code>final hasNoSteamReviews = _score(json['steamRatingCount']) == 0;</code> | لو عدد المراجعات صفر، التقييم ونصه يفضلوا null. |
| 47 | <code>return Game(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 48 | <code>id: id,</code> | بيحدد قيمة الوسيط المسمّى id للعنصر المفتوح. |
| 49 | <code>dealId: dealId,</code> | بيحدد قيمة الوسيط المسمّى dealId للعنصر المفتوح. |
| 50 | <code>title: title,</code> | بيضبط خاصية title للعنصر الحالي. |
| 51 | <code>thumbnail: _text(json['thumb']),</code> | بيحدد قيمة الوسيط المسمّى thumbnail للعنصر المفتوح. |
| 52 | <code>salePrice: sale,</code> | بيحدد قيمة الوسيط المسمّى salePrice للعنصر المفتوح. |
| 53 | <code>normalPrice: normal,</code> | بيحدد قيمة الوسيط المسمّى normalPrice للعنصر المفتوح. |
| 54 | <code>discount: discount,</code> | بيحط النسبة اللي حسبناها في كائن اللعبة. |
| 55 | <code>steamRating: hasNoSteamReviews</code> | لو عدد المراجعات صفر، التقييم ونصه يفضلوا null. |
| 56 | <code>? null</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 57 | <code>: _rating(json['steamRatingPercent']),</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 58 | <code>steamRatingText: hasNoSteamReviews</code> | لو عدد المراجعات صفر، التقييم ونصه يفضلوا null. |
| 59 | <code>? null</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 60 | <code>: _text(json['steamRatingText']),</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 61 | <code>metacriticScore: _rating(json['metacriticScore'], zeroIsMissing: true),</code> | بيحدد قيمة الوسيط المسمّى metacriticScore للعنصر المفتوح. |
| 62 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 63 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 64 |  | سطر فاضي للتنظيم. |
| 65 | <code>static double _parsePrice(Object? value) {</code> | دالة واحدة بنستخدمها لتحويل سعر البيع والسعر الأصلي. |
| 66 | <code>final price = double.tryParse('$value');</code> | بيحوّل القيمة لنص ويحاول يقراها كرقم عشري. |
| 67 | <code>if (price == null &#124;&#124; !price.isFinite &#124;&#124; price &lt; 0) {</code> | بيرفض السعر الناقص أو السالب أو غير المحدود. |
| 68 | <code>throw const FormatException('Missing or invalid game deal fields');</code> | بيبعت خطأ للجزء المسئول عن التعامل مع العملية. |
| 69 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 70 | <code>return price;</code> | بيرجع السعر بعد ما يتأكد إنه صالح. |
| 71 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 72 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 73 | <code>static String? _text(Object? value) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 74 | <code>final text = value?.toString().trim();</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 75 | <code>return text == null &#124;&#124; text.isEmpty ? null : text;</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 76 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 77 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 78 | <code>static int? _score(Object? value) =&gt; int.tryParse('$value');</code> | بيتحقق من تحويل أرقام العرض أو النطاق المطلوب من غير انهيار. |
| 79 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 80 | <code>static int? _rating(Object? value, {bool zeroIsMissing = false}) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 81 | <code>final score = _score(value);</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 82 | <code>if (score == null &#124;&#124; score &lt; 0 &#124;&#124; score &gt; 100) {</code> | بيستبعد تقييم ناقص أو برّه نطاق صفر لمية. |
| 83 | <code>return null;</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 84 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 85 | <code>if (zeroIsMissing &amp;&amp; score == 0) return null;</code> | بيتعامل مع الصفر كقيمة ناقصة في Metacritic لما الاختيار ده يكون مفعّل. |
| 86 | <code>return score;</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 87 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 88 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 89 | <code>// Use the same keys for stored deals so restoring them can reuse fromJson.</code> | تعليق بيوضح سبب اختيار التنفيذ من غير ما يتنفذ. |
| 90 | <code>Map&lt;String, dynamic&gt; toJson() =&gt; {</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 91 | <code>'gameID': id,</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 92 | <code>'dealID': dealId,</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 93 | <code>'title': title,</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 94 | <code>'thumb': thumbnail,</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 95 | <code>'salePrice': salePrice,</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 96 | <code>'normalPrice': normalPrice,</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 97 | <code>'savings': discount,</code> | بيتحقق من تحويل أرقام العرض أو النطاق المطلوب من غير انهيار. |
| 98 | <code>'steamRatingPercent': steamRating,</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 99 | <code>'steamRatingText': steamRatingText,</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 100 | <code>'metacriticScore': metacriticScore,</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 101 | <code>};</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 102 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 103 | <code>String get saleLabel =&gt; usd(salePrice);</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 104 | <code>String get normalLabel =&gt; usd(normalPrice);</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 105 | <code>String get discountLabel =&gt; '-${discount.round()}%';</code> | بيجهز قيمة رقمية زي تجميع مبلغ بالسنت أو تنسيقه. |
| 106 | <code>String? get ratingLabel {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 107 | <code>if (steamRating != null) return 'Steam $steamRating%';</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 108 | <code>if (metacriticScore != null) return 'Metacritic $metacriticScore/100';</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 109 | <code>return null;</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 110 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 111 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 112 | <code>static String usd(double amount) =&gt; '\$${amount.toStringAsFixed(2)}';</code> | بيجهز قيمة رقمية زي تجميع مبلغ بالسنت أو تنسيقه. |
| 113 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>


### `lib/providers/cart_provider.dart`

<details>
<summary>افتح شرح 49 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>import 'package:flutter/foundation.dart';</code> | استيراد ChangeNotifier عشان الحالة تبعت إشعارات. |
| 2 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 3 | <code>import '../models/game_model.dart';</code> | استيراد الأنواع والدوال من ملف game_model.dart. |
| 4 | <code>import '../services/storage_service.dart';</code> | استيراد الأنواع والدوال من ملف storage_service.dart. |
| 5 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 6 | <code>class CartProvider extends ChangeNotifier {</code> | بداية تعريف CartProvider، Provider يقدر يبلّغ المستمعين. |
| 7 | <code>CartProvider(this._storage)</code> | بيستدعي CartProvider بالوسائط اللي بعده. |
| 8 | <code>: _games = {for (final game in _storage.readGames('cart')) game.id: game};</code> | بيستخدم game ID كمفتاح للإضافة أو الإزالة ومنع التكرار. |
| 9 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 10 | <code>final StorageService _storage;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 11 | <code>final Map&lt;String, Game&gt; _games;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 12 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 13 | <code>List&lt;Game&gt; get games =&gt; _games.values.toList();</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 14 | <code>int get count =&gt; _games.length;</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 15 | <code>bool contains(String gameId) =&gt; _games.containsKey(gameId);</code> | بيستخدم game ID كمفتاح للإضافة أو الإزالة ومنع التكرار. |
| 16 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 17 | <code>// Add prices in cents to avoid rounding each step of a dollar total.</code> | تعليق بيوضح سبب اختيار التنفيذ من غير ما يتنفذ. |
| 18 | <code>double get total {</code> | بيكمل الشرط أو قيمة العنصر اللي اتحدد في السطور اللي فوق. |
| 19 | <code>var totalCents = 0;</code> | بنبدأ إجمالي السلة بصفر سنت. |
| 20 | <code>for (final game in _games.values) {</code> | بنعدي على كل لعبة موجودة في السلة. |
| 21 | <code>totalCents += (game.salePrice * 100).round();</code> | بنحوّل سعر اللعبة لسنتات صحيحة ونضيفها للإجمالي. |
| 22 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 23 | <code>return totalCents / 100;</code> | بنحوّل الإجمالي للدولار وقت عرضه. |
| 24 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 25 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 26 | <code>Future&lt;void&gt; add(Game game) async {</code> | بيعرف أو يستنى عملية غير متزامنة من غير ما يوقف رسم الواجهة. |
| 27 | <code>if (contains(game.id)) return;</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 28 | <code>_games[game.id] = game;</code> | بيستخدم game ID كمفتاح للإضافة أو الإزالة ومنع التكرار. |
| 29 | <code>await _notifyAndSave();</code> | بعد إضافة أو إزالة لعبة، بنبلّغ الواجهة وبنحفظ حالة السلة. |
| 30 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 31 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 32 | <code>Future&lt;void&gt; remove(String gameId) async {</code> | بيعرف أو يستنى عملية غير متزامنة من غير ما يوقف رسم الواجهة. |
| 33 | <code>if (_games.remove(gameId) != null) {</code> | لو الـ ID موجود، بنشيل اللعبة ونحفظ التغيير. |
| 34 | <code>await _notifyAndSave();</code> | بعد إضافة أو إزالة لعبة، بنبلّغ الواجهة وبنحفظ حالة السلة. |
| 35 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 36 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 37 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 38 | <code>Future&lt;void&gt; clear() async {</code> | بيعرف أو يستنى عملية غير متزامنة من غير ما يوقف رسم الواجهة. |
| 39 | <code>// Keep the cart visible if saving the completed checkout fails.</code> | بيوضح إن عناصر السلة هتفضل لو عملية حفظ الـ Checkout فشلت. |
| 40 | <code>await _storage.saveGames('cart', []);</code> | بيعرف أو يستنى عملية غير متزامنة من غير ما يوقف رسم الواجهة. |
| 41 | <code>_games.clear();</code> | بيستخدم game ID كمفتاح للإضافة أو الإزالة ومنع التكرار. |
| 42 | <code>notifyListeners();</code> | بينبه الـ widgets أو الراوتر بعد تغيّر الحالة. |
| 43 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 44 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 45 | <code>Future&lt;void&gt; _notifyAndSave() async {</code> | بعد إضافة أو إزالة لعبة، بنبلّغ الواجهة وبنحفظ حالة السلة. |
| 46 | <code>notifyListeners();</code> | بينبه الـ widgets أو الراوتر بعد تغيّر الحالة. |
| 47 | <code>await _storage.saveGames('cart', games);</code> | بيعرف أو يستنى عملية غير متزامنة من غير ما يوقف رسم الواجهة. |
| 48 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 49 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>


### `lib/providers/favorites_provider.dart`

<details>
<summary>افتح شرح 29 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>import 'package:flutter/foundation.dart';</code> | استيراد ChangeNotifier عشان الحالة تبعت إشعارات. |
| 2 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 3 | <code>import '../models/game_model.dart';</code> | استيراد الأنواع والدوال من ملف game_model.dart. |
| 4 | <code>import '../services/storage_service.dart';</code> | استيراد الأنواع والدوال من ملف storage_service.dart. |
| 5 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 6 | <code>class FavoritesProvider extends ChangeNotifier {</code> | بداية تعريف FavoritesProvider، Provider يقدر يبلّغ المستمعين. |
| 7 | <code>FavoritesProvider(this._storage)</code> | بيستدعي FavoritesProvider بالوسائط اللي بعده. |
| 8 | <code>: _games = {</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 9 | <code>for (final game in _storage.readGames('favorites')) game.id: game,</code> | بيستخدم game ID كمفتاح للإضافة أو الإزالة ومنع التكرار. |
| 10 | <code>};</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 11 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 12 | <code>final StorageService _storage;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 13 | <code>final Map&lt;String, Game&gt; _games;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 14 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 15 | <code>List&lt;Game&gt; get games =&gt; _games.values.toList();</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 16 | <code>bool contains(String gameId) =&gt; _games.containsKey(gameId);</code> | بيستخدم game ID كمفتاح للإضافة أو الإزالة ومنع التكرار. |
| 17 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 18 | <code>Future&lt;void&gt; toggle(Game game) async {</code> | بيعرف أو يستنى عملية غير متزامنة من غير ما يوقف رسم الواجهة. |
| 19 | <code>if (contains(game.id)) {</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 20 | <code>_games.remove(game.id);</code> | بيستخدم game ID كمفتاح للإضافة أو الإزالة ومنع التكرار. |
| 21 | <code>} else {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 22 | <code>_games[game.id] = game;</code> | بيستخدم game ID كمفتاح للإضافة أو الإزالة ومنع التكرار. |
| 23 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 24 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 25 | <code>// Rebuild the UI immediately, then persist the new list.</code> | تعليق بيوضح سبب اختيار التنفيذ من غير ما يتنفذ. |
| 26 | <code>notifyListeners();</code> | بينبه الـ widgets أو الراوتر بعد تغيّر الحالة. |
| 27 | <code>await _storage.saveGames('favorites', games);</code> | بيعرف أو يستنى عملية غير متزامنة من غير ما يوقف رسم الواجهة. |
| 28 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 29 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>


### `lib/providers/games_provider.dart`

<details>
<summary>افتح شرح 96 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>import 'package:flutter/foundation.dart';</code> | استيراد ChangeNotifier عشان الحالة تبعت إشعارات. |
| 2 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 3 | <code>import '../models/game_model.dart';</code> | استيراد الأنواع والدوال من ملف game_model.dart. |
| 4 | <code>import '../services/api_service.dart';</code> | استيراد الأنواع والدوال من ملف api_service.dart. |
| 5 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 6 | <code>enum GameSort {</code> | كل اختيار ترتيب له اسم ونص عرض واحد بنستخدمه في القائمة. |
| 7 | <code>featured('Featured'),</code> | الخيار الأول يعرض العروض بترتيب الـ API. |
| 8 | <code>lowestPrice('Lowest price'),</code> | الخيار ده يبدأ بأقل سعر بيع. |
| 9 | <code>biggestDiscount('Biggest discount');</code> | الخيار ده يبدأ بأكبر نسبة خصم. |
| 10 |  | سطر فاضي للتنظيم. |
| 11 | <code>const GameSort(this.label);</code> | الـ constructor بيحفظ النص المرتبط بكل اختيار. |
| 12 |  | سطر فاضي للتنظيم. |
| 13 | <code>final String label;</code> | ده النص اللي بيتعرض للمستخدم في قائمة الترتيب. |
| 14 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 15 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 16 | <code>class GamesProvider extends ChangeNotifier {</code> | بداية تعريف GamesProvider، Provider يقدر يبلّغ المستمعين. |
| 17 | <code>GamesProvider(this._api);</code> | بيستدعي GamesProvider بالوسائط اللي بعده. |
| 18 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 19 | <code>final ApiService _api;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 20 | <code>List&lt;Game&gt; _games = [];</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 21 | <code>bool isLoading = false;</code> | بيحدد وقت عرض التحميل، البيانات الموجودة، أو الحالة الفاضية. |
| 22 | <code>String? error;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 23 | <code>String _query = '';</code> | بيفلتر أو يرتب نسخة الداتا الموجودة في الذاكرة حسب اختيار المستخدم. |
| 24 | <code>GameSort sort = GameSort.featured;</code> | بيفلتر أو يرتب نسخة الداتا الموجودة في الذاكرة حسب اختيار المستخدم. |
| 25 | <code>Future&lt;void&gt;? _request;</code> | بيبدأ تحميل أو يشترك في الطلب الجاري بدل ما يكرر الطلب. |
| 26 | <code>bool _started = false;</code> | بيحدد وقت عرض التحميل، البيانات الموجودة، أو الحالة الفاضية. |
| 27 | <code>String get query =&gt; _query;</code> | بيفلتر أو يرتب نسخة الداتا الموجودة في الذاكرة حسب اختيار المستخدم. |
| 28 | <code>bool get hasStarted =&gt; _started;</code> | بيحدد وقت عرض التحميل، البيانات الموجودة، أو الحالة الفاضية. |
| 29 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 30 | <code>List&lt;Game&gt; get visibleGames {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 31 | <code>final matches = &lt;Game&gt;[];</code> | قائمة جديدة للعروض اللي بتطابق البحث. |
| 32 | <code>for (final game in _games) {</code> | بيعدي على العروض اللي اتحملت من الـ API. |
| 33 | <code>if (game.title.toLowerCase().contains(_query)) {</code> | بيقارن العنوان بعد تحويله لحروف صغيرة عشان البحث يشتغل بغض النظر عن حالة الحروف. |
| 34 | <code>matches.add(game);</code> | بيضّيف اللعبة لو عنوانها مطابق. |
| 35 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 36 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 37 |  | سطر فاضي للتنظيم. |
| 38 | <code>// Sort the matches so switching back to Featured restores the API order.</code> | بيوضح إن ترتيب النسخة يمنع تغيير ترتيب Featured الأصلي. |
| 39 | <code>switch (sort) {</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 40 | <code>case GameSort.featured:</code> | بيفلتر أو يرتب نسخة الداتا الموجودة في الذاكرة حسب اختيار المستخدم. |
| 41 | <code>break;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 42 | <code>case GameSort.lowestPrice:</code> | بيفلتر أو يرتب نسخة الداتا الموجودة في الذاكرة حسب اختيار المستخدم. |
| 43 | <code>matches.sort((a, b) =&gt; a.salePrice.compareTo(b.salePrice));</code> | بيرتب القائمة المطابقة بس، والنسخة الأصلية تفضل بترتيب Featured. |
| 44 | <code>case GameSort.biggestDiscount:</code> | بيفلتر أو يرتب نسخة الداتا الموجودة في الذاكرة حسب اختيار المستخدم. |
| 45 | <code>matches.sort((a, b) =&gt; b.discount.compareTo(a.discount));</code> | بيرتب القائمة المطابقة بس، والنسخة الأصلية تفضل بترتيب Featured. |
| 46 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 47 | <code>return matches;</code> | بيرجع العروض المطابقة بعد الترتيب عشان Home تعرضها. |
| 48 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 49 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 50 | <code>bool get hasGames =&gt; _games.isNotEmpty;</code> | بيحدد وقت عرض التحميل، البيانات الموجودة، أو الحالة الفاضية. |
| 51 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 52 | <code>void search(String value) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 53 | <code>_query = value.trim().toLowerCase();</code> | بيفلتر أو يرتب نسخة الداتا الموجودة في الذاكرة حسب اختيار المستخدم. |
| 54 | <code>notifyListeners();</code> | بينبه الـ widgets أو الراوتر بعد تغيّر الحالة. |
| 55 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 56 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 57 | <code>void changeSort(GameSort value) {</code> | بيفلتر أو يرتب نسخة الداتا الموجودة في الذاكرة حسب اختيار المستخدم. |
| 58 | <code>sort = value;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 59 | <code>notifyListeners();</code> | بينبه الـ widgets أو الراوتر بعد تغيّر الحالة. |
| 60 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 61 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 62 | <code>Future&lt;void&gt; loadOnce() {</code> | بتشتغل أول مرة Home تحتاج البيانات. |
| 63 | <code>if (_started) return Future&lt;void&gt;.value();</code> | لو التحميل الأول كان بدأ، مش محتاجين نطلب البيانات تلقائي تاني. |
| 64 | <code>return refresh();</code> | بيبدأ تحميل العروض أول مرة. |
| 65 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 66 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 67 | <code>Future&lt;void&gt; refresh() {</code> | بيكمل الشرط أو قيمة العنصر اللي اتحدد في السطور اللي فوق. |
| 68 | <code>final currentRequest = _request;</code> | بيقرأ الطلب الجاري وبيخلي أي استدعاء جديد يستنى نفس Future. |
| 69 | <code>if (currentRequest != null) return currentRequest;</code> | بيقرأ الطلب الجاري وبيخلي أي استدعاء جديد يستنى نفس Future. |
| 70 |  | سطر فاضي للتنظيم. |
| 71 | <code>// Save the Future before _load can notify listeners and trigger another refresh.</code> | بيوضح إننا بنسجّل الطلب قبل تنبيه المستمعين عشان ما يبدأش طلب تاني. |
| 72 | <code>final newRequest = Future&lt;void&gt;.microtask(_load).whenComplete(() {</code> | بيأجل بداية التحميل لحين تسجيل الـ Future، عشان أي مستمع يلاقي الطلب الجاري. |
| 73 | <code>_request = null;</code> | بعد انتهاء الطلب بنفضي متغيره عشان نقدر نبدأ طلب جديد. |
| 74 | <code>});</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 75 | <code>_request = newRequest;</code> | بيحفظ الطلب الجديد عشان الاستدعاءات المتزامنة تشاركه. |
| 76 | <code>return newRequest;</code> | بيرجع Future الطلب للواجهة عشان تعرف إمتى التحميل خلص. |
| 77 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 78 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 79 | <code>Future&lt;void&gt; _load() async {</code> | بيبدأ تحميل أو يشترك في الطلب الجاري بدل ما يكرر الطلب. |
| 80 | <code>_started = true;</code> | بيحدد وقت عرض التحميل، البيانات الموجودة، أو الحالة الفاضية. |
| 81 | <code>isLoading = true;</code> | بيحدد وقت عرض التحميل، البيانات الموجودة، أو الحالة الفاضية. |
| 82 | <code>error = null;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 83 | <code>notifyListeners();</code> | بينبه الـ widgets أو الراوتر بعد تغيّر الحالة. |
| 84 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 85 | <code>try {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 86 | <code>_games = await _api.fetchGames();</code> | بيعرف أو يستنى عملية غير متزامنة من غير ما يوقف رسم الواجهة. |
| 87 | <code>} on ApiException catch (exception) {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 88 | <code>error = exception.message;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 89 | <code>} catch (_) {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 90 | <code>error = 'Could not load the games. Try again.';</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 91 | <code>} finally {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 92 | <code>isLoading = false;</code> | بيحدد وقت عرض التحميل، البيانات الموجودة، أو الحالة الفاضية. |
| 93 | <code>notifyListeners();</code> | بينبه الـ widgets أو الراوتر بعد تغيّر الحالة. |
| 94 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 95 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 96 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>


### `lib/providers/session_provider.dart`

<details>
<summary>افتح شرح 46 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>import 'package:flutter/foundation.dart';</code> | استيراد ChangeNotifier عشان الحالة تبعت إشعارات. |
| 2 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 3 | <code>import '../services/storage_service.dart';</code> | استيراد الأنواع والدوال من ملف storage_service.dart. |
| 4 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 5 | <code>class SessionProvider extends ChangeNotifier {</code> | بداية تعريف SessionProvider، Provider يقدر يبلّغ المستمعين. |
| 6 | <code>bool _ready = false;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 7 | <code>String? _email;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 8 | <code>late StorageService _storage;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 9 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 10 | <code>bool get ready =&gt; _ready;</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 11 | <code>bool get signedIn =&gt; _email != null;</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 12 | <code>bool get isGuest =&gt; _email == '';</code> | بيستعيد أو يغير حالة الجلسة المحلية حسب الدخول أو الخروج. |
| 13 | <code>String? get email =&gt; _email;</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 14 | <code>StorageService get storage =&gt; _storage;</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 15 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 16 | <code>static bool isValidEmail(String email) =&gt;</code> | بيجهز حقل متحقق منه أو يراجع الإيميل قبل إنشاء الجلسة. |
| 17 | <code>RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email);</code> | بيستدعي RegExp بالوسائط اللي بعده. |
| 18 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 19 | <code>void restore(StorageService storage) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 20 | <code>_storage = storage;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 21 | <code>final saved = storage.sessionEmail;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 22 | <code>if (saved != null &amp;&amp; (saved.isEmpty &#124;&#124; isValidEmail(saved))) _email = saved;</code> | بيجهز حقل متحقق منه أو يراجع الإيميل قبل إنشاء الجلسة. |
| 23 | <code>_ready = true;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 24 | <code>notifyListeners();</code> | بينبه الـ widgets أو الراوتر بعد تغيّر الحالة. |
| 25 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 26 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 27 | <code>Future&lt;void&gt; signIn(String email) async {</code> | بيستعيد أو يغير حالة الجلسة المحلية حسب الدخول أو الخروج. |
| 28 | <code>final address = email.trim();</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 29 | <code>if (!isValidEmail(address)) throw ArgumentError('Invalid email');</code> | بيجهز حقل متحقق منه أو يراجع الإيميل قبل إنشاء الجلسة. |
| 30 | <code>await _startSession(address);</code> | بيستعيد أو يغير حالة الجلسة المحلية حسب الدخول أو الخروج. |
| 31 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 32 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 33 | <code>Future&lt;void&gt; continueAsGuest() =&gt; _startSession('');</code> | بيستعيد أو يغير حالة الجلسة المحلية حسب الدخول أو الخروج. |
| 34 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 35 | <code>Future&lt;void&gt; _startSession(String email) async {</code> | بيستعيد أو يغير حالة الجلسة المحلية حسب الدخول أو الخروج. |
| 36 | <code>await _storage.signIn(email);</code> | بيستعيد أو يغير حالة الجلسة المحلية حسب الدخول أو الخروج. |
| 37 | <code>_email = email;</code> | بيستعيد أو يغير حالة الجلسة المحلية حسب الدخول أو الخروج. |
| 38 | <code>notifyListeners();</code> | بينبه الـ widgets أو الراوتر بعد تغيّر الحالة. |
| 39 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 40 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 41 | <code>Future&lt;void&gt; signOut() async {</code> | بيستعيد أو يغير حالة الجلسة المحلية حسب الدخول أو الخروج. |
| 42 | <code>await _storage.signOut();</code> | بيستعيد أو يغير حالة الجلسة المحلية حسب الدخول أو الخروج. |
| 43 | <code>_email = null;</code> | بيستعيد أو يغير حالة الجلسة المحلية حسب الدخول أو الخروج. |
| 44 | <code>notifyListeners();</code> | بينبه الـ widgets أو الراوتر بعد تغيّر الحالة. |
| 45 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 46 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>


### `lib/providers/theme_provider.dart`

<details>
<summary>افتح شرح 33 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>import 'package:flutter/material.dart';</code> | استيراد Widgets وMaterial 3 والثيم والـ dialogs. |
| 2 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 3 | <code>import '../services/storage_service.dart';</code> | استيراد الأنواع والدوال من ملف storage_service.dart. |
| 4 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 5 | <code>class ThemeProvider extends ChangeNotifier {</code> | بداية تعريف ThemeProvider، Provider يقدر يبلّغ المستمعين. |
| 6 | <code>ThemeMode _mode = ThemeMode.dark;</code> | بيختار Light أو Dark على مستوى التطبيق. |
| 7 | <code>late StorageService _storage;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 8 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 9 | <code>ThemeMode get mode =&gt; _mode;</code> | بيتجهز أو يبدّل الثيم الحالي وبيحفظ الاختيار. |
| 10 | <code>bool get isDark =&gt; _mode == ThemeMode.dark;</code> | بيختار Light أو Dark على مستوى التطبيق. |
| 11 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 12 | <code>void restore(StorageService storage) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 13 | <code>_storage = storage;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 14 | <code>if (storage.prefersDark == false) {</code> | بيتواصل مع التخزين المحلي ويقرأ أو يكتب القيمة المطلوبة. |
| 15 | <code>_mode = ThemeMode.light;</code> | بيختار Light أو Dark على مستوى التطبيق. |
| 16 | <code>notifyListeners();</code> | بينبه الـ widgets أو الراوتر بعد تغيّر الحالة. |
| 17 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 18 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 19 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 20 | <code>Future&lt;void&gt; setDark(bool dark) async {</code> | بيتجهز أو يبدّل الثيم الحالي وبيحفظ الاختيار. |
| 21 | <code>if (dark == isDark) return;</code> | بيتجهز أو يبدّل الثيم الحالي وبيحفظ الاختيار. |
| 22 | <code>final previous = _mode;</code> | بيتجهز أو يبدّل الثيم الحالي وبيحفظ الاختيار. |
| 23 | <code>_mode = dark ? ThemeMode.dark : ThemeMode.light;</code> | بيختار Light أو Dark على مستوى التطبيق. |
| 24 | <code>notifyListeners();</code> | بينبه الـ widgets أو الراوتر بعد تغيّر الحالة. |
| 25 | <code>try {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 26 | <code>await _storage.saveTheme(dark);</code> | بيتواصل مع التخزين المحلي ويقرأ أو يكتب القيمة المطلوبة. |
| 27 | <code>} catch (_) {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 28 | <code>_mode = previous;</code> | بيتجهز أو يبدّل الثيم الحالي وبيحفظ الاختيار. |
| 29 | <code>notifyListeners();</code> | بينبه الـ widgets أو الراوتر بعد تغيّر الحالة. |
| 30 | <code>rethrow;</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 31 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 32 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 33 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>


### `lib/routes/app_router.dart`

<details>
<summary>افتح شرح 181 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>import 'package:flutter/material.dart';</code> | استيراد Widgets وMaterial 3 والثيم والـ dialogs. |
| 2 | <code>import 'package:go_router/go_router.dart';</code> | استيراد المسارات وعمليات التنقل والحارس. |
| 3 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 4 | <code>import '../models/game_model.dart';</code> | استيراد الأنواع والدوال من ملف game_model.dart. |
| 5 | <code>import '../providers/session_provider.dart';</code> | استيراد الأنواع والدوال من ملف session_provider.dart. |
| 6 | <code>import '../screens/cart_screen.dart';</code> | استيراد الأنواع والدوال من ملف cart_screen.dart. |
| 7 | <code>import '../screens/favorites_screen.dart';</code> | استيراد الأنواع والدوال من ملف favorites_screen.dart. |
| 8 | <code>import '../screens/game_details_screen.dart';</code> | استيراد الأنواع والدوال من ملف game_details_screen.dart. |
| 9 | <code>import '../screens/home_screen.dart';</code> | استيراد الأنواع والدوال من ملف home_screen.dart. |
| 10 | <code>import '../screens/login_screen.dart';</code> | استيراد الأنواع والدوال من ملف login_screen.dart. |
| 11 | <code>import '../screens/main_screen.dart';</code> | استيراد الأنواع والدوال من ملف main_screen.dart. |
| 12 | <code>import '../screens/profile_screen.dart';</code> | استيراد الأنواع والدوال من ملف profile_screen.dart. |
| 13 | <code>import '../screens/splash_screen.dart';</code> | استيراد الأنواع والدوال من ملف splash_screen.dart. |
| 14 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 15 | <code>abstract final class AppRoutes {</code> | بداية تعريف AppRoutes ومسؤوليته موضحة في خريطة الملفات. |
| 16 | <code>static const splash = 'splash';</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 17 | <code>static const login = 'login';</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 18 | <code>static const home = 'home';</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 19 | <code>static const details = 'details';</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 20 | <code>static const favorites = 'favorites';</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 21 | <code>static const cart = 'cart';</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 22 | <code>static const profile = 'profile';</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 23 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 24 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 25 | <code>GoRouter createAppRouter(</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 26 | <code>SessionProvider session, {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 27 | <code>required Future&lt;void&gt; Function() onRestore,</code> | بيعرف أو يستنى عملية غير متزامنة من غير ما يوقف رسم الواجهة. |
| 28 | <code>String initialLocation = '/',</code> | بيحدد نقطة الدخول للـ router قبل فحص الجلسة. |
| 29 | <code>}) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 30 | <code>final rootNavigator = GlobalKey&lt;NavigatorState&gt;();</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 31 | <code>return GoRouter(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 32 | <code>navigatorKey: rootNavigator,</code> | بيسجل شاشة عند مسار وبيحدد الـ navigator اللي هيعرضها. |
| 33 | <code>initialLocation: initialLocation,</code> | بيحدد نقطة الدخول للـ router قبل فحص الجلسة. |
| 34 | <code>refreshListenable: session,</code> | أي notifyListeners من الجلسة يخلي الراوتر يفحص redirect تاني. |
| 35 | <code>redirect: (context, state) {</code> | ده الحارس اللي يقرأ حالة الجلسة ويحدد لو الدخول للمسار مسموح. |
| 36 | <code>final path = state.uri.path;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 37 | <code>final atSplash = path == '/';</code> | شرط من الحارس بينسّق Splash وLogin والصفحات المحمية حسب حالة الجلسة. |
| 38 | <code>final atLogin = path == '/login';</code> | شرط من الحارس بينسّق Splash وLogin والصفحات المحمية حسب حالة الجلسة. |
| 39 |  | سطر فاضي للتنظيم. |
| 40 | <code>if (!session.ready) {</code> | شرط من الحارس بينسّق Splash وLogin والصفحات المحمية حسب حالة الجلسة. |
| 41 | <code>if (atSplash) return null;</code> | شرط من الحارس بينسّق Splash وLogin والصفحات المحمية حسب حالة الجلسة. |
| 42 | <code>return Uri(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 43 | <code>path: '/',</code> | بيحدد قيمة الوسيط المسمّى path للعنصر المفتوح. |
| 44 | <code>queryParameters: {'next': state.uri.toString()},</code> | بيحدد طلب CheapShark GET ومعاملاته أو بيانات تعريف العميل. |
| 45 | <code>).toString();</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 46 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 47 |  | سطر فاضي للتنظيم. |
| 48 | <code>if (!session.signedIn) {</code> | لو مفيش جلسة، الحارس هيسمح بـ Login ويحوّل أي شاشة تانية ليها. |
| 49 | <code>if (atLogin) return null;</code> | لو المستخدم خارج وهو فعلًا في Login، مفيش تحويل مطلوب. |
| 50 | <code>return '/login';</code> | بيحوّل المستخدم لصفحة تسجيل الدخول. |
| 51 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 52 |  | سطر فاضي للتنظيم. |
| 53 | <code>if (atSplash) {</code> | شرط من الحارس بينسّق Splash وLogin والصفحات المحمية حسب حالة الجلسة. |
| 54 | <code>return _destinationAfterSplash(state.uri);</code> | بيحدد هنروح فين بعد Splash لما تكون فيه جلسة صالحة. |
| 55 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 56 | <code>if (atLogin) return '/home';</code> | لو المستخدم عنده جلسة وفتح Login، بيروح Home. |
| 57 | <code>return null;</code> | بيكمل الشرط أو قيمة العنصر اللي اتحدد في السطور اللي فوق. |
| 58 | <code>},</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 59 | <code>errorBuilder: (_, _) =&gt;</code> | لو المسار أو الصورة فشلوا بيبني واجهة بديلة. |
| 60 | <code>const _RouteMessage('This page could not be found.'),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 61 | <code>routes: [</code> | بيحدد قيمة الوسيط المسمّى routes للعنصر المفتوح. |
| 62 | <code>GoRoute(</code> | بيسجل شاشة عند مسار وبيحدد الـ navigator اللي هيعرضها. |
| 63 | <code>name: AppRoutes.splash,</code> | بيحدد قيمة الوسيط المسمّى name للعنصر المفتوح. |
| 64 | <code>path: '/',</code> | بيحدد قيمة الوسيط المسمّى path للعنصر المفتوح. |
| 65 | <code>builder: (_, _) =&gt; SplashScreen(onRestore: onRestore),</code> | بيربط شاشة Splash بتهيئة التخزين والجلسة والثيم. |
| 66 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 67 | <code>GoRoute(</code> | بيسجل شاشة عند مسار وبيحدد الـ navigator اللي هيعرضها. |
| 68 | <code>name: AppRoutes.login,</code> | بيحدد قيمة الوسيط المسمّى name للعنصر المفتوح. |
| 69 | <code>path: '/login',</code> | بيحدد قيمة الوسيط المسمّى path للعنصر المفتوح. |
| 70 | <code>builder: (_, _) =&gt; const LoginScreen(),</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 71 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 72 | <code>StatefulShellRoute.indexedStack(</code> | بيجهز تبويبات لها مكدسات محفوظة تحت الشريط السفلي. |
| 73 | <code>builder: (_, _, navigation) =&gt; MainScreen(navigation: navigation),</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 74 | <code>branches: [</code> | بيحدد قيمة الوسيط المسمّى branches للعنصر المفتوح. |
| 75 | <code>StatefulShellBranch(</code> | بيجهز تبويبات لها مكدسات محفوظة تحت الشريط السفلي. |
| 76 | <code>routes: [</code> | بيحدد قيمة الوسيط المسمّى routes للعنصر المفتوح. |
| 77 | <code>GoRoute(</code> | بيسجل شاشة عند مسار وبيحدد الـ navigator اللي هيعرضها. |
| 78 | <code>name: AppRoutes.home,</code> | بيحدد قيمة الوسيط المسمّى name للعنصر المفتوح. |
| 79 | <code>path: '/home',</code> | بيحدد قيمة الوسيط المسمّى path للعنصر المفتوح. |
| 80 | <code>builder: (_, _) =&gt; const HomeScreen(),</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 81 | <code>routes: [</code> | بيحدد قيمة الوسيط المسمّى routes للعنصر المفتوح. |
| 82 | <code>GoRoute(</code> | بيسجل شاشة عند مسار وبيحدد الـ navigator اللي هيعرضها. |
| 83 | <code>parentNavigatorKey: rootNavigator,</code> | بيسجل شاشة عند مسار وبيحدد الـ navigator اللي هيعرضها. |
| 84 | <code>name: AppRoutes.details,</code> | بيحدد قيمة الوسيط المسمّى name للعنصر المفتوح. |
| 85 | <code>path: 'game/:id',</code> | بيحدد قيمة الوسيط المسمّى path للعنصر المفتوح. |
| 86 | <code>builder: (_, state) {</code> | بيضبط خاصية builder للعنصر الحالي. |
| 87 | <code>final game = state.extra;</code> | بيمرر أو يتحقق من Game والـ ID بين صفحة العرض والتفاصيل. |
| 88 | <code>if (game is Game &amp;&amp;</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 89 | <code>game.id == state.pathParameters['id']) {</code> | بيمرر أو يتحقق من Game والـ ID بين صفحة العرض والتفاصيل. |
| 90 | <code>return GameDetailsScreen(game: game);</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 91 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 92 | <code>return const _RouteMessage(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 93 | <code>'Open a deal from the catalog to see its details.',</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 94 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 95 | <code>},</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 96 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 97 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 98 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 99 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 100 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 101 | <code>StatefulShellBranch(</code> | بيجهز تبويبات لها مكدسات محفوظة تحت الشريط السفلي. |
| 102 | <code>routes: [</code> | بيحدد قيمة الوسيط المسمّى routes للعنصر المفتوح. |
| 103 | <code>GoRoute(</code> | بيسجل شاشة عند مسار وبيحدد الـ navigator اللي هيعرضها. |
| 104 | <code>name: AppRoutes.favorites,</code> | بيحدد قيمة الوسيط المسمّى name للعنصر المفتوح. |
| 105 | <code>path: '/favorites',</code> | بيحدد قيمة الوسيط المسمّى path للعنصر المفتوح. |
| 106 | <code>builder: (_, _) =&gt; const FavoritesScreen(),</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 107 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 108 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 109 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 110 | <code>StatefulShellBranch(</code> | بيجهز تبويبات لها مكدسات محفوظة تحت الشريط السفلي. |
| 111 | <code>routes: [</code> | بيحدد قيمة الوسيط المسمّى routes للعنصر المفتوح. |
| 112 | <code>GoRoute(</code> | بيسجل شاشة عند مسار وبيحدد الـ navigator اللي هيعرضها. |
| 113 | <code>name: AppRoutes.cart,</code> | بيحدد قيمة الوسيط المسمّى name للعنصر المفتوح. |
| 114 | <code>path: '/cart',</code> | بيحدد قيمة الوسيط المسمّى path للعنصر المفتوح. |
| 115 | <code>builder: (_, _) =&gt; const CartScreen(),</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 116 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 117 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 118 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 119 | <code>StatefulShellBranch(</code> | بيجهز تبويبات لها مكدسات محفوظة تحت الشريط السفلي. |
| 120 | <code>routes: [</code> | بيحدد قيمة الوسيط المسمّى routes للعنصر المفتوح. |
| 121 | <code>GoRoute(</code> | بيسجل شاشة عند مسار وبيحدد الـ navigator اللي هيعرضها. |
| 122 | <code>name: AppRoutes.profile,</code> | بيحدد قيمة الوسيط المسمّى name للعنصر المفتوح. |
| 123 | <code>path: '/profile',</code> | بيحدد قيمة الوسيط المسمّى path للعنصر المفتوح. |
| 124 | <code>builder: (_, _) =&gt; const ProfileScreen(),</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 125 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 126 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 127 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 128 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 129 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 130 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 131 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 132 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 133 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 134 | <code>String _destinationAfterSplash(Uri splashUri) {</code> | بيحدد هنروح فين بعد Splash لما تكون فيه جلسة صالحة. |
| 135 | <code>final savedLocation = splashUri.queryParameters['next'];</code> | بيقرأ المسار المطلوب من معامل next في رابط Splash. |
| 136 | <code>if (savedLocation == null) return '/home';</code> | لو مفيش مسار محفوظ، هنفتح Home. |
| 137 |  | سطر فاضي للتنظيم. |
| 138 | <code>final destination = Uri.tryParse(savedLocation);</code> | بيحاول يقرأ المسار كرابط. لو صيغته غلط بيرجع null. |
| 139 | <code>if (destination == null) return '/home';</code> | لو المسار متقراش، بنرجع Home. |
| 140 |  | سطر فاضي للتنظيم. |
| 141 | <code>// Only resume internal routes, and never send a signed-in user back to login.</code> | بيوضح إننا بنسمح للمسارات الداخلية بس، وما بنرجعش لـ Login بعد نجاح الدخول. |
| 142 | <code>if (destination.hasAuthority &#124;&#124; destination.hasScheme) return '/home';</code> | بيستبعد الروابط الخارجية أو الروابط اللي لها scheme. |
| 143 | <code>final path = destination.path;</code> | بيفصل جزء المسار عن باقي الرابط عشان يراجعه. |
| 144 | <code>if (!path.startsWith('/') &#124;&#124; path == '/' &#124;&#124; path == '/login') {</code> | بيشترط مسار داخلي يبدأ بشرطة مائلة وبيستبعد Splash وLogin. |
| 145 | <code>return '/home';</code> | بيكمل الشرط أو قيمة العنصر اللي اتحدد في السطور اللي فوق. |
| 146 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 147 | <code>return destination.toString();</code> | بيرجع المسار الداخلي بنفس معاملاته. |
| 148 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 149 |  | سطر فاضي للتنظيم. |
| 150 | <code>class _RouteMessage extends StatelessWidget {</code> | بداية تعريف _RouteMessage، Widget بتترسم حسب المدخلات والحالة اللي بتقراها. |
| 151 | <code>const _RouteMessage(this.message);</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 152 | <code>final String message;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 153 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 154 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 155 | <code>Widget build(BuildContext context) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 156 | <code>return Scaffold(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 157 | <code>appBar: AppBar(title: const Text('GameZone')),</code> | بيحدد قيمة الوسيط المسمّى appBar للعنصر المفتوح. |
| 158 | <code>body: Center(</code> | بيضبط خاصية body للعنصر الحالي. |
| 159 | <code>child: Padding(</code> | بيضبط خاصية child للعنصر الحالي. |
| 160 | <code>padding: const EdgeInsets.all(24),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 161 | <code>child: Column(</code> | بيضبط خاصية child للعنصر الحالي. |
| 162 | <code>mainAxisSize: MainAxisSize.min,</code> | بيحدد قيمة الوسيط المسمّى mainAxisSize للعنصر المفتوح. |
| 163 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 164 | <code>Text(message, textAlign: TextAlign.center),</code> | بيستدعي Text بالوسائط اللي بعده. |
| 165 | <code>TextButton(</code> | بيستدعي TextButton بالوسائط اللي بعده. |
| 166 | <code>onPressed: () {</code> | بيحدد خاصية onPressed للعنصر المفتوح. |
| 167 | <code>if (context.canPop()) {</code> | بيشوف لو فيه شاشة سابقة نقدر نرجع لها. |
| 168 | <code>context.pop();</code> | بيقفل الشاشة الحالية ويرجع للشاشة اللي قبلها. |
| 169 | <code>} else {</code> | بيكمل في الحالة البديلة لو الشرط اللي فوق ما اتحققش. |
| 170 | <code>context.goNamed(AppRoutes.home);</code> | بيفتح Home لو مفيش شاشة سابقة. |
| 171 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 172 | <code>},</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 173 | <code>child: const Text('Go back'),</code> | بيضبط خاصية child للعنصر الحالي. |
| 174 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 175 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 176 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 177 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 178 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 179 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 180 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 181 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>


### `lib/screens/cart_screen.dart`

<details>
<summary>افتح شرح 149 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>import 'package:flutter/material.dart';</code> | استيراد Widgets وMaterial 3 والثيم والـ dialogs. |
| 2 | <code>import 'package:provider/provider.dart';</code> | استيراد Consumer وMultiProvider وقراءة الحالة من context. |
| 3 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 4 | <code>import '../models/game_model.dart';</code> | استيراد الأنواع والدوال من ملف game_model.dart. |
| 5 | <code>import '../providers/cart_provider.dart';</code> | استيراد الأنواع والدوال من ملف cart_provider.dart. |
| 6 | <code>import '../widgets/custom_button.dart';</code> | استيراد الأنواع والدوال من ملف custom_button.dart. |
| 7 | <code>import '../widgets/game_card.dart';</code> | استيراد الأنواع والدوال من ملف game_card.dart. |
| 8 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 9 | <code>class CartScreen extends StatefulWidget {</code> | بداية تعريف CartScreen، Widget لها State خاص. |
| 10 | <code>const CartScreen({super.key});</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 11 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 12 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 13 | <code>State&lt;CartScreen&gt; createState() =&gt; _CartScreenState();</code> | بيربط StatefulWidget بكائن State الخاص بها. |
| 14 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 15 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 16 | <code>class _CartScreenState extends State&lt;CartScreen&gt; {</code> | بداية تعريف _CartScreenState، الحالة اللي بتفضل موجودة طول ما الشاشة مركبة. |
| 17 | <code>bool _checkingOut = false;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 18 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 19 | <code>Future&lt;void&gt; _remove(String gameId) async {</code> | بيعرف أو يستنى عملية غير متزامنة من غير ما يوقف رسم الواجهة. |
| 20 | <code>try {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 21 | <code>await context.read&lt;CartProvider&gt;().remove(gameId);</code> | بيقرأ الـ Provider من غير اشتراك، عشان ينفّذ عملية أو يهيّأ قيمة. |
| 22 | <code>} catch (_) {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 23 | <code>if (!mounted) return;</code> | يتأكد إن الواجهة لسه مركبة قبل لمس سياقها أو حالتها. |
| 24 | <code>ScaffoldMessenger.of(context).showSnackBar(</code> | بيستدعي ScaffoldMessenger.of بالوسائط اللي بعده. |
| 25 | <code>const SnackBar(</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 26 | <code>content: Text('Could not save the cart to this device.'),</code> | بيحدد قيمة الوسيط المسمّى content للعنصر المفتوح. |
| 27 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 28 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 29 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 30 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 31 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 32 | <code>Future&lt;void&gt; _checkout(CartProvider cart) async {</code> | جزء من طلب تأكيد الشراء المحلي وإرجاع نتيجة الحوار وتفريغ السلة عند التأكيد. |
| 33 | <code>setState(() =&gt; _checkingOut = true);</code> | بيحدّث حالة محلية ويطلب من Flutter يرسم الجزء ده تاني. |
| 34 | <code>try {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 35 | <code>final confirmed = await showDialog&lt;bool&gt;(</code> | جزء من طلب تأكيد الشراء المحلي وإرجاع نتيجة الحوار وتفريغ السلة عند التأكيد. |
| 36 | <code>context: context,</code> | بيحدد قيمة الوسيط المسمّى context للعنصر المفتوح. |
| 37 | <code>builder: (dialogContext) =&gt; AlertDialog(</code> | جزء من طلب تأكيد الشراء المحلي وإرجاع نتيجة الحوار وتفريغ السلة عند التأكيد. |
| 38 | <code>title: const Text('Confirm order'),</code> | بيضبط خاصية title للعنصر الحالي. |
| 39 | <code>content: Text(</code> | بيحدد قيمة الوسيط المسمّى content للعنصر المفتوح. |
| 40 | <code>'Place this order for ${Game.usd(cart.total)}? No payment will be taken.',</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 41 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 42 | <code>actions: [</code> | بيضبط خاصية actions للعنصر الحالي. |
| 43 | <code>TextButton(</code> | بيستدعي TextButton بالوسائط اللي بعده. |
| 44 | <code>onPressed: () =&gt; Navigator.pop(dialogContext, false),</code> | جزء من طلب تأكيد الشراء المحلي وإرجاع نتيجة الحوار وتفريغ السلة عند التأكيد. |
| 45 | <code>child: const Text('Cancel'),</code> | بيضبط خاصية child للعنصر الحالي. |
| 46 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 47 | <code>FilledButton(</code> | بيستدعي FilledButton بالوسائط اللي بعده. |
| 48 | <code>onPressed: () =&gt; Navigator.pop(dialogContext, true),</code> | جزء من طلب تأكيد الشراء المحلي وإرجاع نتيجة الحوار وتفريغ السلة عند التأكيد. |
| 49 | <code>child: const Text('Confirm'),</code> | بيضبط خاصية child للعنصر الحالي. |
| 50 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 51 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 52 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 53 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 54 | <code>if (confirmed != true &#124;&#124; !mounted) return;</code> | يتأكد إن الواجهة لسه مركبة قبل لمس سياقها أو حالتها. |
| 55 | <code>await cart.clear();</code> | جزء من طلب تأكيد الشراء المحلي وإرجاع نتيجة الحوار وتفريغ السلة عند التأكيد. |
| 56 | <code>if (!mounted) return;</code> | يتأكد إن الواجهة لسه مركبة قبل لمس سياقها أو حالتها. |
| 57 | <code>await showDialog&lt;void&gt;(</code> | جزء من طلب تأكيد الشراء المحلي وإرجاع نتيجة الحوار وتفريغ السلة عند التأكيد. |
| 58 | <code>context: context,</code> | بيحدد قيمة الوسيط المسمّى context للعنصر المفتوح. |
| 59 | <code>builder: (dialogContext) =&gt; AlertDialog(</code> | جزء من طلب تأكيد الشراء المحلي وإرجاع نتيجة الحوار وتفريغ السلة عند التأكيد. |
| 60 | <code>title: const Text('Order Confirmed'),</code> | بيضبط خاصية title للعنصر الحالي. |
| 61 | <code>content: const Text('Your cart is now empty.'),</code> | بيحدد قيمة الوسيط المسمّى content للعنصر المفتوح. |
| 62 | <code>actions: [</code> | بيضبط خاصية actions للعنصر الحالي. |
| 63 | <code>FilledButton(</code> | بيستدعي FilledButton بالوسائط اللي بعده. |
| 64 | <code>onPressed: () =&gt; Navigator.pop(dialogContext),</code> | جزء من طلب تأكيد الشراء المحلي وإرجاع نتيجة الحوار وتفريغ السلة عند التأكيد. |
| 65 | <code>child: const Text('Done'),</code> | بيضبط خاصية child للعنصر الحالي. |
| 66 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 67 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 68 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 69 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 70 | <code>} catch (_) {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 71 | <code>if (!mounted) return;</code> | يتأكد إن الواجهة لسه مركبة قبل لمس سياقها أو حالتها. |
| 72 | <code>ScaffoldMessenger.of(context).showSnackBar(</code> | بيستدعي ScaffoldMessenger.of بالوسائط اللي بعده. |
| 73 | <code>const SnackBar(content: Text('Could not save the updated cart.')),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 74 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 75 | <code>} finally {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 76 | <code>if (mounted) setState(() =&gt; _checkingOut = false);</code> | يتأكد إن الواجهة لسه مركبة قبل لمس سياقها أو حالتها. |
| 77 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 78 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 79 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 80 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 81 | <code>Widget build(BuildContext context) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 82 | <code>final cart = context.watch&lt;CartProvider&gt;();</code> | بيقرأ الحالة ويعمل اشتراك للتغييرات عشان الواجهة تتحدّث. |
| 83 | <code>final games = cart.games;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 84 | <code>if (games.isEmpty) {</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 85 | <code>return Center(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 86 | <code>child: Text(</code> | بيضبط خاصية child للعنصر الحالي. |
| 87 | <code>'Your cart is empty.',</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 88 | <code>style: TextStyle(</code> | بيضبط خاصية style للعنصر الحالي. |
| 89 | <code>color: Theme.of(context).colorScheme.onSurfaceVariant,</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 90 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 91 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 92 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 93 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 94 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 95 | <code>return LayoutBuilder(</code> | بيكيّف عدد الأعمدة أو مساحة الكروت حسب العرض والارتفاع وحجم النص. |
| 96 | <code>builder: (context, constraints) {</code> | بيضبط خاصية builder للعنصر الحالي. |
| 97 | <code>final summary = Padding(</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 98 | <code>padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 99 | <code>child: Column(</code> | بيضبط خاصية child للعنصر الحالي. |
| 100 | <code>crossAxisAlignment: CrossAxisAlignment.stretch,</code> | بيحدد قيمة الوسيط المسمّى crossAxisAlignment للعنصر المفتوح. |
| 101 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 102 | <code>Text(</code> | بيستدعي Text بالوسائط اللي بعده. |
| 103 | <code>'Total · ${Game.usd(cart.total)}',</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 104 | <code>style: Theme.of(context).textTheme.titleLarge,</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 105 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 106 | <code>const SizedBox(height: 10),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 107 | <code>CustomButton(</code> | بيستدعي CustomButton بالوسائط اللي بعده. |
| 108 | <code>label: 'Checkout',</code> | بيضبط خاصية label للعنصر الحالي. |
| 109 | <code>icon: Icons.receipt_long_outlined,</code> | بيضبط خاصية icon للعنصر الحالي. |
| 110 | <code>onPressed: _checkingOut ? null : () =&gt; _checkout(cart),</code> | جزء من طلب تأكيد الشراء المحلي وإرجاع نتيجة الحوار وتفريغ السلة عند التأكيد. |
| 111 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 112 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 113 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 114 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 115 | <code>final shortLayout = constraints.maxHeight &lt; 270;</code> | بيكيّف عدد الأعمدة أو مساحة الكروت حسب العرض والارتفاع وحجم النص. |
| 116 | <code>final list = ListView.builder(</code> | بيحدد بناء عناصر الشبكة أو القائمة بالفهرس وقت الحاجة. |
| 117 | <code>padding: const EdgeInsets.all(16),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 118 | <code>itemCount: games.length + (shortLayout ? 1 : 0),</code> | بيحدد بناء عناصر الشبكة أو القائمة بالفهرس وقت الحاجة. |
| 119 | <code>itemBuilder: (context, index) {</code> | بيحدد بناء عناصر الشبكة أو القائمة بالفهرس وقت الحاجة. |
| 120 | <code>if (index == games.length) return summary;</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 121 | <code>final game = games[index];</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 122 | <code>return Padding(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 123 | <code>padding: const EdgeInsets.only(bottom: 10),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 124 | <code>child: Card(</code> | بيضبط خاصية child للعنصر الحالي. |
| 125 | <code>child: ListTile(</code> | بيضبط خاصية child للعنصر الحالي. |
| 126 | <code>leading: DealThumbnail(game: game),</code> | بيضبط خاصية leading للعنصر الحالي. |
| 127 | <code>title: Text(game.title),</code> | بيضبط خاصية title للعنصر الحالي. |
| 128 | <code>subtitle: Text(game.saleLabel),</code> | بيضبط خاصية subtitle للعنصر الحالي. |
| 129 | <code>trailing: IconButton(</code> | بيضبط خاصية trailing للعنصر الحالي. |
| 130 | <code>tooltip: 'Remove from cart',</code> | بيضبط خاصية tooltip للعنصر الحالي. |
| 131 | <code>icon: const Icon(Icons.delete_outline),</code> | بيضبط خاصية icon للعنصر الحالي. |
| 132 | <code>onPressed: () =&gt; _remove(game.id),</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 133 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 134 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 135 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 136 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 137 | <code>},</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 138 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 139 | <code>if (shortLayout) return list;</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 140 | <code>return Column(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 141 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 142 | <code>Expanded(child: list),</code> | بيستدعي Expanded بالوسائط اللي بعده. |
| 143 | <code>summary,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 144 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 145 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 146 | <code>},</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 147 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 148 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 149 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>


### `lib/screens/favorites_screen.dart`

<details>
<summary>افتح شرح 49 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>import 'package:flutter/material.dart';</code> | استيراد Widgets وMaterial 3 والثيم والـ dialogs. |
| 2 | <code>import 'package:provider/provider.dart';</code> | استيراد Consumer وMultiProvider وقراءة الحالة من context. |
| 3 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 4 | <code>import '../providers/favorites_provider.dart';</code> | استيراد الأنواع والدوال من ملف favorites_provider.dart. |
| 5 | <code>import '../widgets/game_card.dart';</code> | استيراد الأنواع والدوال من ملف game_card.dart. |
| 6 | <code>import 'game_details_screen.dart';</code> | استيراد الأنواع والدوال من ملف game_details_screen.dart. |
| 7 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 8 | <code>class FavoritesScreen extends StatelessWidget {</code> | بداية تعريف FavoritesScreen، Widget بتترسم حسب المدخلات والحالة اللي بتقراها. |
| 9 | <code>const FavoritesScreen({super.key});</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 10 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 11 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 12 | <code>Widget build(BuildContext context) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 13 | <code>final games = context.watch&lt;FavoritesProvider&gt;().games;</code> | بيقرأ الحالة ويعمل اشتراك للتغييرات عشان الواجهة تتحدّث. |
| 14 | <code>if (games.isEmpty) {</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 15 | <code>return Center(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 16 | <code>child: Padding(</code> | بيضبط خاصية child للعنصر الحالي. |
| 17 | <code>padding: const EdgeInsets.all(24),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 18 | <code>child: Text(</code> | بيضبط خاصية child للعنصر الحالي. |
| 19 | <code>'Tap a heart on any deal to save it here.',</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 20 | <code>textAlign: TextAlign.center,</code> | بيحدد قيمة الوسيط المسمّى textAlign للعنصر المفتوح. |
| 21 | <code>style: TextStyle(</code> | بيضبط خاصية style للعنصر الحالي. |
| 22 | <code>color: Theme.of(context).colorScheme.onSurfaceVariant,</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 23 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 24 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 25 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 26 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 27 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 28 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 29 | <code>return ListView.builder(</code> | بيحدد بناء عناصر الشبكة أو القائمة بالفهرس وقت الحاجة. |
| 30 | <code>padding: const EdgeInsets.all(16),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 31 | <code>itemCount: games.length,</code> | بيحدد بناء عناصر الشبكة أو القائمة بالفهرس وقت الحاجة. |
| 32 | <code>itemBuilder: (context, index) {</code> | بيحدد بناء عناصر الشبكة أو القائمة بالفهرس وقت الحاجة. |
| 33 | <code>final game = games[index];</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 34 | <code>return Padding(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 35 | <code>padding: const EdgeInsets.only(bottom: 10),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 36 | <code>child: Card(</code> | بيضبط خاصية child للعنصر الحالي. |
| 37 | <code>child: ListTile(</code> | بيضبط خاصية child للعنصر الحالي. |
| 38 | <code>leading: DealThumbnail(game: game),</code> | بيضبط خاصية leading للعنصر الحالي. |
| 39 | <code>title: Text(game.title),</code> | بيضبط خاصية title للعنصر الحالي. |
| 40 | <code>subtitle: Text(game.saleLabel),</code> | بيضبط خاصية subtitle للعنصر الحالي. |
| 41 | <code>trailing: FavoriteButton(game: game),</code> | بيضبط خاصية trailing للعنصر الحالي. |
| 42 | <code>onTap: () =&gt; GameDetailsScreen.open(context, game),</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 43 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 44 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 45 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 46 | <code>},</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 47 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 48 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 49 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>


### `lib/screens/game_details_screen.dart`

<details>
<summary>افتح شرح 98 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>import 'package:flutter/material.dart';</code> | استيراد Widgets وMaterial 3 والثيم والـ dialogs. |
| 2 | <code>import 'package:go_router/go_router.dart';</code> | استيراد المسارات وعمليات التنقل والحارس. |
| 3 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 4 | <code>import '../models/game_model.dart';</code> | استيراد الأنواع والدوال من ملف game_model.dart. |
| 5 | <code>import '../routes/app_router.dart';</code> | استيراد الأنواع والدوال من ملف app_router.dart. |
| 6 | <code>import '../widgets/game_card.dart';</code> | استيراد الأنواع والدوال من ملف game_card.dart. |
| 7 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 8 | <code>class GameDetailsScreen extends StatelessWidget {</code> | بداية تعريف GameDetailsScreen، Widget بتترسم حسب المدخلات والحالة اللي بتقراها. |
| 9 | <code>const GameDetailsScreen({super.key, required this.game});</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 10 | <code>final Game game;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 11 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 12 | <code>static void open(BuildContext context, Game game) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 13 | <code>context.pushNamed&lt;void&gt;(</code> | بينفذ فتح مسار أو رجوع باستخدام go_router. |
| 14 | <code>AppRoutes.details,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 15 | <code>pathParameters: {'id': game.id},</code> | بيمرر أو يتحقق من Game والـ ID بين صفحة العرض والتفاصيل. |
| 16 | <code>extra: game,</code> | بيمرر أو يتحقق من Game والـ ID بين صفحة العرض والتفاصيل. |
| 17 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 18 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 19 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 20 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 21 | <code>Widget build(BuildContext context) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 22 | <code>final theme = Theme.of(context);</code> | بياخد ألوان وخطوط الثيم الحالي من الـ context. |
| 23 | <code>final muted = theme.colorScheme.onSurfaceVariant;</code> | بيكمل الشرط أو قيمة العنصر اللي اتحدد في السطور اللي فوق. |
| 24 | <code>final review = game.steamRatingText;</code> | بيجهز نص تقييم Steam لو متاح. |
| 25 | <code>final score = game.metacriticScore;</code> | بيجهز درجة Metacritic لو موجودة. |
| 26 | <code>return Scaffold(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 27 | <code>appBar: AppBar(</code> | بيحدد قيمة الوسيط المسمّى appBar للعنصر المفتوح. |
| 28 | <code>leading: IconButton(</code> | بيضبط خاصية leading للعنصر الحالي. |
| 29 | <code>tooltip: 'Back',</code> | بيضبط خاصية tooltip للعنصر الحالي. |
| 30 | <code>icon: const Icon(Icons.arrow_back),</code> | بيضبط خاصية icon للعنصر الحالي. |
| 31 | <code>onPressed: () {</code> | بيحدد خاصية onPressed للعنصر المفتوح. |
| 32 | <code>if (context.canPop()) {</code> | بيشوف لو فيه شاشة سابقة نقدر نرجع لها. |
| 33 | <code>context.pop();</code> | بيرجع للتبويب أو الشاشة اللي فتحت تفاصيل اللعبة. |
| 34 | <code>} else {</code> | بيكمل في الحالة البديلة لو الشرط اللي فوق ما اتحققش. |
| 35 | <code>context.goNamed(AppRoutes.home);</code> | بيروح Home لو مفيش شاشة سابقة. |
| 36 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 37 | <code>},</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 38 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 39 | <code>title: const Text('Game details'),</code> | بيضبط خاصية title للعنصر الحالي. |
| 40 | <code>actions: [</code> | بيضبط خاصية actions للعنصر الحالي. |
| 41 | <code>FavoriteButton(game: game),</code> | بيستدعي FavoriteButton بالوسائط اللي بعده. |
| 42 | <code>const SizedBox(width: 12),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 43 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 44 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 45 | <code>body: SafeArea(</code> | بيضبط خاصية body للعنصر الحالي. |
| 46 | <code>child: ListView(</code> | بيضبط خاصية child للعنصر الحالي. |
| 47 | <code>padding: const EdgeInsets.all(16),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 48 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 49 | <code>ClipRRect(</code> | بيستدعي ClipRRect بالوسائط اللي بعده. |
| 50 | <code>borderRadius: BorderRadius.circular(18),</code> | بيحدد قيمة الوسيط المسمّى borderRadius للعنصر المفتوح. |
| 51 | <code>child: AspectRatio(</code> | بيضبط خاصية child للعنصر الحالي. |
| 52 | <code>aspectRatio: 2.4,</code> | بيحدد قيمة الوسيط المسمّى aspectRatio للعنصر المفتوح. |
| 53 | <code>child: GameThumbnail(game: game),</code> | بيضبط خاصية child للعنصر الحالي. |
| 54 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 55 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 56 | <code>const SizedBox(height: 20),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 57 | <code>Text(game.title, style: theme.textTheme.headlineMedium),</code> | بيستخدم شكل العنوان المحدد في الثيم. |
| 58 | <code>const SizedBox(height: 14),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 59 | <code>Card(</code> | بيستدعي Card بالوسائط اللي بعده. |
| 60 | <code>child: Padding(</code> | بيضبط خاصية child للعنصر الحالي. |
| 61 | <code>padding: const EdgeInsets.all(16),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 62 | <code>child: Column(</code> | بيضبط خاصية child للعنصر الحالي. |
| 63 | <code>crossAxisAlignment: CrossAxisAlignment.start,</code> | بيحدد قيمة الوسيط المسمّى crossAxisAlignment للعنصر المفتوح. |
| 64 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 65 | <code>Text('Steam price · USD', style: TextStyle(color: muted)),</code> | بيستدعي Text بالوسائط اللي بعده. |
| 66 | <code>const SizedBox(height: 8),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 67 | <code>Wrap(</code> | بيستدعي Wrap بالوسائط اللي بعده. |
| 68 | <code>spacing: 12,</code> | بيحدد قيمة الوسيط المسمّى spacing للعنصر المفتوح. |
| 69 | <code>runSpacing: 5,</code> | بيحدد قيمة الوسيط المسمّى runSpacing للعنصر المفتوح. |
| 70 | <code>crossAxisAlignment: WrapCrossAlignment.center,</code> | بيحدد قيمة الوسيط المسمّى crossAxisAlignment للعنصر المفتوح. |
| 71 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 72 | <code>GamePrices(game: game),</code> | بيستدعي GamePrices بالوسائط اللي بعده. |
| 73 | <code>DiscountBadge(label: game.discountLabel),</code> | بيستدعي DiscountBadge بالوسائط اللي بعده. |
| 74 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 75 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 76 | <code>const SizedBox(height: 12),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 77 | <code>if (game.steamRating != null)</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 78 | <code>Text('Steam user reviews: ${game.steamRating}%'),</code> | بيستدعي Text بالوسائط اللي بعده. |
| 79 | <code>if (review != null)</code> | بيعرض تعليق التقييم لو النص موجود. |
| 80 | <code>Text(review, style: TextStyle(color: muted)),</code> | بيستدعي Text بالوسائط اللي بعده. |
| 81 | <code>if (score != null) Text('Metacritic: $score/100'),</code> | بيعرض درجة Metacritic لو القيمة متاحة. |
| 82 | <code>const SizedBox(height: 8),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 83 | <code>Text(</code> | بيستدعي Text بالوسائط اللي بعده. |
| 84 | <code>'CheapShark game ID: ${game.id}',</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 85 | <code>style: TextStyle(color: muted),</code> | بيضبط خاصية style للعنصر الحالي. |
| 86 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 87 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 88 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 89 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 90 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 91 | <code>const SizedBox(height: 16),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 92 | <code>AddToCartButton(game: game),</code> | بيستدعي AddToCartButton بالوسائط اللي بعده. |
| 93 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 94 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 95 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 96 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 97 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 98 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>


### `lib/screens/home_screen.dart`

<details>
<summary>افتح شرح 242 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>import 'package:flutter/material.dart';</code> | استيراد Widgets وMaterial 3 والثيم والـ dialogs. |
| 2 | <code>import 'package:provider/provider.dart';</code> | استيراد Consumer وMultiProvider وقراءة الحالة من context. |
| 3 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 4 | <code>import '../models/game_model.dart';</code> | استيراد الأنواع والدوال من ملف game_model.dart. |
| 5 | <code>import '../providers/games_provider.dart';</code> | استيراد الأنواع والدوال من ملف games_provider.dart. |
| 6 | <code>import '../utils/app_theme.dart';</code> | استيراد الأنواع والدوال من ملف app_theme.dart. |
| 7 | <code>import '../widgets/game_card.dart';</code> | استيراد الأنواع والدوال من ملف game_card.dart. |
| 8 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 9 | <code>class HomeScreen extends StatefulWidget {</code> | بداية تعريف HomeScreen، Widget لها State خاص. |
| 10 | <code>const HomeScreen({super.key});</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 11 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 12 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 13 | <code>State&lt;HomeScreen&gt; createState() =&gt; _HomeScreenState();</code> | بيربط StatefulWidget بكائن State الخاص بها. |
| 14 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 15 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 16 | <code>class _HomeScreenState extends State&lt;HomeScreen&gt; {</code> | بداية تعريف _HomeScreenState، الحالة اللي بتفضل موجودة طول ما الشاشة مركبة. |
| 17 | <code>late final TextEditingController _search;</code> | بيربط نص الحقل بـ Controller أو ينظفه بعد إزالة الشاشة. |
| 18 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 19 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 20 | <code>void initState() {</code> | بيجهز حالة الشاشة مرة واحدة ويبدأ الشغل بعد أول frame عند الحاجة. |
| 21 | <code>super.initState();</code> | بيجهز حالة الشاشة مرة واحدة ويبدأ الشغل بعد أول frame عند الحاجة. |
| 22 | <code>final provider = context.read&lt;GamesProvider&gt;();</code> | بيجيب الـ Provider عشان يجهز البحث والتحميل الأول. |
| 23 | <code>_search = TextEditingController(text: provider.query);</code> | بيبدأ حقل البحث بالقيمة الموجودة في الـ Provider. |
| 24 | <code>// Updating a provider can rebuild the screen, so wait until its first frame.</code> | بيوضح ليه طلب التحميل بيبدأ بعد أول frame. |
| 25 | <code>WidgetsBinding.instance.addPostFrameCallback((_) {</code> | بيجهز حالة الشاشة مرة واحدة ويبدأ الشغل بعد أول frame عند الحاجة. |
| 26 | <code>if (mounted) provider.loadOnce();</code> | بيطلب التحميل الأول بعد ما الشاشة تترسم. |
| 27 | <code>});</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 28 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 29 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 30 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 31 | <code>void dispose() {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 32 | <code>_search.dispose();</code> | بيربط نص الحقل بـ Controller أو ينظفه بعد إزالة الشاشة. |
| 33 | <code>super.dispose();</code> | بينظف كائن أو الاشتراك الخاص به من الذاكرة عند الإزالة. |
| 34 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 35 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 36 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 37 | <code>Widget build(BuildContext context) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 38 | <code>final provider = context.watch&lt;GamesProvider&gt;();</code> | بيقرأ الحالة ويعمل اشتراك للتغييرات عشان الواجهة تتحدّث. |
| 39 | <code>final games = provider.visibleGames;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 40 | <code>final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;</code> | بيكيّف عدد الأعمدة أو مساحة الكروت حسب العرض والارتفاع وحجم النص. |
| 41 | <code>final errorMessage = provider.error;</code> | بياخد رسالة الخطأ من الـ Provider لو فيه مشكلة. |
| 42 | <code>final showInitialLoading =</code> | بيتأكد إذا كانت الشاشة لسه مستنية أول بيانات. |
| 43 | <code>!provider.hasGames &amp;&amp; (!provider.hasStarted &#124;&#124; provider.isLoading);</code> | بيخفي مؤشر أول تحميل لو فيه عروض قديمة لسه ظاهرة. |
| 44 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 45 | <code>return RefreshIndicator(</code> | بيربط السحب بـ Future التحديث حتى لما المحتوى أقصر من الشاشة. |
| 46 | <code>onRefresh: provider.refresh,</code> | بيبدأ تحميل أو يشترك في الطلب الجاري بدل ما يكرر الطلب. |
| 47 | <code>child: CustomScrollView(</code> | بيضبط خاصية child للعنصر الحالي. |
| 48 | <code>key: const PageStorageKey('homeScroll'),</code> | بيحدد قيمة الوسيط المسمّى key للعنصر المفتوح. |
| 49 | <code>physics: const AlwaysScrollableScrollPhysics(),</code> | بيربط السحب بـ Future التحديث حتى لما المحتوى أقصر من الشاشة. |
| 50 | <code>slivers: [</code> | بيحدد قيمة الوسيط المسمّى slivers للعنصر المفتوح. |
| 51 | <code>SliverToBoxAdapter(</code> | بيستدعي SliverToBoxAdapter بالوسائط اللي بعده. |
| 52 | <code>child: Padding(</code> | بيضبط خاصية child للعنصر الحالي. |
| 53 | <code>padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 54 | <code>child: Column(</code> | بيضبط خاصية child للعنصر الحالي. |
| 55 | <code>crossAxisAlignment: CrossAxisAlignment.start,</code> | بيحدد قيمة الوسيط المسمّى crossAxisAlignment للعنصر المفتوح. |
| 56 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 57 | <code>TextField(</code> | بيستدعي TextField بالوسائط اللي بعده. |
| 58 | <code>controller: _search,</code> | بيربط نص الحقل بـ Controller أو ينظفه بعد إزالة الشاشة. |
| 59 | <code>onChanged: provider.search,</code> | أي كتابة في البحث بتحدّث الفلتر المحلي. |
| 60 | <code>decoration: const InputDecoration(</code> | بيحدد قيمة الوسيط المسمّى decoration للعنصر المفتوح. |
| 61 | <code>hintText: 'Search games',</code> | بيحدد قيمة الوسيط المسمّى hintText للعنصر المفتوح. |
| 62 | <code>prefixIcon: Icon(Icons.search),</code> | بيحدد قيمة الوسيط المسمّى prefixIcon للعنصر المفتوح. |
| 63 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 64 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 65 | <code>const SizedBox(height: 14),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 66 | <code>const _DealsBanner(),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 67 | <code>const SizedBox(height: 16),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 68 | <code>Wrap(</code> | بيستدعي Wrap بالوسائط اللي بعده. |
| 69 | <code>spacing: 10,</code> | بيحدد قيمة الوسيط المسمّى spacing للعنصر المفتوح. |
| 70 | <code>crossAxisAlignment: WrapCrossAlignment.center,</code> | بيحدد قيمة الوسيط المسمّى crossAxisAlignment للعنصر المفتوح. |
| 71 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 72 | <code>Text(</code> | بيستدعي Text بالوسائط اللي بعده. |
| 73 | <code>'Browse deals',</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 74 | <code>style: Theme.of(context).textTheme.titleLarge</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 75 | <code>?.copyWith(fontWeight: FontWeight.w800),</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 76 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 77 | <code>PopupMenuButton&lt;GameSort&gt;(</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 78 | <code>tooltip: 'Sort deals',</code> | بيضبط خاصية tooltip للعنصر الحالي. |
| 79 | <code>initialValue: provider.sort,</code> | بيحدد قيمة الوسيط المسمّى initialValue للعنصر المفتوح. |
| 80 | <code>onSelected: provider.changeSort,</code> | اختيار الترتيب بيغيّر طريقة عرض نفس العروض. |
| 81 | <code>itemBuilder: (_) =&gt; [</code> | بيحدد خاصية itemBuilder للعنصر المفتوح. |
| 82 | <code>for (final sort in GameSort.values)</code> | بيعمل اختيار لكل نوع ترتيب متاح في الـ enum. |
| 83 | <code>PopupMenuItem(value: sort, child: Text(sort.label)),</code> | دي قيمة الترتيب اللي هتتبعت للـ Provider عند الاختيار. |
| 84 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 85 | <code>child: Padding(</code> | بيضبط خاصية child للعنصر الحالي. |
| 86 | <code>padding: const EdgeInsets.symmetric(vertical: 10),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 87 | <code>child: Row(</code> | بيضبط خاصية child للعنصر الحالي. |
| 88 | <code>mainAxisSize: MainAxisSize.min,</code> | بيحدد قيمة الوسيط المسمّى mainAxisSize للعنصر المفتوح. |
| 89 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 90 | <code>Icon(</code> | بيستدعي Icon بالوسائط اللي بعده. |
| 91 | <code>Icons.sort_rounded,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 92 | <code>size: 19,</code> | بيحدد قيمة الوسيط المسمّى size للعنصر المفتوح. |
| 93 | <code>color: Theme.of(context).colorScheme.primary,</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 94 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 95 | <code>const SizedBox(width: 4),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 96 | <code>Text(provider.sort.label),</code> | بيعرض اسم الترتيب اللي المستخدم مختاره حاليًا. |
| 97 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 98 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 99 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 100 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 101 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 102 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 103 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 104 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 105 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 106 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 107 | <code>if (showInitialLoading)</code> | بيعرض المؤشر لو دي أول مرة والبيانات لسه مش موجودة. |
| 108 | <code>const SliverFillRemaining(</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 109 | <code>hasScrollBody: false,</code> | بيحدد قيمة الوسيط المسمّى hasScrollBody للعنصر المفتوح. |
| 110 | <code>child: Center(child: CircularProgressIndicator()),</code> | بيضبط خاصية child للعنصر الحالي. |
| 111 | <code>)</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 112 | <code>else ...[</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 113 | <code>if (errorMessage != null)</code> | بيعرض رسالة واضحة وزر Retry لو حصل خطأ. |
| 114 | <code>SliverToBoxAdapter(</code> | بيستدعي SliverToBoxAdapter بالوسائط اللي بعده. |
| 115 | <code>child: Padding(</code> | بيضبط خاصية child للعنصر الحالي. |
| 116 | <code>padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 117 | <code>child: Card(</code> | بيضبط خاصية child للعنصر الحالي. |
| 118 | <code>child: Padding(</code> | بيضبط خاصية child للعنصر الحالي. |
| 119 | <code>padding: const EdgeInsets.all(14),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 120 | <code>child: Column(</code> | بيضبط خاصية child للعنصر الحالي. |
| 121 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 122 | <code>Text(errorMessage, textAlign: TextAlign.center),</code> | بيحط نص رسالة الخطأ في منتصف المساحة. |
| 123 | <code>if (provider.hasGames)</code> | بيحدد وقت عرض التحميل، البيانات الموجودة، أو الحالة الفاضية. |
| 124 | <code>const Text('Showing the last loaded deals.'),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 125 | <code>TextButton(</code> | بيستدعي TextButton بالوسائط اللي بعده. |
| 126 | <code>onPressed: provider.refresh,</code> | بيبدأ تحميل أو يشترك في الطلب الجاري بدل ما يكرر الطلب. |
| 127 | <code>child: const Text('Retry'),</code> | بيضبط خاصية child للعنصر الحالي. |
| 128 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 129 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 130 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 131 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 132 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 133 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 134 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 135 | <code>if (games.isEmpty &amp;&amp; errorMessage == null)</code> | لو القائمة فاضية ومفيش خطأ، بنعرض رسالة الحالة الفاضية. |
| 136 | <code>SliverFillRemaining(</code> | بيستدعي SliverFillRemaining بالوسائط اللي بعده. |
| 137 | <code>hasScrollBody: false,</code> | بيحدد قيمة الوسيط المسمّى hasScrollBody للعنصر المفتوح. |
| 138 | <code>child: Center(</code> | بيضبط خاصية child للعنصر الحالي. |
| 139 | <code>child: Text(</code> | بيضبط خاصية child للعنصر الحالي. |
| 140 | <code>provider.hasGames</code> | بيحدد وقت عرض التحميل، البيانات الموجودة، أو الحالة الفاضية. |
| 141 | <code>? 'No games match your search.'</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 142 | <code>: 'No deals available.',</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 143 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 144 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 145 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 146 | <code>if (games.isNotEmpty)</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 147 | <code>SliverToBoxAdapter(</code> | بيستدعي SliverToBoxAdapter بالوسائط اللي بعده. |
| 148 | <code>child: _CatalogGrid(games: games, textScale: textScale),</code> | بيضبط خاصية child للعنصر الحالي. |
| 149 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 150 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 151 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 152 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 153 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 154 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 155 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 156 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 157 | <code>class _CatalogGrid extends StatelessWidget {</code> | بداية تعريف _CatalogGrid، Widget بتترسم حسب المدخلات والحالة اللي بتقراها. |
| 158 | <code>const _CatalogGrid({required this.games, required this.textScale});</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 159 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 160 | <code>final List&lt;Game&gt; games;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 161 | <code>final double textScale;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 162 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 163 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 164 | <code>Widget build(BuildContext context) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 165 | <code>final width = MediaQuery.sizeOf(context).width;</code> | بيكيّف عدد الأعمدة أو مساحة الكروت حسب العرض والارتفاع وحجم النص. |
| 166 | <code>final twoColumnMinimum = textScale &gt;= 1.55 ? 440 : 350;</code> | بيحتاج عرض أكبر لعمودين لما حجم النص يكون كبير. |
| 167 | <code>final int columns;</code> | عدد الأعمدة بيتحدد مرة حسب عرض الشاشة. |
| 168 | <code>if (width &lt; twoColumnMinimum) {</code> | بيحتاج عرض أكبر لعمودين لما حجم النص يكون كبير. |
| 169 | <code>columns = 1;</code> | بيختار عدد الأعمدة المناسب لشرط العرض الحالي. |
| 170 | <code>} else if (width &lt; 620) {</code> | في المقاس المتوسط بنعرض عمودين. |
| 171 | <code>columns = 2;</code> | بيختار عدد الأعمدة المناسب لشرط العرض الحالي. |
| 172 | <code>} else if (width &lt; 880) {</code> | في المقاس الأعرض بنعرض تلات أعمدة. |
| 173 | <code>columns = 3;</code> | بيختار عدد الأعمدة المناسب لشرط العرض الحالي. |
| 174 | <code>} else {</code> | بيكمل في الحالة البديلة لو الشرط اللي فوق ما اتحققش. |
| 175 | <code>columns = 4;</code> | بيختار عدد الأعمدة المناسب لشرط العرض الحالي. |
| 176 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 177 | <code>return Center(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 178 | <code>child: ConstrainedBox(</code> | بيضبط خاصية child للعنصر الحالي. |
| 179 | <code>constraints: const BoxConstraints(maxWidth: 1024),</code> | بيحدد قيمة الوسيط المسمّى constraints للعنصر المفتوح. |
| 180 | <code>child: GridView.builder(</code> | بيحدد بناء عناصر الشبكة أو القائمة بالفهرس وقت الحاجة. |
| 181 | <code>primary: false,</code> | بيحدد قيمة الوسيط المسمّى primary للعنصر المفتوح. |
| 182 | <code>padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 183 | <code>shrinkWrap: true,</code> | بيحدد قيمة الوسيط المسمّى shrinkWrap للعنصر المفتوح. |
| 184 | <code>physics: const NeverScrollableScrollPhysics(),</code> | بيحدد قيمة الوسيط المسمّى physics للعنصر المفتوح. |
| 185 | <code>itemCount: games.length,</code> | بيحدد بناء عناصر الشبكة أو القائمة بالفهرس وقت الحاجة. |
| 186 | <code>gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(</code> | بيحدد قيمة الوسيط المسمّى gridDelegate للعنصر المفتوح. |
| 187 | <code>crossAxisCount: columns,</code> | بيكيّف عدد الأعمدة أو مساحة الكروت حسب العرض والارتفاع وحجم النص. |
| 188 | <code>mainAxisSpacing: 12,</code> | بيحدد قيمة الوسيط المسمّى mainAxisSpacing للعنصر المفتوح. |
| 189 | <code>crossAxisSpacing: 12,</code> | بيحدد قيمة الوسيط المسمّى crossAxisSpacing للعنصر المفتوح. |
| 190 | <code>mainAxisExtent: 236 + (textScale - 1).clamp(0.0, 3.0) * 160,</code> | بيتحقق من تحويل أرقام العرض أو النطاق المطلوب من غير انهيار. |
| 191 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 192 | <code>itemBuilder: (context, index) =&gt; GameCard(game: games[index]),</code> | بيحدد بناء عناصر الشبكة أو القائمة بالفهرس وقت الحاجة. |
| 193 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 194 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 195 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 196 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 197 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 198 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 199 | <code>class _DealsBanner extends StatelessWidget {</code> | بداية تعريف _DealsBanner، Widget بتترسم حسب المدخلات والحالة اللي بتقراها. |
| 200 | <code>const _DealsBanner();</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 201 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 202 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 203 | <code>Widget build(BuildContext context) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 204 | <code>return Container(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 205 | <code>padding: const EdgeInsets.all(16),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 206 | <code>decoration: BoxDecoration(</code> | بيحدد قيمة الوسيط المسمّى decoration للعنصر المفتوح. |
| 207 | <code>borderRadius: BorderRadius.circular(18),</code> | بيحدد قيمة الوسيط المسمّى borderRadius للعنصر المفتوح. |
| 208 | <code>gradient: const LinearGradient(colors: AppTheme.bannerColors),</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 209 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 210 | <code>child: Row(</code> | بيضبط خاصية child للعنصر الحالي. |
| 211 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 212 | <code>Expanded(</code> | بيستدعي Expanded بالوسائط اللي بعده. |
| 213 | <code>child: Column(</code> | بيضبط خاصية child للعنصر الحالي. |
| 214 | <code>crossAxisAlignment: CrossAxisAlignment.start,</code> | بيحدد قيمة الوسيط المسمّى crossAxisAlignment للعنصر المفتوح. |
| 215 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 216 | <code>Text(</code> | بيستدعي Text بالوسائط اللي بعده. |
| 217 | <code>'Steam deals',</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 218 | <code>style: Theme.of(context).textTheme.headlineSmall?.copyWith(</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 219 | <code>color: AppTheme.bannerForeground,</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 220 | <code>fontWeight: FontWeight.w800,</code> | بيحدد قيمة الوسيط المسمّى fontWeight للعنصر المفتوح. |
| 221 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 222 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 223 | <code>const SizedBox(height: 5),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 224 | <code>const Text(</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 225 | <code>'Live discounts from CheapShark',</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 226 | <code>style: TextStyle(color: AppTheme.bannerForeground),</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 227 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 228 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 229 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 230 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 231 | <code>const SizedBox(width: 8),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 232 | <code>Image.asset(</code> | بيحمّل لوجو GameZone المحلي من الـ assets المسجلة في pubspec.yaml. |
| 233 | <code>AppTheme.logoAsset,</code> | بيحمّل لوجو GameZone المحلي من الـ assets المسجلة في pubspec.yaml. |
| 234 | <code>width: 58,</code> | بيضبط خاصية width للعنصر الحالي. |
| 235 | <code>height: 58,</code> | بيضبط خاصية height للعنصر الحالي. |
| 236 | <code>excludeFromSemantics: true,</code> | بيحدد قيمة الوسيط المسمّى excludeFromSemantics للعنصر المفتوح. |
| 237 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 238 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 239 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 240 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 241 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 242 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>


### `lib/screens/login_screen.dart`

<details>
<summary>افتح شرح 161 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>import 'package:flutter/material.dart';</code> | استيراد Widgets وMaterial 3 والثيم والـ dialogs. |
| 2 | <code>import 'package:provider/provider.dart';</code> | استيراد Consumer وMultiProvider وقراءة الحالة من context. |
| 3 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 4 | <code>import '../providers/session_provider.dart';</code> | استيراد الأنواع والدوال من ملف session_provider.dart. |
| 5 | <code>import '../utils/app_theme.dart';</code> | استيراد الأنواع والدوال من ملف app_theme.dart. |
| 6 | <code>import '../widgets/custom_button.dart';</code> | استيراد الأنواع والدوال من ملف custom_button.dart. |
| 7 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 8 | <code>class LoginScreen extends StatefulWidget {</code> | بداية تعريف LoginScreen، Widget لها State خاص. |
| 9 | <code>const LoginScreen({super.key});</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 10 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 11 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 12 | <code>State&lt;LoginScreen&gt; createState() =&gt; _LoginScreenState();</code> | بيربط StatefulWidget بكائن State الخاص بها. |
| 13 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 14 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 15 | <code>class _LoginScreenState extends State&lt;LoginScreen&gt; {</code> | بداية تعريف _LoginScreenState، الحالة اللي بتفضل موجودة طول ما الشاشة مركبة. |
| 16 | <code>final _formKey = GlobalKey&lt;FormState&gt;();</code> | بيوصل الحقول بحالة الفورم عشان يتم التحقق قبل Sign in. |
| 17 | <code>final _email = TextEditingController();</code> | بيربط نص الحقل بـ Controller أو ينظفه بعد إزالة الشاشة. |
| 18 | <code>bool _hidePassword = true;</code> | بيحدد هل حروف كلمة السر ظاهرة أثناء الإدخال. |
| 19 | <code>bool _busy = false;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 20 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 21 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 22 | <code>void dispose() {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 23 | <code>_email.dispose();</code> | بيربط نص الحقل بـ Controller أو ينظفه بعد إزالة الشاشة. |
| 24 | <code>super.dispose();</code> | بينظف كائن أو الاشتراك الخاص به من الذاكرة عند الإزالة. |
| 25 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 26 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 27 | <code>Future&lt;void&gt; _signIn({required bool guest}) async {</code> | بيستعيد أو يغير حالة الجلسة المحلية حسب الدخول أو الخروج. |
| 28 | <code>if (_busy) return;</code> | بيوقف أي محاولة جديدة طول ما تسجيل الدخول الحالي شغال. |
| 29 | <code>if (!guest) {</code> | إدخال الإيميل وكلمة السر مطلوب بس في Sign in. |
| 30 | <code>final form = _formKey.currentState;</code> | بيجيب حالة الفورم من المفتاح عشان يشغّل الـ validators. |
| 31 | <code>if (form == null &#124;&#124; !form.validate()) return;</code> | بيوقف الإرسال لو الفورم مش جاهز أو البيانات مش صالحة. |
| 32 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 33 |  | سطر فاضي للتنظيم. |
| 34 | <code>FocusScope.of(context).unfocus();</code> | بيستدعي FocusScope.of بالوسائط اللي بعده. |
| 35 | <code>setState(() =&gt; _busy = true);</code> | بيحدّث حالة محلية ويطلب من Flutter يرسم الجزء ده تاني. |
| 36 | <code>try {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 37 | <code>final session = context.read&lt;SessionProvider&gt;();</code> | بيقرأ الـ Provider من غير اشتراك، عشان ينفّذ عملية أو يهيّأ قيمة. |
| 38 | <code>if (guest) {</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 39 | <code>await session.continueAsGuest();</code> | بيستعيد أو يغير حالة الجلسة المحلية حسب الدخول أو الخروج. |
| 40 | <code>} else {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 41 | <code>await session.signIn(_email.text);</code> | بيستعيد أو يغير حالة الجلسة المحلية حسب الدخول أو الخروج. |
| 42 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 43 | <code>} catch (_) {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 44 | <code>if (mounted) {</code> | يتأكد إن الواجهة لسه مركبة قبل لمس سياقها أو حالتها. |
| 45 | <code>ScaffoldMessenger.of(context).showSnackBar(</code> | بيستدعي ScaffoldMessenger.of بالوسائط اللي بعده. |
| 46 | <code>const SnackBar(content: Text('Could not sign in. Try again.')),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 47 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 48 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 49 | <code>} finally {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 50 | <code>if (mounted) setState(() =&gt; _busy = false);</code> | يتأكد إن الواجهة لسه مركبة قبل لمس سياقها أو حالتها. |
| 51 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 52 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 53 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 54 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 55 | <code>Widget build(BuildContext context) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 56 | <code>final theme = Theme.of(context);</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 57 | <code>return Scaffold(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 58 | <code>body: SafeArea(</code> | بيضبط خاصية body للعنصر الحالي. |
| 59 | <code>child: Center(</code> | بيضبط خاصية child للعنصر الحالي. |
| 60 | <code>child: SingleChildScrollView(</code> | بيضبط خاصية child للعنصر الحالي. |
| 61 | <code>padding: const EdgeInsets.all(24),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 62 | <code>child: ConstrainedBox(</code> | بيضبط خاصية child للعنصر الحالي. |
| 63 | <code>constraints: const BoxConstraints(maxWidth: 440),</code> | بيحدد قيمة الوسيط المسمّى constraints للعنصر المفتوح. |
| 64 | <code>child: Form(</code> | بيوصل الحقول بحالة الفورم عشان يتم التحقق قبل Sign in. |
| 65 | <code>key: _formKey,</code> | بيوصل الحقول بحالة الفورم عشان يتم التحقق قبل Sign in. |
| 66 | <code>child: Column(</code> | بيضبط خاصية child للعنصر الحالي. |
| 67 | <code>crossAxisAlignment: CrossAxisAlignment.stretch,</code> | بيحدد قيمة الوسيط المسمّى crossAxisAlignment للعنصر المفتوح. |
| 68 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 69 | <code>Align(</code> | بيستدعي Align بالوسائط اللي بعده. |
| 70 | <code>alignment: Alignment.centerLeft,</code> | بيضبط خاصية alignment للعنصر الحالي. |
| 71 | <code>child: Container(</code> | بيضبط خاصية child للعنصر الحالي. |
| 72 | <code>padding: const EdgeInsets.all(14),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 73 | <code>decoration: BoxDecoration(</code> | بيحدد قيمة الوسيط المسمّى decoration للعنصر المفتوح. |
| 74 | <code>color: theme.colorScheme.primaryContainer,</code> | بيضبط خاصية color للعنصر الحالي. |
| 75 | <code>borderRadius: BorderRadius.circular(18),</code> | بيحدد قيمة الوسيط المسمّى borderRadius للعنصر المفتوح. |
| 76 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 77 | <code>child: Image.asset(</code> | بيحمّل لوجو GameZone المحلي من الـ assets المسجلة في pubspec.yaml. |
| 78 | <code>AppTheme.logoAsset,</code> | بيحمّل لوجو GameZone المحلي من الـ assets المسجلة في pubspec.yaml. |
| 79 | <code>width: 46,</code> | بيضبط خاصية width للعنصر الحالي. |
| 80 | <code>height: 46,</code> | بيضبط خاصية height للعنصر الحالي. |
| 81 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 82 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 83 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 84 | <code>const SizedBox(height: 22),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 85 | <code>Text('GameZone', style: theme.textTheme.displaySmall),</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 86 | <code>const SizedBox(height: 8),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 87 | <code>Text(</code> | بيستدعي Text بالوسائط اللي بعده. |
| 88 | <code>'Sign in or continue as a guest to browse Steam deals.',</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 89 | <code>style: TextStyle(</code> | بيضبط خاصية style للعنصر الحالي. |
| 90 | <code>color: theme.colorScheme.onSurfaceVariant,</code> | بيضبط خاصية color للعنصر الحالي. |
| 91 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 92 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 93 | <code>const SizedBox(height: 28),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 94 | <code>TextFormField(</code> | بيجهز حقل متحقق منه أو يراجع الإيميل قبل إنشاء الجلسة. |
| 95 | <code>controller: _email,</code> | بيربط نص الحقل بـ Controller أو ينظفه بعد إزالة الشاشة. |
| 96 | <code>keyboardType: TextInputType.emailAddress,</code> | بيحدد قيمة الوسيط المسمّى keyboardType للعنصر المفتوح. |
| 97 | <code>textInputAction: TextInputAction.next,</code> | بيحدد قيمة الوسيط المسمّى textInputAction للعنصر المفتوح. |
| 98 | <code>autocorrect: false,</code> | بيحدد قيمة الوسيط المسمّى autocorrect للعنصر المفتوح. |
| 99 | <code>decoration: const InputDecoration(</code> | بيحدد قيمة الوسيط المسمّى decoration للعنصر المفتوح. |
| 100 | <code>labelText: 'Email',</code> | بيحدد قيمة الوسيط المسمّى labelText للعنصر المفتوح. |
| 101 | <code>prefixIcon: Icon(Icons.mail_outline),</code> | بيحدد قيمة الوسيط المسمّى prefixIcon للعنصر المفتوح. |
| 102 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 103 | <code>validator: (value) {</code> | بيجهز حقل متحقق منه أو يراجع الإيميل قبل إنشاء الجلسة. |
| 104 | <code>final email = value?.trim() ?? '';</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 105 | <code>if (email.isEmpty) return 'Enter your email address.';</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 106 | <code>if (!SessionProvider.isValidEmail(email)) {</code> | بيجهز حقل متحقق منه أو يراجع الإيميل قبل إنشاء الجلسة. |
| 107 | <code>return 'Enter a valid email address.';</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 108 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 109 | <code>return null;</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 110 | <code>},</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 111 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 112 | <code>const SizedBox(height: 12),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 113 | <code>TextFormField(</code> | بيجهز حقل متحقق منه أو يراجع الإيميل قبل إنشاء الجلسة. |
| 114 | <code>obscureText: _hidePassword,</code> | بيحدد هل حروف كلمة السر ظاهرة أثناء الإدخال. |
| 115 | <code>enableSuggestions: false,</code> | بيحدد قيمة الوسيط المسمّى enableSuggestions للعنصر المفتوح. |
| 116 | <code>autocorrect: false,</code> | بيحدد قيمة الوسيط المسمّى autocorrect للعنصر المفتوح. |
| 117 | <code>onFieldSubmitted: (_) =&gt; _signIn(guest: false),</code> | بيستعيد أو يغير حالة الجلسة المحلية حسب الدخول أو الخروج. |
| 118 | <code>decoration: InputDecoration(</code> | بيحدد قيمة الوسيط المسمّى decoration للعنصر المفتوح. |
| 119 | <code>labelText: 'Password',</code> | بيحدد قيمة الوسيط المسمّى labelText للعنصر المفتوح. |
| 120 | <code>prefixIcon: const Icon(Icons.lock_outline),</code> | بيحدد قيمة الوسيط المسمّى prefixIcon للعنصر المفتوح. |
| 121 | <code>suffixIcon: IconButton(</code> | بيحدد قيمة الوسيط المسمّى suffixIcon للعنصر المفتوح. |
| 122 | <code>tooltip: _hidePassword</code> | بيحدد هل حروف كلمة السر ظاهرة أثناء الإدخال. |
| 123 | <code>? 'Show password'</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 124 | <code>: 'Hide password',</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 125 | <code>icon: Icon(</code> | بيضبط خاصية icon للعنصر الحالي. |
| 126 | <code>_hidePassword</code> | بيحدد هل حروف كلمة السر ظاهرة أثناء الإدخال. |
| 127 | <code>? Icons.visibility_outlined</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 128 | <code>: Icons.visibility_off_outlined,</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 129 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 130 | <code>onPressed: () =&gt;</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 131 | <code>setState(() =&gt; _hidePassword = !_hidePassword),</code> | بيحدد هل حروف كلمة السر ظاهرة أثناء الإدخال. |
| 132 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 133 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 134 | <code>validator: (value) {</code> | بيجهز حقل متحقق منه أو يراجع الإيميل قبل إنشاء الجلسة. |
| 135 | <code>final length = value?.trim().length ?? 0;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 136 | <code>if (length == 0) return 'Enter your password.';</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 137 | <code>if (length &lt; 6) return 'Use at least 6 characters.';</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 138 | <code>return null;</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 139 | <code>},</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 140 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 141 | <code>const SizedBox(height: 22),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 142 | <code>CustomButton(</code> | بيستدعي CustomButton بالوسائط اللي بعده. |
| 143 | <code>label: _busy ? 'Signing in…' : 'Sign in',</code> | بيضبط خاصية label للعنصر الحالي. |
| 144 | <code>icon: Icons.arrow_forward_rounded,</code> | بيضبط خاصية icon للعنصر الحالي. |
| 145 | <code>onPressed: _busy ? null : () =&gt; _signIn(guest: false),</code> | بيستعيد أو يغير حالة الجلسة المحلية حسب الدخول أو الخروج. |
| 146 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 147 | <code>const SizedBox(height: 8),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 148 | <code>OutlinedButton(</code> | بيستدعي OutlinedButton بالوسائط اللي بعده. |
| 149 | <code>onPressed: _busy ? null : () =&gt; _signIn(guest: true),</code> | بيستعيد أو يغير حالة الجلسة المحلية حسب الدخول أو الخروج. |
| 150 | <code>child: const Text('Continue as guest'),</code> | بيضبط خاصية child للعنصر الحالي. |
| 151 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 152 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 153 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 154 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 155 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 156 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 157 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 158 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 159 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 160 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 161 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>


### `lib/screens/main_screen.dart`

<details>
<summary>افتح شرح 75 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>import 'package:flutter/material.dart';</code> | استيراد Widgets وMaterial 3 والثيم والـ dialogs. |
| 2 | <code>import 'package:go_router/go_router.dart';</code> | استيراد المسارات وعمليات التنقل والحارس. |
| 3 | <code>import 'package:provider/provider.dart';</code> | استيراد Consumer وMultiProvider وقراءة الحالة من context. |
| 4 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 5 | <code>import '../providers/cart_provider.dart';</code> | استيراد الأنواع والدوال من ملف cart_provider.dart. |
| 6 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 7 | <code>class MainScreen extends StatelessWidget {</code> | بداية تعريف MainScreen، Widget بتترسم حسب المدخلات والحالة اللي بتقراها. |
| 8 | <code>const MainScreen({super.key, required this.navigation});</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 9 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 10 | <code>final StatefulNavigationShell navigation;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 11 | <code>static const _titles = ['GameZone', 'Favorites', 'Your cart', 'Profile'];</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 12 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 13 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 14 | <code>Widget build(BuildContext context) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 15 | <code>final index = navigation.currentIndex;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 16 | <code>final colors = Theme.of(context).colorScheme;</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 17 | <code>return Scaffold(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 18 | <code>appBar: AppBar(</code> | بيحدد قيمة الوسيط المسمّى appBar للعنصر المفتوح. |
| 19 | <code>title: Row(</code> | بيضبط خاصية title للعنصر الحالي. |
| 20 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 21 | <code>if (index == 0) ...[</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 22 | <code>Icon(Icons.sports_esports_rounded, color: colors.primary),</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 23 | <code>const SizedBox(width: 9),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 24 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 25 | <code>Flexible(</code> | بيستدعي Flexible بالوسائط اللي بعده. |
| 26 | <code>child: Text(</code> | بيضبط خاصية child للعنصر الحالي. |
| 27 | <code>_titles[index],</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 28 | <code>maxLines: 1,</code> | بيحدد قيمة الوسيط المسمّى maxLines للعنصر المفتوح. |
| 29 | <code>overflow: TextOverflow.ellipsis,</code> | بيحدد قيمة الوسيط المسمّى overflow للعنصر المفتوح. |
| 30 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 31 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 32 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 33 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 34 | <code>actions: [</code> | بيضبط خاصية actions للعنصر الحالي. |
| 35 | <code>Consumer&lt;CartProvider&gt;(</code> | بيرسم الجزء اللي يعتمد على Provider ويعيد بناءه مع تغيّر القيمة. |
| 36 | <code>builder: (context, cart, child) =&gt; IconButton(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 37 | <code>tooltip: 'Cart (${cart.count})',</code> | بيضبط خاصية tooltip للعنصر الحالي. |
| 38 | <code>onPressed: () =&gt; navigation.goBranch(2),</code> | بيبدّل التبويب مع الاحتفاظ بحالته. |
| 39 | <code>icon: Badge(</code> | بيضبط خاصية icon للعنصر الحالي. |
| 40 | <code>isLabelVisible: cart.count &gt; 0,</code> | بيحدد قيمة الوسيط المسمّى isLabelVisible للعنصر المفتوح. |
| 41 | <code>label: ExcludeSemantics(child: Text('${cart.count}')),</code> | بيضبط خاصية label للعنصر الحالي. |
| 42 | <code>child: child!,</code> | بيضبط خاصية child للعنصر الحالي. |
| 43 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 44 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 45 | <code>child: const Icon(Icons.shopping_cart_outlined),</code> | بيضبط خاصية child للعنصر الحالي. |
| 46 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 47 | <code>const SizedBox(width: 12),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 48 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 49 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 50 | <code>body: SafeArea(top: false, child: navigation),</code> | بيضبط خاصية body للعنصر الحالي. |
| 51 | <code>bottomNavigationBar: BottomNavigationBar(</code> | بيحدد قيمة الوسيط المسمّى bottomNavigationBar للعنصر المفتوح. |
| 52 | <code>currentIndex: index,</code> | بيحدد قيمة الوسيط المسمّى currentIndex للعنصر المفتوح. |
| 53 | <code>onTap: (index) =&gt; navigation.goBranch(index),</code> | بيبدّل التبويب مع الاحتفاظ بحالته. |
| 54 | <code>items: const [</code> | بيحدد قيمة الوسيط المسمّى items للعنصر المفتوح. |
| 55 | <code>BottomNavigationBarItem(</code> | بيستدعي BottomNavigationBarItem بالوسائط اللي بعده. |
| 56 | <code>icon: Icon(Icons.grid_view_rounded),</code> | بيضبط خاصية icon للعنصر الحالي. |
| 57 | <code>label: 'Home',</code> | بيضبط خاصية label للعنصر الحالي. |
| 58 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 59 | <code>BottomNavigationBarItem(</code> | بيستدعي BottomNavigationBarItem بالوسائط اللي بعده. |
| 60 | <code>icon: Icon(Icons.favorite_border_rounded),</code> | بيضبط خاصية icon للعنصر الحالي. |
| 61 | <code>label: 'Favorites',</code> | بيضبط خاصية label للعنصر الحالي. |
| 62 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 63 | <code>BottomNavigationBarItem(</code> | بيستدعي BottomNavigationBarItem بالوسائط اللي بعده. |
| 64 | <code>icon: Icon(Icons.shopping_bag_outlined),</code> | بيضبط خاصية icon للعنصر الحالي. |
| 65 | <code>label: 'Cart',</code> | بيضبط خاصية label للعنصر الحالي. |
| 66 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 67 | <code>BottomNavigationBarItem(</code> | بيستدعي BottomNavigationBarItem بالوسائط اللي بعده. |
| 68 | <code>icon: Icon(Icons.person_outline_rounded),</code> | بيضبط خاصية icon للعنصر الحالي. |
| 69 | <code>label: 'Profile',</code> | بيضبط خاصية label للعنصر الحالي. |
| 70 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 71 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 72 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 73 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 74 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 75 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>


### `lib/screens/profile_screen.dart`

<details>
<summary>افتح شرح 111 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>import 'package:flutter/material.dart';</code> | استيراد Widgets وMaterial 3 والثيم والـ dialogs. |
| 2 | <code>import 'package:provider/provider.dart';</code> | استيراد Consumer وMultiProvider وقراءة الحالة من context. |
| 3 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 4 | <code>import '../providers/session_provider.dart';</code> | استيراد الأنواع والدوال من ملف session_provider.dart. |
| 5 | <code>import '../providers/theme_provider.dart';</code> | استيراد الأنواع والدوال من ملف theme_provider.dart. |
| 6 | <code>import '../widgets/custom_button.dart';</code> | استيراد الأنواع والدوال من ملف custom_button.dart. |
| 7 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 8 | <code>class ProfileScreen extends StatefulWidget {</code> | بداية تعريف ProfileScreen، Widget لها State خاص. |
| 9 | <code>const ProfileScreen({super.key});</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 10 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 11 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 12 | <code>State&lt;ProfileScreen&gt; createState() =&gt; _ProfileScreenState();</code> | بيربط StatefulWidget بكائن State الخاص بها. |
| 13 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 14 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 15 | <code>class _ProfileScreenState extends State&lt;ProfileScreen&gt; {</code> | بداية تعريف _ProfileScreenState، الحالة اللي بتفضل موجودة طول ما الشاشة مركبة. |
| 16 | <code>bool _busy = false;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 17 | <code>bool _savingTheme = false;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 18 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 19 | <code>Future&lt;void&gt; _logout() async {</code> | بيعرف أو يستنى عملية غير متزامنة من غير ما يوقف رسم الواجهة. |
| 20 | <code>setState(() =&gt; _busy = true);</code> | بيحدّث حالة محلية ويطلب من Flutter يرسم الجزء ده تاني. |
| 21 | <code>try {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 22 | <code>await context.read&lt;SessionProvider&gt;().signOut();</code> | بيقرأ الـ Provider من غير اشتراك، عشان ينفّذ عملية أو يهيّأ قيمة. |
| 23 | <code>} catch (_) {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 24 | <code>if (mounted) _message('Could not sign out. Try again.');</code> | يتأكد إن الواجهة لسه مركبة قبل لمس سياقها أو حالتها. |
| 25 | <code>} finally {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 26 | <code>if (mounted) setState(() =&gt; _busy = false);</code> | يتأكد إن الواجهة لسه مركبة قبل لمس سياقها أو حالتها. |
| 27 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 28 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 29 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 30 | <code>Future&lt;void&gt; _changeTheme(bool dark) async {</code> | بيعرف أو يستنى عملية غير متزامنة من غير ما يوقف رسم الواجهة. |
| 31 | <code>setState(() =&gt; _savingTheme = true);</code> | بيحدّث حالة محلية ويطلب من Flutter يرسم الجزء ده تاني. |
| 32 | <code>try {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 33 | <code>await context.read&lt;ThemeProvider&gt;().setDark(dark);</code> | بيقرأ الـ Provider من غير اشتراك، عشان ينفّذ عملية أو يهيّأ قيمة. |
| 34 | <code>} catch (_) {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 35 | <code>if (mounted) _message('Could not save your appearance preference.');</code> | يتأكد إن الواجهة لسه مركبة قبل لمس سياقها أو حالتها. |
| 36 | <code>} finally {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 37 | <code>if (mounted) setState(() =&gt; _savingTheme = false);</code> | يتأكد إن الواجهة لسه مركبة قبل لمس سياقها أو حالتها. |
| 38 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 39 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 40 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 41 | <code>void _message(String message) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 42 | <code>ScaffoldMessenger.of(context)</code> | بيستدعي ScaffoldMessenger.of بالوسائط اللي بعده. |
| 43 | <code>.showSnackBar(SnackBar(content: Text(message)));</code> | بيستدعي .showSnackBar بالوسائط اللي بعده. |
| 44 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 45 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 46 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 47 | <code>Widget build(BuildContext context) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 48 | <code>final session = context.watch&lt;SessionProvider&gt;();</code> | بيقرأ الحالة ويعمل اشتراك للتغييرات عشان الواجهة تتحدّث. |
| 49 | <code>final theme = Theme.of(context);</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 50 | <code>final colors = theme.colorScheme;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 51 | <code>final dark = context.watch&lt;ThemeProvider&gt;().isDark;</code> | بيقرأ الحالة ويعمل اشتراك للتغييرات عشان الواجهة تتحدّث. |
| 52 | <code>return ListView(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 53 | <code>padding: const EdgeInsets.all(16),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 54 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 55 | <code>Card(</code> | بيستدعي Card بالوسائط اللي بعده. |
| 56 | <code>child: ListTile(</code> | بيضبط خاصية child للعنصر الحالي. |
| 57 | <code>leading: CircleAvatar(</code> | بيضبط خاصية leading للعنصر الحالي. |
| 58 | <code>backgroundColor: colors.primaryContainer,</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 59 | <code>child: Icon(</code> | بيضبط خاصية child للعنصر الحالي. |
| 60 | <code>Icons.person_outline,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 61 | <code>color: colors.onPrimaryContainer,</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 62 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 63 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 64 | <code>title: Text(session.isGuest ? 'Guest' : session.email ?? ''),</code> | بيضبط خاصية title للعنصر الحالي. |
| 65 | <code>subtitle: Text(</code> | بيضبط خاصية subtitle للعنصر الحالي. |
| 66 | <code>session.isGuest ? 'Guest session' : 'Signed in on this device',</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 67 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 68 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 69 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 70 | <code>const SizedBox(height: 14),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 71 | <code>Card(</code> | بيستدعي Card بالوسائط اللي بعده. |
| 72 | <code>child: SwitchListTile(</code> | بيضبط خاصية child للعنصر الحالي. |
| 73 | <code>secondary: Icon(</code> | بيحدد قيمة الوسيط المسمّى secondary للعنصر المفتوح. |
| 74 | <code>dark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,</code> | بيتجهز أو يبدّل الثيم الحالي وبيحفظ الاختيار. |
| 75 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 76 | <code>title: const Text('Dark mode'),</code> | بيضبط خاصية title للعنصر الحالي. |
| 77 | <code>value: dark,</code> | بيضبط خاصية value للعنصر الحالي. |
| 78 | <code>onChanged: _savingTheme ? null : _changeTheme,</code> | بيضبط خاصية onChanged للعنصر الحالي. |
| 79 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 80 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 81 | <code>const SizedBox(height: 14),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 82 | <code>Card(</code> | بيستدعي Card بالوسائط اللي بعده. |
| 83 | <code>child: Padding(</code> | بيضبط خاصية child للعنصر الحالي. |
| 84 | <code>padding: const EdgeInsets.all(16),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 85 | <code>child: Column(</code> | بيضبط خاصية child للعنصر الحالي. |
| 86 | <code>crossAxisAlignment: CrossAxisAlignment.start,</code> | بيحدد قيمة الوسيط المسمّى crossAxisAlignment للعنصر المفتوح. |
| 87 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 88 | <code>Text('About GameZone', style: theme.textTheme.titleLarge),</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 89 | <code>const SizedBox(height: 8),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 90 | <code>const Text(</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 91 | <code>'GameZone is a university Flutter project for browsing Steam deals.',</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 92 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 93 | <code>const SizedBox(height: 12),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 94 | <code>Text(</code> | بيستدعي Text بالوسائط اللي بعده. |
| 95 | <code>'Prices and ratings provided by CheapShark · cheapshark.com',</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 96 | <code>style: TextStyle(color: colors.onSurfaceVariant),</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 97 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 98 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 99 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 100 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 101 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 102 | <code>const SizedBox(height: 16),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 103 | <code>CustomButton(</code> | بيستدعي CustomButton بالوسائط اللي بعده. |
| 104 | <code>label: 'Log out',</code> | بيضبط خاصية label للعنصر الحالي. |
| 105 | <code>icon: Icons.logout,</code> | بيضبط خاصية icon للعنصر الحالي. |
| 106 | <code>onPressed: _busy ? null : _logout,</code> | بيضبط خاصية onPressed للعنصر الحالي. |
| 107 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 108 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 109 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 110 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 111 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>


### `lib/screens/splash_screen.dart`

<details>
<summary>افتح شرح 63 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>import 'package:flutter/material.dart';</code> | استيراد Widgets وMaterial 3 والثيم والـ dialogs. |
| 2 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 3 | <code>import '../utils/app_theme.dart';</code> | استيراد الأنواع والدوال من ملف app_theme.dart. |
| 4 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 5 | <code>class SplashScreen extends StatefulWidget {</code> | بداية تعريف SplashScreen، Widget لها State خاص. |
| 6 | <code>const SplashScreen({super.key, required this.onRestore});</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 7 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 8 | <code>final Future&lt;void&gt; Function() onRestore;</code> | بيعرف أو يستنى عملية غير متزامنة من غير ما يوقف رسم الواجهة. |
| 9 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 10 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 11 | <code>State&lt;SplashScreen&gt; createState() =&gt; _SplashScreenState();</code> | بيربط StatefulWidget بكائن State الخاص بها. |
| 12 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 13 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 14 | <code>class _SplashScreenState extends State&lt;SplashScreen&gt; {</code> | بداية تعريف _SplashScreenState، الحالة اللي بتفضل موجودة طول ما الشاشة مركبة. |
| 15 | <code>bool _failed = false;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 16 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 17 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 18 | <code>void initState() {</code> | بيجهز حالة الشاشة مرة واحدة ويبدأ الشغل بعد أول frame عند الحاجة. |
| 19 | <code>super.initState();</code> | بيجهز حالة الشاشة مرة واحدة ويبدأ الشغل بعد أول frame عند الحاجة. |
| 20 | <code>_start();</code> | بيستدعي _start بالوسائط اللي بعده. |
| 21 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 22 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 23 | <code>Future&lt;void&gt; _start() async {</code> | بيعرف أو يستنى عملية غير متزامنة من غير ما يوقف رسم الواجهة. |
| 24 | <code>try {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 25 | <code>await widget.onRestore();</code> | بيربط شاشة Splash بتهيئة التخزين والجلسة والثيم. |
| 26 | <code>} catch (_) {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 27 | <code>if (mounted) setState(() =&gt; _failed = true);</code> | يتأكد إن الواجهة لسه مركبة قبل لمس سياقها أو حالتها. |
| 28 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 29 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 30 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 31 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 32 | <code>Widget build(BuildContext context) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 33 | <code>return Scaffold(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 34 | <code>body: Center(</code> | بيضبط خاصية body للعنصر الحالي. |
| 35 | <code>child: SingleChildScrollView(</code> | بيضبط خاصية child للعنصر الحالي. |
| 36 | <code>padding: const EdgeInsets.all(24),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 37 | <code>child: Column(</code> | بيضبط خاصية child للعنصر الحالي. |
| 38 | <code>mainAxisSize: MainAxisSize.min,</code> | بيحدد قيمة الوسيط المسمّى mainAxisSize للعنصر المفتوح. |
| 39 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 40 | <code>Image.asset(AppTheme.logoAsset, width: 114, height: 114),</code> | بيحمّل لوجو GameZone المحلي من الـ assets المسجلة في pubspec.yaml. |
| 41 | <code>Text(</code> | بيستدعي Text بالوسائط اللي بعده. |
| 42 | <code>'GameZone',</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 43 | <code>style: Theme.of(context).textTheme.headlineLarge,</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 44 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 45 | <code>const SizedBox(height: 24),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 46 | <code>if (_failed) ...[</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 47 | <code>const Text('Could not open local storage.'),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 48 | <code>TextButton(</code> | بيستدعي TextButton بالوسائط اللي بعده. |
| 49 | <code>onPressed: () {</code> | بيضبط خاصية onPressed للعنصر الحالي. |
| 50 | <code>setState(() =&gt; _failed = false);</code> | بيحدّث حالة محلية ويطلب من Flutter يرسم الجزء ده تاني. |
| 51 | <code>_start();</code> | بيستدعي _start بالوسائط اللي بعده. |
| 52 | <code>},</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 53 | <code>child: const Text('Retry'),</code> | بيضبط خاصية child للعنصر الحالي. |
| 54 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 55 | <code>] else</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 56 | <code>const CircularProgressIndicator(),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 57 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 58 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 59 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 60 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 61 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 62 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 63 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>


### `lib/services/api_service.dart`

<details>
<summary>افتح شرح 84 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>import 'package:dio/dio.dart';</code> | استيراد العميل وGET وDioException. |
| 2 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 3 | <code>import '../models/game_model.dart';</code> | استيراد الأنواع والدوال من ملف game_model.dart. |
| 4 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 5 | <code>class ApiService {</code> | بداية تعريف ApiService ومسؤوليته موضحة في خريطة الملفات. |
| 6 | <code>ApiService({Dio? client})</code> | بيستدعي ApiService بالوسائط اللي بعده. |
| 7 | <code>: _client =</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 8 | <code>client ??</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 9 | <code>Dio(</code> | بيستدعي Dio بالوسائط اللي بعده. |
| 10 | <code>BaseOptions(</code> | بيستدعي BaseOptions بالوسائط اللي بعده. |
| 11 | <code>connectTimeout: const Duration(seconds: 8),</code> | بيحدد أقصى انتظار للاتصال أو استقبال الرد بدل تحميل مفتوح. |
| 12 | <code>receiveTimeout: const Duration(seconds: 12),</code> | بيحدد أقصى انتظار للاتصال أو استقبال الرد بدل تحميل مفتوح. |
| 13 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 14 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 15 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 16 | <code>final Dio _client;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 17 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 18 | <code>Future&lt;List&lt;Game&gt;&gt; fetchGames() async {</code> | بيعرف أو يستنى عملية غير متزامنة من غير ما يوقف رسم الواجهة. |
| 19 | <code>try {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 20 | <code>final response = await _client.get&lt;Object?&gt;(</code> | بيحدد طلب CheapShark GET ومعاملاته أو بيانات تعريف العميل. |
| 21 | <code>'https://www.cheapshark.com/api/1.0/deals',</code> | بيحدد طلب CheapShark GET ومعاملاته أو بيانات تعريف العميل. |
| 22 | <code>queryParameters: {'storeID': 1, 'pageNumber': 0, 'pageSize': 30},</code> | بيحدد طلب CheapShark GET ومعاملاته أو بيانات تعريف العميل. |
| 23 | <code>options: Options(</code> | بيحدد قيمة الوسيط المسمّى options للعنصر المفتوح. |
| 24 | <code>headers: {</code> | بيحدد قيمة الوسيط المسمّى headers للعنصر المفتوح. |
| 25 | <code>'User-Agent': 'GameZone/1.1 (Flutter university project)',</code> | بيحدد طلب CheapShark GET ومعاملاته أو بيانات تعريف العميل. |
| 26 | <code>'Accept': 'application/json',</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 27 | <code>},</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 28 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 29 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 30 | <code>final records = response.data;</code> | بيقرأ قائمة السجلات من رد Dio. |
| 31 | <code>if (records is! List) {</code> | إن كان الرد مش قائمة، بنعامله كبيانات غير متوقعة. |
| 32 | <code>throw const FormatException('Expected a list');</code> | بيبعت خطأ للجزء المسئول عن التعامل مع العملية. |
| 33 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 34 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 35 | <code>final gamesById = &lt;String, Game&gt;{};</code> | بيجهز Map تحفظ أول لعبة لكل معرف وتحافظ على ترتيب الإدخال. |
| 36 | <code>for (final record in records) {</code> | بيفحص كل سجل من السيرفر لوحده. |
| 37 | <code>if (record is! Map&lt;String, dynamic&gt;) continue;</code> | بيتخطى أي سجل مش خريطة بالمفاتيح اللي الموديل مستنيها. |
| 38 | <code>try {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 39 | <code>final game = Game.fromJson(record);</code> | بيحوّل السجل الصالح لـ Game. |
| 40 | <code>if (!gamesById.containsKey(game.id)) {</code> | لو اللعبة موجودة بنفس الـ ID، بيسيب أول عرض وصل. |
| 41 | <code>gamesById[game.id] = game;</code> | بيسجل العرض باستخدام معرف اللعبة كمفتاح. |
| 42 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 43 | <code>} on FormatException {</code> | بيفصل البيانات غير المتوقعة عن نجاح الطلب أو نقص سجل واحد. |
| 44 | <code>// Keep valid deals if one record is incomplete.</code> | تعليق بيوضح سبب اختيار التنفيذ من غير ما يتنفذ. |
| 45 | <code>continue;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 46 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 47 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 48 | <code>if (records.isNotEmpty &amp;&amp; gamesById.isEmpty) {</code> | لو السيرفر بعت سجلات وكلها بايظة، بيرجع خطأ بدل ما يعرض قائمة فاضية. |
| 49 | <code>throw const FormatException('No valid game deals');</code> | بيفصل البيانات غير المتوقعة عن نجاح الطلب أو نقص سجل واحد. |
| 50 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 51 | <code>return gamesById.values.toList();</code> | بيرجع قائمة العروض من غير تكرار. |
| 52 | <code>} on DioException catch (error) {</code> | بيقرأ نوع مشكلة Dio أو كود HTTP ويختار رسالة للمستخدم. |
| 53 | <code>throw ApiException(_messageFor(error));</code> | بيقرأ نوع مشكلة Dio أو كود HTTP ويختار رسالة للمستخدم. |
| 54 | <code>} on FormatException {</code> | بيفصل البيانات غير المتوقعة عن نجاح الطلب أو نقص سجل واحد. |
| 55 | <code>throw const ApiException(_invalidResponse);</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 56 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 57 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 58 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 59 | <code>static const _invalidResponse =</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 60 | <code>'The store sent an unexpected response. Try again.';</code> | بيفصل البيانات غير المتوقعة عن نجاح الطلب أو نقص سجل واحد. |
| 61 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 62 | <code>String _messageFor(DioException error) {</code> | بيقرأ نوع مشكلة Dio أو كود HTTP ويختار رسالة للمستخدم. |
| 63 | <code>if (error.error is FormatException) return _invalidResponse;</code> | بيفصل البيانات غير المتوقعة عن نجاح الطلب أو نقص سجل واحد. |
| 64 | <code>if (error.response?.statusCode == 429) {</code> | بيقرأ نوع مشكلة Dio أو كود HTTP ويختار رسالة للمستخدم. |
| 65 | <code>return 'Too many requests. Wait a moment and try again.';</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 66 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 67 | <code>return switch (error.type) {</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 68 | <code>DioExceptionType.connectionError =&gt;</code> | بيقرأ نوع مشكلة Dio أو كود HTTP ويختار رسالة للمستخدم. |
| 69 | <code>'Could not reach the store. Check your internet connection.',</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 70 | <code>DioExceptionType.connectionTimeout =&gt;</code> | بيقرأ نوع مشكلة Dio أو كود HTTP ويختار رسالة للمستخدم. |
| 71 | <code>'Connecting to the store took too long. Try again.',</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 72 | <code>DioExceptionType.receiveTimeout =&gt;</code> | بيقرأ نوع مشكلة Dio أو كود HTTP ويختار رسالة للمستخدم. |
| 73 | <code>'The store took too long to respond. Try again.',</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 74 | <code>DioExceptionType.badResponse =&gt;</code> | بيقرأ نوع مشكلة Dio أو كود HTTP ويختار رسالة للمستخدم. |
| 75 | <code>'The store is temporarily unable to load deals. Try again.',</code> | ده نص أو قيمة نصية مستخدمة في العنصر أو العملية الحالية. |
| 76 | <code>_ =&gt; 'Could not load deals. Try again.',</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 77 | <code>};</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 78 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 79 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 80 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 81 | <code>class ApiException implements Exception {</code> | بداية تعريف ApiException ومسؤوليته موضحة في خريطة الملفات. |
| 82 | <code>const ApiException(this.message);</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 83 | <code>final String message;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 84 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>


### `lib/services/storage_service.dart`

<details>
<summary>افتح شرح 83 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>import 'dart:convert';</code> | استيراد jsonEncode وjsonDecode. |
| 2 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 3 | <code>import 'package:shared_preferences/shared_preferences.dart';</code> | استيراد قراءة وكتابة القيم البسيطة على الجهاز. |
| 4 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 5 | <code>import '../models/game_model.dart';</code> | استيراد الأنواع والدوال من ملف game_model.dart. |
| 6 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 7 | <code>class StorageService {</code> | بداية تعريف StorageService ومسؤوليته موضحة في خريطة الملفات. |
| 8 | <code>const StorageService(this._preferences);</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 9 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 10 | <code>// Keep the original session key so existing installations can upgrade.</code> | بيوضح سبب الاحتفاظ بمفتاح التخزين القديم. |
| 11 | <code>static const _sessionKey = 'demoEmail';</code> | ده مفتاح الجلسة القديم. بنستخدمه عشان الجلسات اللي اتحفظت قبل التعديل تفضل شغالة. |
| 12 | <code>static const _themeKey = 'prefersDark';</code> | ده المفتاح المستخدم في حفظ وضع الألوان. |
| 13 |  | سطر فاضي للتنظيم. |
| 14 | <code>final SharedPreferences _preferences;</code> | بيتواصل مع التخزين المحلي ويقرأ أو يكتب القيمة المطلوبة. |
| 15 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 16 | <code>static Future&lt;StorageService&gt; open() async {</code> | الدالة بتستنى فتح SharedPreferences قبل ما ترجع الخدمة. |
| 17 | <code>final preferences = await SharedPreferences.getInstance();</code> | بيفتح التخزين المحلي ويستنى لحد ما يبقى جاهز. |
| 18 | <code>return StorageService(preferences);</code> | بيغلف التخزين في خدمة بتستخدمها الـ Providers. |
| 19 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 20 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 21 | <code>// An empty email represents a guest. A missing key represents logout.</code> | تعليق بيوضح سبب اختيار التنفيذ من غير ما يتنفذ. |
| 22 | <code>String? get sessionEmail {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 23 | <code>final value = _preferences.get(_sessionKey);</code> | بيقرأ علامة الضيف أو الإيميل باستخدام المفتاح الثابت. |
| 24 | <code>return value is String ? value : null;</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 25 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 26 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 27 | <code>bool? get prefersDark {</code> | بيتواصل مع التخزين المحلي ويقرأ أو يكتب القيمة المطلوبة. |
| 28 | <code>final value = _preferences.get(_themeKey);</code> | بيقرأ وضع الألوان من نفس المفتاح اللي اتحفظ تحته. |
| 29 | <code>return value is bool ? value : null;</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 30 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 31 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 32 | <code>Future&lt;void&gt; saveTheme(bool isDark) async {</code> | بيتواصل مع التخزين المحلي ويقرأ أو يكتب القيمة المطلوبة. |
| 33 | <code>final saved = await _preferences.setBool(_themeKey, isDark);</code> | بيستنى نتيجة الحفظ في SharedPreferences. |
| 34 | <code>if (!saved) {</code> | لو الكتابة فشلت، بيرمي خطأ للدالة اللي طلبت الحفظ. |
| 35 | <code>throw StateError('Could not save the theme');</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 36 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 37 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 38 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 39 | <code>Future&lt;void&gt; signIn(String email) async {</code> | بيستعيد أو يغير حالة الجلسة المحلية حسب الدخول أو الخروج. |
| 40 | <code>final saved = await _preferences.setString(_sessionKey, email);</code> | بيستنى نتيجة الحفظ في SharedPreferences. |
| 41 | <code>if (!saved) {</code> | لو الكتابة فشلت، بيرمي خطأ للدالة اللي طلبت الحفظ. |
| 42 | <code>throw StateError('Could not save the demo session');</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 43 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 44 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 45 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 46 | <code>Future&lt;void&gt; signOut() async {</code> | بيستعيد أو يغير حالة الجلسة المحلية حسب الدخول أو الخروج. |
| 47 | <code>final removed = await _preferences.remove(_sessionKey);</code> | بيمسح مفتاح الجلسة لوحده ويستنى نتيجة المسح. |
| 48 | <code>if (!removed) {</code> | لو مسح مفتاح الجلسة فشل، بيرمي خطأ عشان الواجهة تعرض المشكلة. |
| 49 | <code>throw StateError('Could not remove the demo session');</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 50 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 51 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 52 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 53 | <code>List&lt;Game&gt; readGames(String key) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 54 | <code>final records = _preferences.get(key);</code> | بيقرأ سجلات السلة أو المفضلة من المفتاح المطلوب. |
| 55 | <code>final games = &lt;Game&gt;[];</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 56 | <code>if (records is! List) return games;</code> | لو المفتاح ناقص أو نوعه غلط، بيرجع قائمة ألعاب فاضية. |
| 57 |  | سطر فاضي للتنظيم. |
| 58 | <code>for (final entry in records) {</code> | بيعدي على السجلات المحفوظة واحد واحد. |
| 59 | <code>if (entry is! String) continue;</code> | بيتخطى القيم اللي مش نصوص JSON. |
| 60 | <code>try {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 61 | <code>final data = jsonDecode(entry);</code> | بيحوّل بين كائن Game وخرائط JSON والنص اللي ينفع يتخزن. |
| 62 | <code>if (data is Map&lt;String, dynamic&gt;) {</code> | لو فك JSON رجّع خريطة، بنبني منها Game. |
| 63 | <code>games.add(Game.fromJson(data));</code> | بيضّيف اللعبة المسترجعة للقائمة. |
| 64 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 65 | <code>} on FormatException {</code> | بيفصل البيانات غير المتوقعة عن نجاح الطلب أو نقص سجل واحد. |
| 66 | <code>// Skip a damaged record and restore the rest.</code> | تعليق بيوضح سبب اختيار التنفيذ من غير ما يتنفذ. |
| 67 | <code>continue;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 68 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 69 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 70 | <code>return games;</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 71 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 72 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 73 | <code>Future&lt;void&gt; saveGames(String key, List&lt;Game&gt; games) async {</code> | بيعرف أو يستنى عملية غير متزامنة من غير ما يوقف رسم الواجهة. |
| 74 | <code>final records = &lt;String&gt;[];</code> | بيجهز قائمة نصوص لحفظ الألعاب. |
| 75 | <code>for (final game in games) {</code> | بيعدي على كل لعبة مطلوب حفظها. |
| 76 | <code>records.add(jsonEncode(game.toJson()));</code> | بيحوّل بيانات اللعبة لنص JSON ويضيفه لقائمة الحفظ. |
| 77 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 78 | <code>final saved = await _preferences.setStringList(key, records);</code> | بيستنى نتيجة الحفظ في SharedPreferences. |
| 79 | <code>if (!saved) {</code> | لو الكتابة فشلت، بيرمي خطأ للدالة اللي طلبت الحفظ. |
| 80 | <code>throw StateError('Could not save $key');</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 81 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 82 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 83 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>


### `lib/utils/app_theme.dart`

<details>
<summary>افتح شرح 115 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>import 'package:flutter/material.dart';</code> | استيراد Widgets وMaterial 3 والثيم والـ dialogs. |
| 2 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 3 | <code>abstract final class AppTheme {</code> | بداية تعريف AppTheme ومسؤوليته موضحة في خريطة الملفات. |
| 4 | <code>static const logoAsset = 'assets/images/gamezone_logo.png';</code> | بيحمّل لوجو GameZone المحلي من الـ assets المسجلة في pubspec.yaml. |
| 5 | <code>static const bannerColors = [Color(0xFF39246B), Color(0xFF231743)];</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 6 | <code>static const bannerForeground = Color(0xFFF1EAFF);</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 7 | <code>static const green = Color(0xFFACF1C6);</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 8 | <code>static const discountForeground = Color(0xFF102F23);</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 9 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 10 | <code>static final dark = _build(</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 11 | <code>Brightness.dark,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 12 | <code>background: const Color(0xFF0E1020),</code> | بيحدد قيمة الوسيط المسمّى background للعنصر المفتوح. |
| 13 | <code>panel: const Color(0xFF191C31),</code> | بيحدد قيمة الوسيط المسمّى panel للعنصر المفتوح. |
| 14 | <code>primary: const Color(0xFFC7B5FF),</code> | بيحدد قيمة الوسيط المسمّى primary للعنصر المفتوح. |
| 15 | <code>onPrimary: const Color(0xFF21113F),</code> | بيحدد قيمة الوسيط المسمّى onPrimary للعنصر المفتوح. |
| 16 | <code>muted: const Color(0xFFB6BDD8),</code> | بيحدد قيمة الوسيط المسمّى muted للعنصر المفتوح. |
| 17 | <code>tint: const Color(0xFF38285D),</code> | بيحدد قيمة الوسيط المسمّى tint للعنصر المفتوح. |
| 18 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 19 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 20 | <code>static final light = _build(</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 21 | <code>Brightness.light,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 22 | <code>background: const Color(0xFFF5F3FB),</code> | بيحدد قيمة الوسيط المسمّى background للعنصر المفتوح. |
| 23 | <code>panel: Colors.white,</code> | بيحدد قيمة الوسيط المسمّى panel للعنصر المفتوح. |
| 24 | <code>primary: const Color(0xFF5A389B),</code> | بيحدد قيمة الوسيط المسمّى primary للعنصر المفتوح. |
| 25 | <code>onPrimary: Colors.white,</code> | بيحدد قيمة الوسيط المسمّى onPrimary للعنصر المفتوح. |
| 26 | <code>muted: const Color(0xFF514864),</code> | بيحدد قيمة الوسيط المسمّى muted للعنصر المفتوح. |
| 27 | <code>tint: const Color(0xFFECE3FF),</code> | بيحدد قيمة الوسيط المسمّى tint للعنصر المفتوح. |
| 28 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 29 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 30 | <code>static ThemeData _build(</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 31 | <code>Brightness brightness, {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 32 | <code>required Color background,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 33 | <code>required Color panel,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 34 | <code>required Color primary,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 35 | <code>required Color onPrimary,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 36 | <code>required Color muted,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 37 | <code>required Color tint,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 38 | <code>}) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 39 | <code>final scheme =</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 40 | <code>ColorScheme.fromSeed(</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 41 | <code>seedColor: const Color(0xFF8F67F7),</code> | بيحدد قيمة الوسيط المسمّى seedColor للعنصر المفتوح. |
| 42 | <code>brightness: brightness,</code> | بيحدد قيمة الوسيط المسمّى brightness للعنصر المفتوح. |
| 43 | <code>).copyWith(</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 44 | <code>primary: primary,</code> | بيحدد قيمة الوسيط المسمّى primary للعنصر المفتوح. |
| 45 | <code>onPrimary: onPrimary,</code> | بيحدد قيمة الوسيط المسمّى onPrimary للعنصر المفتوح. |
| 46 | <code>surface: panel,</code> | بيحدد قيمة الوسيط المسمّى surface للعنصر المفتوح. |
| 47 | <code>onSurfaceVariant: muted,</code> | بيحدد قيمة الوسيط المسمّى onSurfaceVariant للعنصر المفتوح. |
| 48 | <code>primaryContainer: tint,</code> | بيحدد قيمة الوسيط المسمّى primaryContainer للعنصر المفتوح. |
| 49 | <code>onPrimaryContainer: primary,</code> | بيحدد قيمة الوسيط المسمّى onPrimaryContainer للعنصر المفتوح. |
| 50 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 51 | <code>final base = ThemeData(useMaterial3: true, colorScheme: scheme);</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 52 | <code>return base.copyWith(</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 53 | <code>scaffoldBackgroundColor: background,</code> | بيحدد قيمة الوسيط المسمّى scaffoldBackgroundColor للعنصر المفتوح. |
| 54 | <code>textTheme: base.textTheme.copyWith(</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 55 | <code>displaySmall: base.textTheme.displaySmall?.copyWith(</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 56 | <code>fontWeight: FontWeight.w800,</code> | بيحدد قيمة الوسيط المسمّى fontWeight للعنصر المفتوح. |
| 57 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 58 | <code>headlineMedium: base.textTheme.headlineMedium?.copyWith(</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 59 | <code>fontWeight: FontWeight.w800,</code> | بيحدد قيمة الوسيط المسمّى fontWeight للعنصر المفتوح. |
| 60 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 61 | <code>headlineSmall: base.textTheme.headlineSmall?.copyWith(</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 62 | <code>fontWeight: FontWeight.w800,</code> | بيحدد قيمة الوسيط المسمّى fontWeight للعنصر المفتوح. |
| 63 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 64 | <code>titleLarge: base.textTheme.titleLarge?.copyWith(</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 65 | <code>fontWeight: FontWeight.w800,</code> | بيحدد قيمة الوسيط المسمّى fontWeight للعنصر المفتوح. |
| 66 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 67 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 68 | <code>appBarTheme: AppBarTheme(</code> | بيحدد قيمة الوسيط المسمّى appBarTheme للعنصر المفتوح. |
| 69 | <code>backgroundColor: background,</code> | بيحدد قيمة الوسيط المسمّى backgroundColor للعنصر المفتوح. |
| 70 | <code>foregroundColor: scheme.onSurface,</code> | بيحدد قيمة الوسيط المسمّى foregroundColor للعنصر المفتوح. |
| 71 | <code>scrolledUnderElevation: 0,</code> | بيحدد قيمة الوسيط المسمّى scrolledUnderElevation للعنصر المفتوح. |
| 72 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 73 | <code>bottomNavigationBarTheme: BottomNavigationBarThemeData(</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 74 | <code>type: BottomNavigationBarType.fixed,</code> | بيحدد قيمة الوسيط المسمّى type للعنصر المفتوح. |
| 75 | <code>backgroundColor: panel,</code> | بيحدد قيمة الوسيط المسمّى backgroundColor للعنصر المفتوح. |
| 76 | <code>selectedItemColor: primary,</code> | بيحدد قيمة الوسيط المسمّى selectedItemColor للعنصر المفتوح. |
| 77 | <code>unselectedItemColor: muted,</code> | بيحدد قيمة الوسيط المسمّى unselectedItemColor للعنصر المفتوح. |
| 78 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 79 | <code>cardTheme: CardThemeData(</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 80 | <code>color: panel,</code> | بيضبط خاصية color للعنصر الحالي. |
| 81 | <code>elevation: 0,</code> | بيحدد قيمة الوسيط المسمّى elevation للعنصر المفتوح. |
| 82 | <code>margin: EdgeInsets.zero,</code> | بيحدد قيمة الوسيط المسمّى margin للعنصر المفتوح. |
| 83 | <code>clipBehavior: Clip.antiAlias,</code> | بيحدد قيمة الوسيط المسمّى clipBehavior للعنصر المفتوح. |
| 84 | <code>shape: RoundedRectangleBorder(</code> | بيحدد قيمة الوسيط المسمّى shape للعنصر المفتوح. |
| 85 | <code>borderRadius: const BorderRadius.all(Radius.circular(18)),</code> | بيحدد قيمة الوسيط المسمّى borderRadius للعنصر المفتوح. |
| 86 | <code>side: brightness == Brightness.light</code> | بيحدد قيمة الوسيط المسمّى side للعنصر المفتوح. |
| 87 | <code>? BorderSide(color: scheme.outlineVariant)</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 88 | <code>: BorderSide.none,</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 89 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 90 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 91 | <code>inputDecorationTheme: InputDecorationThemeData(</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 92 | <code>filled: true,</code> | بيحدد قيمة الوسيط المسمّى filled للعنصر المفتوح. |
| 93 | <code>fillColor: panel,</code> | بيحدد قيمة الوسيط المسمّى fillColor للعنصر المفتوح. |
| 94 | <code>border: OutlineInputBorder(</code> | بيضبط خاصية border للعنصر الحالي. |
| 95 | <code>borderRadius: BorderRadius.circular(14),</code> | بيحدد قيمة الوسيط المسمّى borderRadius للعنصر المفتوح. |
| 96 | <code>borderSide: brightness == Brightness.light</code> | بيحدد قيمة الوسيط المسمّى borderSide للعنصر المفتوح. |
| 97 | <code>? BorderSide(color: scheme.outlineVariant)</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 98 | <code>: BorderSide.none,</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 99 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 100 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 101 | <code>elevatedButtonTheme: ElevatedButtonThemeData(</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 102 | <code>style: ElevatedButton.styleFrom(</code> | بيضبط خاصية style للعنصر الحالي. |
| 103 | <code>backgroundColor: primary,</code> | بيحدد قيمة الوسيط المسمّى backgroundColor للعنصر المفتوح. |
| 104 | <code>foregroundColor: onPrimary,</code> | بيحدد قيمة الوسيط المسمّى foregroundColor للعنصر المفتوح. |
| 105 | <code>padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 106 | <code>shape: RoundedRectangleBorder(</code> | بيحدد قيمة الوسيط المسمّى shape للعنصر المفتوح. |
| 107 | <code>borderRadius: BorderRadius.circular(12),</code> | بيحدد قيمة الوسيط المسمّى borderRadius للعنصر المفتوح. |
| 108 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 109 | <code>textStyle: const TextStyle(fontWeight: FontWeight.w700),</code> | بيحدد قيمة الوسيط المسمّى textStyle للعنصر المفتوح. |
| 110 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 111 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 112 | <code>dialogTheme: DialogThemeData(backgroundColor: panel),</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 113 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 114 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 115 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>


### `lib/widgets/custom_button.dart`

<details>
<summary>افتح شرح 26 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>import 'package:flutter/material.dart';</code> | استيراد Widgets وMaterial 3 والثيم والـ dialogs. |
| 2 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 3 | <code>class CustomButton extends StatelessWidget {</code> | بداية تعريف CustomButton، Widget بتترسم حسب المدخلات والحالة اللي بتقراها. |
| 4 | <code>const CustomButton({</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 5 | <code>super.key,</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 6 | <code>required this.label,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 7 | <code>required this.icon,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 8 | <code>required this.onPressed,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 9 | <code>});</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 10 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 11 | <code>final String label;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 12 | <code>final IconData icon;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 13 | <code>final VoidCallback? onPressed;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 14 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 15 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 16 | <code>Widget build(BuildContext context) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 17 | <code>return SizedBox(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 18 | <code>width: double.infinity,</code> | بيضبط خاصية width للعنصر الحالي. |
| 19 | <code>child: ElevatedButton.icon(</code> | بيضبط خاصية child للعنصر الحالي. |
| 20 | <code>onPressed: onPressed,</code> | بيضبط خاصية onPressed للعنصر الحالي. |
| 21 | <code>icon: Icon(icon, size: 18),</code> | بيضبط خاصية icon للعنصر الحالي. |
| 22 | <code>label: Text(label),</code> | بيضبط خاصية label للعنصر الحالي. |
| 23 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 24 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 25 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 26 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>


### `lib/widgets/game_card.dart`

<details>
<summary>افتح شرح 244 سطر</summary>

| سطر | الكود | الشرح |
| ---: | --- | --- |
| 1 | <code>import 'package:flutter/material.dart';</code> | استيراد Widgets وMaterial 3 والثيم والـ dialogs. |
| 2 | <code>import 'package:provider/provider.dart';</code> | استيراد Consumer وMultiProvider وقراءة الحالة من context. |
| 3 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 4 | <code>import '../models/game_model.dart';</code> | استيراد الأنواع والدوال من ملف game_model.dart. |
| 5 | <code>import '../providers/cart_provider.dart';</code> | استيراد الأنواع والدوال من ملف cart_provider.dart. |
| 6 | <code>import '../providers/favorites_provider.dart';</code> | استيراد الأنواع والدوال من ملف favorites_provider.dart. |
| 7 | <code>import '../screens/game_details_screen.dart';</code> | استيراد الأنواع والدوال من ملف game_details_screen.dart. |
| 8 | <code>import '../utils/app_theme.dart';</code> | استيراد الأنواع والدوال من ملف app_theme.dart. |
| 9 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 10 | <code>class GameCard extends StatelessWidget {</code> | بداية تعريف GameCard، Widget بتترسم حسب المدخلات والحالة اللي بتقراها. |
| 11 | <code>const GameCard({super.key, required this.game});</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 12 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 13 | <code>final Game game;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 14 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 15 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 16 | <code>Widget build(BuildContext context) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 17 | <code>return Card(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 18 | <code>child: InkWell(</code> | بيضبط خاصية child للعنصر الحالي. |
| 19 | <code>onTap: () =&gt; GameDetailsScreen.open(context, game),</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 20 | <code>child: Column(</code> | بيضبط خاصية child للعنصر الحالي. |
| 21 | <code>crossAxisAlignment: CrossAxisAlignment.stretch,</code> | بيحدد قيمة الوسيط المسمّى crossAxisAlignment للعنصر المفتوح. |
| 22 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 23 | <code>Expanded(</code> | بيستدعي Expanded بالوسائط اللي بعده. |
| 24 | <code>child: Stack(</code> | بيضبط خاصية child للعنصر الحالي. |
| 25 | <code>fit: StackFit.expand,</code> | بيحدد قيمة الوسيط المسمّى fit للعنصر المفتوح. |
| 26 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 27 | <code>GameThumbnail(game: game),</code> | بيستدعي GameThumbnail بالوسائط اللي بعده. |
| 28 | <code>Positioned(</code> | بيستدعي Positioned بالوسائط اللي بعده. |
| 29 | <code>top: 5,</code> | بيحدد قيمة الوسيط المسمّى top للعنصر المفتوح. |
| 30 | <code>right: 5,</code> | بيحدد قيمة الوسيط المسمّى right للعنصر المفتوح. |
| 31 | <code>child: FavoriteButton(game: game),</code> | بيضبط خاصية child للعنصر الحالي. |
| 32 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 33 | <code>if (game.discount &gt; 0)</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 34 | <code>Positioned(</code> | بيستدعي Positioned بالوسائط اللي بعده. |
| 35 | <code>bottom: 7,</code> | بيحدد قيمة الوسيط المسمّى bottom للعنصر المفتوح. |
| 36 | <code>left: 8,</code> | بيحدد قيمة الوسيط المسمّى left للعنصر المفتوح. |
| 37 | <code>child: DiscountBadge(label: game.discountLabel),</code> | بيضبط خاصية child للعنصر الحالي. |
| 38 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 39 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 40 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 41 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 42 | <code>Padding(</code> | بيستدعي Padding بالوسائط اللي بعده. |
| 43 | <code>padding: const EdgeInsets.fromLTRB(10, 7, 10, 7),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 44 | <code>child: Column(</code> | بيضبط خاصية child للعنصر الحالي. |
| 45 | <code>crossAxisAlignment: CrossAxisAlignment.start,</code> | بيحدد قيمة الوسيط المسمّى crossAxisAlignment للعنصر المفتوح. |
| 46 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 47 | <code>Text(</code> | بيستدعي Text بالوسائط اللي بعده. |
| 48 | <code>game.title,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 49 | <code>maxLines: 2,</code> | بيحدد قيمة الوسيط المسمّى maxLines للعنصر المفتوح. |
| 50 | <code>overflow: TextOverflow.ellipsis,</code> | بيحدد قيمة الوسيط المسمّى overflow للعنصر المفتوح. |
| 51 | <code>style: const TextStyle(fontWeight: FontWeight.w700),</code> | بيضبط خاصية style للعنصر الحالي. |
| 52 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 53 | <code>const SizedBox(height: 3),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 54 | <code>Text(</code> | بيستدعي Text بالوسائط اللي بعده. |
| 55 | <code>game.ratingLabel ?? '',</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 56 | <code>maxLines: 1,</code> | بيحدد قيمة الوسيط المسمّى maxLines للعنصر المفتوح. |
| 57 | <code>overflow: TextOverflow.ellipsis,</code> | بيحدد قيمة الوسيط المسمّى overflow للعنصر المفتوح. |
| 58 | <code>style: TextStyle(</code> | بيضبط خاصية style للعنصر الحالي. |
| 59 | <code>color: Theme.of(context).colorScheme.onSurfaceVariant,</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 60 | <code>fontSize: 12,</code> | بيحدد قيمة الوسيط المسمّى fontSize للعنصر المفتوح. |
| 61 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 62 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 63 | <code>const SizedBox(height: 4),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 64 | <code>GamePrices(game: game),</code> | بيستدعي GamePrices بالوسائط اللي بعده. |
| 65 | <code>const SizedBox(height: 5),</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 66 | <code>AddToCartButton(game: game, compact: true),</code> | بيستدعي AddToCartButton بالوسائط اللي بعده. |
| 67 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 68 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 69 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 70 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 71 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 72 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 73 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 74 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 75 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 76 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 77 | <code>class GameThumbnail extends StatelessWidget {</code> | بداية تعريف GameThumbnail، Widget بتترسم حسب المدخلات والحالة اللي بتقراها. |
| 78 | <code>const GameThumbnail({super.key, required this.game});</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 79 | <code>final Game game;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 80 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 81 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 82 | <code>Widget build(BuildContext context) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 83 | <code>final placeholder = ColoredBox(</code> | بيحمّل صورة اللعبة من النت وبيستخدم البديل لحد ما تظهر أو عند الفشل. |
| 84 | <code>color: Theme.of(context).colorScheme.primaryContainer,</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 85 | <code>child: Center(</code> | بيضبط خاصية child للعنصر الحالي. |
| 86 | <code>child: Image.asset(</code> | بيحمّل لوجو GameZone المحلي من الـ assets المسجلة في pubspec.yaml. |
| 87 | <code>AppTheme.logoAsset,</code> | بيحمّل لوجو GameZone المحلي من الـ assets المسجلة في pubspec.yaml. |
| 88 | <code>width: 40,</code> | بيضبط خاصية width للعنصر الحالي. |
| 89 | <code>height: 40,</code> | بيضبط خاصية height للعنصر الحالي. |
| 90 | <code>excludeFromSemantics: true,</code> | بيحدد قيمة الوسيط المسمّى excludeFromSemantics للعنصر المفتوح. |
| 91 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 92 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 93 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 94 | <code>final url = game.thumbnail;</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 95 | <code>if (url == null) return placeholder;</code> | بيحمّل صورة اللعبة من النت وبيستخدم البديل لحد ما تظهر أو عند الفشل. |
| 96 | <code>return Image.network(</code> | بيحمّل صورة اللعبة من النت وبيستخدم البديل لحد ما تظهر أو عند الفشل. |
| 97 | <code>url,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 98 | <code>fit: BoxFit.cover,</code> | بيحدد قيمة الوسيط المسمّى fit للعنصر المفتوح. |
| 99 | <code>errorBuilder: (_, _, _) =&gt; placeholder,</code> | لو المسار أو الصورة فشلوا بيبني واجهة بديلة. |
| 100 | <code>frameBuilder: (_, child, frame, loaded) =&gt;</code> | بيحمّل صورة اللعبة من النت وبيستخدم البديل لحد ما تظهر أو عند الفشل. |
| 101 | <code>loaded &#124;&#124; frame != null ? child : placeholder,</code> | بيحمّل صورة اللعبة من النت وبيستخدم البديل لحد ما تظهر أو عند الفشل. |
| 102 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 103 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 104 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 105 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 106 | <code>class DealThumbnail extends StatelessWidget {</code> | بداية تعريف DealThumbnail، Widget بتترسم حسب المدخلات والحالة اللي بتقراها. |
| 107 | <code>const DealThumbnail({super.key, required this.game});</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 108 | <code>final Game game;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 109 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 110 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 111 | <code>Widget build(BuildContext context) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 112 | <code>return ClipRRect(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 113 | <code>borderRadius: BorderRadius.circular(10),</code> | بيحدد قيمة الوسيط المسمّى borderRadius للعنصر المفتوح. |
| 114 | <code>child: SizedBox(width: 68, height: 48, child: GameThumbnail(game: game)),</code> | بيضبط خاصية child للعنصر الحالي. |
| 115 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 116 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 117 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 118 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 119 | <code>class DiscountBadge extends StatelessWidget {</code> | بداية تعريف DiscountBadge، Widget بتترسم حسب المدخلات والحالة اللي بتقراها. |
| 120 | <code>const DiscountBadge({super.key, required this.label});</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 121 | <code>final String label;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 122 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 123 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 124 | <code>Widget build(BuildContext context) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 125 | <code>return Container(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 126 | <code>decoration: BoxDecoration(</code> | بيحدد قيمة الوسيط المسمّى decoration للعنصر المفتوح. |
| 127 | <code>color: AppTheme.green,</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 128 | <code>borderRadius: BorderRadius.circular(7),</code> | بيحدد قيمة الوسيط المسمّى borderRadius للعنصر المفتوح. |
| 129 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 130 | <code>padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 131 | <code>child: Text(</code> | بيضبط خاصية child للعنصر الحالي. |
| 132 | <code>label,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 133 | <code>style: const TextStyle(</code> | بيضبط خاصية style للعنصر الحالي. |
| 134 | <code>color: AppTheme.discountForeground,</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 135 | <code>fontSize: 12,</code> | بيحدد قيمة الوسيط المسمّى fontSize للعنصر المفتوح. |
| 136 | <code>fontWeight: FontWeight.w800,</code> | بيحدد قيمة الوسيط المسمّى fontWeight للعنصر المفتوح. |
| 137 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 138 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 139 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 140 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 141 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 142 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 143 | <code>class GamePrices extends StatelessWidget {</code> | بداية تعريف GamePrices، Widget بتترسم حسب المدخلات والحالة اللي بتقراها. |
| 144 | <code>const GamePrices({super.key, required this.game});</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 145 | <code>final Game game;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 146 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 147 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 148 | <code>Widget build(BuildContext context) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 149 | <code>return Wrap(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 150 | <code>spacing: 7,</code> | بيحدد قيمة الوسيط المسمّى spacing للعنصر المفتوح. |
| 151 | <code>runSpacing: 2,</code> | بيحدد قيمة الوسيط المسمّى runSpacing للعنصر المفتوح. |
| 152 | <code>crossAxisAlignment: WrapCrossAlignment.center,</code> | بيحدد قيمة الوسيط المسمّى crossAxisAlignment للعنصر المفتوح. |
| 153 | <code>children: [</code> | بيضبط خاصية children للعنصر الحالي. |
| 154 | <code>Text(</code> | بيستدعي Text بالوسائط اللي بعده. |
| 155 | <code>game.saleLabel,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 156 | <code>style: const TextStyle(fontWeight: FontWeight.w800),</code> | بيضبط خاصية style للعنصر الحالي. |
| 157 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 158 | <code>Text(</code> | بيستدعي Text بالوسائط اللي بعده. |
| 159 | <code>game.normalLabel,</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 160 | <code>style: TextStyle(</code> | بيضبط خاصية style للعنصر الحالي. |
| 161 | <code>color: Theme.of(context).colorScheme.onSurfaceVariant,</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 162 | <code>fontSize: 12,</code> | بيحدد قيمة الوسيط المسمّى fontSize للعنصر المفتوح. |
| 163 | <code>decoration: game.normalPrice != game.salePrice</code> | بيحدد قيمة الوسيط المسمّى decoration للعنصر المفتوح. |
| 164 | <code>? TextDecoration.lineThrough</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 165 | <code>: null,</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 166 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 167 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 168 | <code>],</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 169 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 170 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 171 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 172 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 173 | <code>class FavoriteButton extends StatelessWidget {</code> | بداية تعريف FavoriteButton، Widget بتترسم حسب المدخلات والحالة اللي بتقراها. |
| 174 | <code>const FavoriteButton({super.key, required this.game});</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 175 | <code>final Game game;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 176 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 177 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 178 | <code>Widget build(BuildContext context) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 179 | <code>final selected = context.watch&lt;FavoritesProvider&gt;().contains(game.id);</code> | بيقرأ الحالة ويعمل اشتراك للتغييرات عشان الواجهة تتحدّث. |
| 180 | <code>final colors = Theme.of(context).colorScheme;</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 181 | <code>return IconButton.filledTonal(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 182 | <code>tooltip: selected ? 'Remove from favorites' : 'Add to favorites',</code> | بيضبط خاصية tooltip للعنصر الحالي. |
| 183 | <code>style: IconButton.styleFrom(backgroundColor: colors.surface),</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 184 | <code>icon: Icon(selected ? Icons.favorite : Icons.favorite_border, size: 20),</code> | بيضبط خاصية icon للعنصر الحالي. |
| 185 | <code>color: colors.primary,</code> | بياخد لون أو ستايل من الثيم أو يركّب نسخة مناسبة للعنصر. |
| 186 | <code>onPressed: () async {</code> | بيعرف أو يستنى عملية غير متزامنة من غير ما يوقف رسم الواجهة. |
| 187 | <code>try {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 188 | <code>await context.read&lt;FavoritesProvider&gt;().toggle(game);</code> | بيقرأ الـ Provider من غير اشتراك، عشان ينفّذ عملية أو يهيّأ قيمة. |
| 189 | <code>} catch (_) {</code> | ده جزء من معالجة الاستثناءات، أو إرسال الخطأ، أو إنهاء حالة الانتظار. |
| 190 | <code>if (!context.mounted) return;</code> | يتأكد إن الواجهة لسه مركبة قبل لمس سياقها أو حالتها. |
| 191 | <code>ScaffoldMessenger.of(context).showSnackBar(</code> | بيستدعي ScaffoldMessenger.of بالوسائط اللي بعده. |
| 192 | <code>const SnackBar(</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 193 | <code>content: Text('Could not save favorites to this device.'),</code> | بيحدد قيمة الوسيط المسمّى content للعنصر المفتوح. |
| 194 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 195 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 196 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 197 | <code>},</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 198 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 199 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 200 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 201 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 202 | <code>class AddToCartButton extends StatelessWidget {</code> | بداية تعريف AddToCartButton، Widget بتترسم حسب المدخلات والحالة اللي بتقراها. |
| 203 | <code>const AddToCartButton({super.key, required this.game, this.compact = false});</code> | ده constructor بقيم ممكن تبقى ثابتة، وبيمرر key لأب الـ widget لو موجود. |
| 204 | <code>final Game game;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 205 | <code>final bool compact;</code> | بيعرف قيمة محددة النوع بتتعيّن مرة واحدة. |
| 206 |  | مسافة بتنظم الكود وبتفصل الأجزاء. |
| 207 | <code>Future&lt;void&gt; _addToCart(BuildContext context) async {</code> | دالة الزر اللي بتضيف اللعبة للسلة وتتعامل مع فشل الحفظ. |
| 208 | <code>try {</code> | بيكمل الشرط أو قيمة العنصر اللي اتحدد في السطور اللي فوق. |
| 209 | <code>await context.read&lt;CartProvider&gt;().add(game);</code> | بتطلب الإضافة من CartProvider وتستنى حفظها. |
| 210 | <code>} catch (_) {</code> | بيكمل الشرط أو قيمة العنصر اللي اتحدد في السطور اللي فوق. |
| 211 | <code>if (!context.mounted) return;</code> | بيتأكد إن الزر لسه على الشاشة قبل عرض رسالة الخطأ. |
| 212 | <code>ScaffoldMessenger.of(context).showSnackBar(</code> | بيكمل الشرط أو قيمة العنصر اللي اتحدد في السطور اللي فوق. |
| 213 | <code>const SnackBar(</code> | بيكمل الشرط أو قيمة العنصر اللي اتحدد في السطور اللي فوق. |
| 214 | <code>content: Text('Could not save the cart to this device.'),</code> | بيعرض رسالة للمستخدم لو حفظ السلة ماكملش. |
| 215 | <code>),</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 216 | <code>);</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 217 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 218 | <code>}</code> | بيقفل الجزء اللي بدأ في السطور اللي فوق. |
| 219 |  | سطر فاضي للتنظيم. |
| 220 | <code>@override</code> | الدالة اللي تحت بتنفّذ أو بتستبدل تعريف موروث. |
| 221 | <code>Widget build(BuildContext context) {</code> | جزء مكمل من التعبير أو تعريف العنصر اللي بدأ في السطر اللي فوق. |
| 222 | <code>final inCart = context.watch&lt;CartProvider&gt;().contains(game.id);</code> | بيقرأ الحالة ويعمل اشتراك للتغييرات عشان الواجهة تتحدّث. |
| 223 | <code>return SizedBox(</code> | بيرجع القيمة أو الـ widget الناتجة من التعبير الحالي. |
| 224 | <code>width: double.infinity,</code> | بيضبط خاصية width للعنصر الحالي. |
| 225 | <code>child: ElevatedButton(</code> | بيضبط خاصية child للعنصر الحالي. |
| 226 | <code>style: compact</code> | بيضبط خاصية style للعنصر الحالي. |
| 227 | <code>? ElevatedButton.styleFrom(</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 228 | <code>minimumSize: const Size(0, 36),</code> | بيحدد قيمة الوسيط المسمّى minimumSize للعنصر المفتوح. |
| 229 | <code>padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),</code> | بيضبط خاصية padding للعنصر الحالي. |
| 230 | <code>textStyle: const TextStyle(</code> | بيحدد قيمة الوسيط المسمّى textStyle للعنصر المفتوح. |
| 231 | <code>fontSize: 12,</code> | بيحدد قيمة الوسيط المسمّى fontSize للعنصر المفتوح. |
| 232 | <code>fontWeight: FontWeight.w700,</code> | بيحدد قيمة الوسيط المسمّى fontWeight للعنصر المفتوح. |
| 233 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 234 | <code>)</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 235 | <code>: null,</code> | بيختار الفرع اللي يتنفذ حسب الشرط أو القيمة. |
| 236 | <code>onPressed: inCart ? null : () =&gt; _addToCart(context),</code> | بيقفل الزر لو اللعبة موجودة بالفعل، ويشغّل الإضافة لو مش موجودة. |
| 237 | <code>child: Text(</code> | بيضبط خاصية child للعنصر الحالي. |
| 238 | <code>inCart ? 'In cart' : 'Add to cart',</code> | بيمرر القيمة دي ضمن الوسائط أو القائمة الحالية. |
| 239 | <code>textAlign: TextAlign.center,</code> | بيحدد قيمة الوسيط المسمّى textAlign للعنصر المفتوح. |
| 240 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 241 | <code>),</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 242 | <code>);</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 243 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |
| 244 | <code>}</code> | بيكمل أو يقفل البلوك أو الوسائط أو القائمة المفتوحة فوق. |

</details>

<!-- End of source annotations -->
