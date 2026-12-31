# 기존 알약 정보 앱 화면·기능·저장 데이터

2026-12-31 기준. 원본 경로 `../old_app`을 참고했다. 아래 경로는 해당 앱의 `lib/` 기준이다. 소스에서 확인한 동작을 정리했으며 앱 실행, 실데이터 열람, 서버 내부 저장 방식 확인은 하지 않았다. 현재 프로젝트에는 `specs/`가 없어 요구사항과의 일치 여부는 검증하지 못했다. 상세 동기화 분석은 [data-sync.md](data-sync.md)를 참고한다.

## 화면에서 할 수 있는 일

`main.dart`에서 알림과 첫 실행 상태를 처리하고 `SplashView`를 연다. 버전 확인과 업데이트 안내 후 `MainView`로 진입한다. 메인 탭 순서는 홈 → 내 약 → 기록 → 프로필이다. 비회원도 홈을 탐색할 수 있고 내 약과 기록 탭에서는 로그인 안내를 본다.

| 진입 경로와 화면 | 주요 동작 | 읽거나 변경하는 데이터 |
|---|---|---|
| 로그인 안내 → LoginView | 일반 로그인, iOS Apple 로그인, 신규 Apple 사용자 분기 | 인증 상태, 사용자 정보, 로그인 후 동기화 |
| SignupView / OAuthSignupView → WelcomeView | 일반 가입 또는 소셜 가입 추가 정보 입력, 약관 확인, 가입 완료 안내 | 서버 약관과 가입 정보 |
| HomeView → MedicineSearchDelegate | 약 검색, 최근 검색어 재사용 및 삭제 | 서버 검색 결과, 기기 검색 이력 |
| 홈 → MedicineListView → MedicineDetailView | 카테고리별 목록 또는 검색 결과에서 상세 진입. 기본정보·복용법·주의사항 조회 | 제품 식별자 `itemSeq`로 상세 조회 및 등록 여부 확인 |
| 약 상세 → DosageMethodBottomSheet | 기록만 하거나 목표 횟수를 정해 내 약에 등록 | 약 정보와 목표 횟수 |
| 홈 → PharmacyMapView | 위치 권한 및 현재 위치 확인, 근처 약국을 지도에 표시 | 좌표로 주변 약국 조회. 위치 이력 테이블은 없음 |
| MyMedicineView → AddMedicineView | 복용 중인 약 조회, 검색 등록 또는 직접 입력, 사진 선택·자르기, 당겨서 전체 갱신 | 개인 약 목록, 직접 등록한 설명과 이미지 |
| 내 약 → MyMedicineDetailView | 직접 등록 정보·이미지 수정, 복용 종료 또는 삭제, 주간 통계와 날짜별 기록 확인 | 약 상태·진행 횟수·최근 복용 시각, 약별 기록 |
| 내 약 목록·상세 → MedicationConfirmModal / 날짜별 기록 → MedicationEditModal | 복용 확인, 기분 점수와 부작용 메모 기록, 이력 수정·삭제 | 복용 로그와 약별 진행 상태 |
| 내 약 → MedicineReminderView | 시간·라벨·반복 요일 지정, 수정·삭제·켜기·끄기 | 기기 알림 설정과 운영체제 예약. 알림 탭 시 내 약 탭 선택 요청 |
| RecordsView → AllMedicationLogsView | 여러 약의 복용 기록을 모아 조회 | 로컬 로그와 약 정보 결합 |
| 기록 → EndedMedicationsView | 종료한 약의 이력 조회·새로고침 | 로컬 종료 목록과 서버 이력 결합 |
| ProfileView 및 편집 창 | 사진·닉네임·신체 정보·병력 관리, BMI 표시, 비밀번호 변경, 알림 설정, 로그아웃·탈퇴 | 서버 계정 정보, 기기 사용자 정보, 알림 예약 |
| 홈 → SettingsView | 다크 모드 전환, 지원·앱 정보 진입 | 기기 테마 설정 |
| HelpSupportView → InquiryFormView | 도움말 확인 및 문의 제출 | 제목·내용을 서버에 전송 |
| AppInfoView | 앱 소개·버전·법적 정보·오픈소스 라이선스 확인 | 앱 정보 및 약관 |

화면 근거는 `features/{auth,home,medicine,record,profile,setting}/screens/`와 각 기능의 Provider다. `BannerDetailView`와 배너 조회 API는 있으나 상세 화면 호출부를 찾지 못해 홈에서 진입 가능한 기능으로 집계하지 않았다.

## 기기에 남는 데이터

### Drift와 SQLite

`database/app_database.dart`에서 앱 문서 디렉터리의 `db.sqlite`를 연다. 스키마 버전은 11이다. 개인 약 한 건에 복용 로그와 알림이 각각 여러 건 연결된다.

| 테이블 | 보관 항목 |
|---|---|
| LocalMedicines | 제품 번호, 이름, 이미지 참조, 약 유형, 목표·현재 횟수, 상태, 마지막 복용 시각. 효능·사용법·경고·주의사항·상호작용·부작용·보관법도 저장 |
| LocalMedicationLogs | 약 참조 `medicineSyncId`, 복용 시각 `takenAt`, 기분 점수 `moodScore`, 선택 메모 `sideEffectNote` |
| LocalMedicineReminders | 약 참조 `medicineSyncId`, 시·분, 선택 라벨, 활성 여부, 반복 요일 문자열. 기본값은 매일을 뜻하는 `1,2,3,4,5,6,7` |

- 세 테이블의 `id`는 로컬 자동 증가 기본 키다. 약과 로그는 고유 UUID `syncId`, 선택적 서버 식별자 `serverId`, 변경 시각 `lastUpdatedAt`, 동기화 여부 `isSynced`, 삭제 표시 `isDeleted`를 별도로 가진다.
- 로그와 알림의 `medicineSyncId`는 약의 `syncId`를 참조한다. DB를 열 때 외래 키를 활성화하며 약 행을 물리 삭제하면 연결된 로그와 알림 행도 삭제된다.
- 약 유형은 `prescription`과 `supplement`다. 등록·전송 시에는 목표 횟수 유무를, 서버 수신 시에는 `itemSeq` 유무를 기준으로 유형을 결정한다. 상태는 `active`, `archived`, `completed`다.

### DB 외 저장소

| 저장 위치 | 내용과 수명 | 구현 근거 |
|---|---|---|
| FlutterSecureStorage | 로그인 인증 정보와 직렬화한 사용자 정보. 계정 식별자, 닉네임, 연락처, 생년월일, 성별, 키·체중, 사진 URL, 병력, 알림 선호 포함. 첫 실행 처리 시 보안 저장소 초기화 | `core/storage/secure_storage_service.dart`, `data/models/user_model.dart`, `main.dart` |
| 문서 폴더의 `.cookies/` | 네트워크 세션 쿠키 유지 | `core/network/dio_client.dart` |
| 문서 폴더의 `medicine_images/` | 직접 선택한 약 사진 복사본 및 내려받은 약 이미지. DB에는 이미지 참조 저장 | `features/record/repositories/medicine_record_repository.dart`, `shared/widgets/medicine_image.dart` |
| SharedPreferences | `first_run_completed` 첫 실행 처리 여부, `theme_mode` 밝은·어두운 모드 | `main.dart`, `core/theme/theme_view_model.dart` |
| SharedPreferences | `recent_searches_list` 검색어와 밀리초 시각을 세로줄로 구분. 중복 제거 후 최근 5개 유지 | `features/home/providers/main_view_model.dart` |
| SharedPreferences | `lastSyncTime` 증분 조회 기준 시각, `lastSyncCheckpoint` 마지막 완료 단계 | `features/record/repositories/medicine_record_repository.dart` |
| 운영체제 알림 | 활성 알림의 반복 예약. 전체 알림을 끄면 예약 취소, 다시 켜면 활성 항목 재등록 | `core/services/notification_service.dart`, `features/profile/screens/profile_view.dart` |

## 동기화와 삭제의 경계

1. 시작·로그인 시 동기화를 요청한다. 인증 정보가 없으면 중단한다. 내 약에서 당겨서 갱신하면 증분 기준 시각을 지운다.
2. `MedicineRecordRepository.fullSync()`는 삭제 대기 처리 → 미동기화 약 업로드 → 복용 로그 동기화 → 서버 변경분 수신 순으로 진행한다. 단계별 완료 지점을 저장해 재시도에 사용하고 성공하면 지운다. 알림 설정은 이 전송 대상에 포함되지 않는다.
3. `features/record/providers/my_medicine_view_model.dart`의 `archiveMedicine()`은 상태를 `completed`로 바꾸고 삭제 표시는 끈다. 복용 중 목록에서 사라져도 종료 이력에는 남는다. 삭제 표시가 켜진 항목은 서버 삭제 처리 대상이다.
4. `data/repositories/auth_repository.dart`의 로그아웃·탈퇴 정리 경로는 보안 저장소, 로컬 DB 데이터, 쿠키, 동기화 상태를 비우고 예약 알림을 취소한다. 미전송 기록도 로컬 초기화의 영향을 받는다. 이 경로에서 최근 검색어와 약 이미지 폴더를 일괄 삭제하는 처리는 확인되지 않았다. 공용 기기에서 계정을 바꿀 때 잔존 여부를 점검할 항목이다.

## API 목록

클라이언트에서 호출하는 상대 경로 28개 메서드 조합을 정리했다. 서버 명세의 전체 필수값·오류 코드·권한 정책은 별도 확인이 필요하다. 표의 요청 필드는 실제 전송하는 이름이며 GET은 쿼리, POST/PUT/PATCH는 별도 표시가 없으면 JSON이다. 응답은 클라이언트가 읽는 범위다. 공통 래퍼를 사용하는 API와 본문을 직접 읽는 API가 혼재한다.

### 인증·계정·약관

근거 파일 약칭 A = `lib/data/repositories/auth_repository.dart`, U = `lib/data/repositories/user_repository.dart`, N = `lib/core/network/dio_client.dart`.

| 메서드 | 경로 | 요청 | 응답 | 호출 화면·계기 | 근거 파일·메서드 |
|---|---|---|---|---|---|
| POST | /api/auth/login | userId, password | data: LoginResponse(인증 필드와 사용자 정보), 403 계정 잠금 처리 | LoginView | A.login |
| GET | /api/auth/check-userid | userId | success: bool | SignupView | A.checkUserId |
| GET | /api/auth/check-nickname | nickname | success: bool | SignupView, OAuthSignupView, 프로필 닉네임 편집 | A.checkNickname |
| POST | /api/auth/signup | userId, password, passwordConfirm, nickname, email?, phoneNumber?, termsAgreements [{termsId, agreed}] | 본문 미사용 | SignupView | A.signup |
| POST | /api/auth/oauth/login | provider=APPLE, authorizationCode | data: OAuthLoginResponse(isNewUser, registrationToken?, accessToken?, userId?, nickname?, email?) | LoginView | A.appleLogin |
| POST | /api/auth/oauth/register | registrationToken, nickname, termsAgreements | data: LoginResponse | OAuthSignupView | A.oauthRegister |
| POST | /api/auth/refresh | 쿠키 기반, 별도 본문 없음 | data.accessToken 또는 최상위 accessToken | 인증 갱신 및 요청 재시도 | N._performRefresh |
| POST | /api/auth/logout | 없음 | 본문 미사용 | ProfileView | A.logout |
| GET | /api/terms/active/all | 없음 | data: [{id,type,version,title,isRequired}] | SignupView, OAuthSignupView | A.fetchActiveTerms |
| GET | /user/me | 없음 | User 직접 반환 | 로그인 세션 확인, ProfileView 진입·갱신 | A.fetchUserProfile |
| PATCH | /user/me | 변경 필드(nickname, email, phoneNumber, birthDate, gender, height, weight, medicalHistory, isPushEnabled) | User 직접 반환 | ProfileView 및 profile_modals | U.updateProfile |
| PATCH | /user/me/password | currentPassword, newPassword | 본문 미사용 | 프로필 비밀번호 변경 | U.changePassword |
| PATCH | /user/me/image | multipart file | message | ProfileView 사진 변경 | U.updateProfileImage |
| DELETE | /user/me | 없음 | 본문 미사용 | ProfileView 탈퇴 | A.deleteAccount |

User 및 LoginResponse의 사용자 필드는 위 기기 저장소 항목과 `lib/data/models/user_model.dart`에 정의되어 있다.

### 홈·약 검색·약국·지원

| 메서드 | 경로 | 요청 | 응답 | 호출 화면·계기 | 근거 파일(lib/ 기준) |
|---|---|---|---|---|---|
| GET | /api/app-version/check | osType, buildNumber | success, data: needsUpdate, isForceUpdate, latestVersion?, latestBuildNumber?, updateTitle?, updateMessage?, storeUrl? | SplashView | data/repositories/app_version_repository.dart |
| GET | /api/banners/main | 없음 | 배열: id,title,content,detailTitle?,detailContent?,imageUrl,targetPage,targetId?,displayOrder,isActive,startDate,endDate | MainViewModel 초기화 | data/repositories/medicine_repository.dart |
| GET | /api/medicines | keyword,page,size,categoryId?(1~5) | totalCount, medicines 배열 | MedicineListView, MedicineSearchDelegate, AddMedicineView | data/repositories/medicine_repository.dart |
| GET | /api/medicines/{itemSeq} | 경로 변수 itemSeq | Medicine 직접 반환 | MedicineDetailView, AddMedicineView | data/repositories/medicine_repository.dart |
| GET | /api/pharmacies/nearby | x(경도),y(위도),radius(기본 1000),page(1),size(15) | success, data: totalCount,pageableCount,isEnd,pharmacies [{id,placeName,phone?,addressName,roadAddressName,x,y,distance,placeUrl}] | PharmacyMapView | data/repositories/medicine_repository.dart |
| POST | /api/inquiries | syncId,category,title,content | success, data: 정수 문의 ID | InquiryFormView | data/repositories/inquiry_repository.dart |

Medicine은 itemSeq,itemName,entpName,efcyQesitm,itemImage?,bizrno?,useMethodQesitm?,atpnWarnQesitm?,atpnQesitm?,intrcQesitm?,seQesitm?,depositMethodQesitm?,viewCount?를 읽는다(`data/models/medicine.dart`).

### 개인 약·복용 기록

근거 R = `lib/features/record/repositories/medicine_record_repository.dart`. 약 등록 및 수정은 multipart이며 공통 전송 필드는 syncId, medicineType, status, customName, isCustom, itemSeq?, totalSteps?, customEffect?, customUsage?, customDescription?, customImage?(로컬 파일)다.

| 메서드 | 경로 | 요청 | 응답 | 호출 화면·계기 | 근거 파일·메서드 |
|---|---|---|---|---|---|
| POST | /record/medicines | 약 공통 전송 필드 | 200/201, data.id 또는 data 자체 ID, updatedAt? | 약 상세 등록, AddMedicineView, 동기화 | R.uploadSingle |
| PUT | /record/medicines/{serverId} | 약 공통 필드. 직접 정보 수정은 syncId,medicineType,customName,customEffect?,customUsage?,customDescription?. 이미지 변경은 customImage 또는 deleteImage=true 추가 | 200/201 및 ID/updatedAt(일반 업로드), 직접 수정은 200 확인 | MyMedicineDetailView, 종료, 동기화 | R.uploadSingle, updateCustomInfo, updateMedicineImage |
| DELETE | /record/medicines/{serverId} | 없음 | 성공 시 로컬 삭제, 404 별도 처리 | MyMedicineDetailView 삭제, 동기화 | R._processPendingDeletions |
| GET | /record/medicines/sync | lastSyncTime? | data: [{medicine,logs}], timestamp? | 시작·로그인·내 약 갱신 | R._pullFromServer |
| POST | /record/medicine-logs | syncId,userMedicineId(정수),moodScore,sideEffectNote,takenAt | 200, data: 로그 ID | MedicationConfirmModal, 동기화 | R.syncLogs |
| PUT | /record/medicine-logs/{serverId} | moodScore,sideEffectNote | 200 확인 | MedicationEditModal | R.updateLog |
| DELETE | /record/medicine-logs/{serverId} | 없음 | 본문 미사용 | 날짜별 복용 로그 삭제 | R.deleteMedicationLog |
| GET | /record/medicines/history | 없음 | data: [{medicine: MyMedicine, logs: [{id,syncId,moodScore,sideEffectNote?,takenAt}]}] | EndedMedicationsView | R.fetchMedicineHistory |

sync 응답의 medicine은 id,syncId,itemSeq,name,imageUrl,totalSteps,currentStep,status,lastTakenAt,updatedAt,deletedAt 및 약 상세 필드를 읽는다. logs는 id,syncId,moodScore,sideEffectNote,takenAt,updatedAt,deletedAt를 읽는다. 이미지 다운로드는 응답 URL을 이용한 별도 HTTP 요청이다. 알림에는 별도 서버 API가 없다.

## 의존성 및 플랫폼 설정

`../old_app/pubspec.yaml`의 선언 버전 기준이며 실제 해석 버전은 pubspec.lock을 참고한다. Dart SDK 제약은 ^3.10.8이다.

| 역할 | 의존성 |
|---|---|
| Flutter SDK | flutter, flutter_localizations |
| 상태 관리 | provider ^6.1.5+1 |
| 네트워크 | dio ^5.9.1, dio_cookie_manager ^3.3.0, cookie_jar ^4.0.8, logger ^2.6.2 |
| 저장소·식별자 | shared_preferences ^2.2.2, flutter_secure_storage ^10.0.0, path_provider ^2.1.5, path ^1.9.1, uuid ^4.5.1 |
| SQLite | drift ^2.31.0, sqlite3_flutter_libs ^0.6.0+eol |
| 이미지·문서 UI | flutter_svg ^2.2.3, flutter_html ^3.0.0, flutter_markdown_plus ^1.0.7, cached_network_image ^3.4.1, image_picker ^1.2.1, image_cropper ^12.1.1 |
| 기본 UI·외부 연결 | cupertino_icons ^1.0.8, flutter_slidable ^3.1.1, url_launcher ^6.3.2 |
| 인증·지도 | sign_in_with_apple ^7.0.1, google_maps_flutter ^2.16.0, geolocator ^14.0.2 |
| 버전·시간·알림 | package_info_plus ^9.0.0, intl ^0.20.2, flutter_local_notifications ^19.0.0, timezone ^0.10.0 |
| 개발 | flutter_test(SDK), flutter_lints ^6.0.0, flutter_launcher_icons ^0.14.4, drift_dev ^2.16.0, build_runner ^2.4.8 |
| 강제 버전 | path_provider_foundation 2.4.1 (dependency_overrides) |

### Android

근거는 `android/app/src/main/AndroidManifest.xml` 및 debug/profile의 AndroidManifest.xml이다.

| 권한·설정 | 사용 목적 |
|---|---|
| ACCESS_FINE_LOCATION, ACCESS_COARSE_LOCATION | 현재 위치 기반 약국 지도. Geolocator 권한 요청 |
| RECEIVE_BOOT_COMPLETED | 재부팅 이벤트 수신 권한 선언. main Manifest에 알림 재예약 receiver 선언은 확인되지 않음 |
| SCHEDULE_EXACT_ALARM | 정확 알람 권한 선언. 실제 예약 코드는 inexactAllowWhileIdle 사용 |
| POST_NOTIFICATIONS | Android 알림 런타임 권한 요청 |
| INTERNET | debug/profile에 직접 선언. main에는 직접 선언 없음. 릴리스 병합 Manifest 확인 필요 |
| queries: PROCESS_TEXT, SENDTO(mailto) | 텍스트 처리 및 이메일 앱 조회 |

카메라·사진 라이브러리 권한은 main Manifest에 직접 선언되어 있지 않다. 이미지 선택 플러그인의 실제 병합 설정 및 OS별 동작 확인이 필요하다.

### iOS

근거는 `ios/Runner/Info.plist`, `ios/Runner/Runner.entitlements`, `lib/core/services/notification_service.dart`다.

| 권한·설정 | 사용 목적 |
|---|---|
| NSLocationWhenInUseUsageDescription | 앱 사용 중 현재 위치 |
| NSPhotoLibraryUsageDescription | 약·프로필 이미지 선택 |
| NSCameraUsageDescription | 카메라 사진 |
| com.apple.developer.applesignin | Apple 로그인 entitlement |
| 알림 alert/badge/sound | 초기화 및 권한 요청 메서드에서 운영체제 알림 권한 요청 |

## 기능 의존관계와 권장 구현 순서

| 순서 | 구현 범위 | 선행 단계 및 완료 기준 |
|---|---|---|
| 1 | 공통 모델·테마·라우팅·Provider DI, Dio 및 보안 저장소, Drift 스키마 | 앱 진입 및 공통 저장소·네트워크 초기화 |
| 2 | Splash 버전 확인, 홈·메인 탭, 비회원 진입 | 1. 버전 상태와 로그인 여부에 따른 화면 표시 |
| 3 | 로그인·회원가입·약관·Apple 로그인·토큰 갱신·계정 정리 | 1~2. 로그인부터 세션 만료·로그아웃까지 검증 |
| 4 | 약 검색·카테고리·상세·최근 검색 및 배너 | 1~2. 비회원 탐색과 itemSeq 기반 상세 조회 |
| 5 | 내 약 등록·이미지 저장·상태 변경 및 약 동기화 | 3~4. 직접 등록/검색 등록, syncId 및 serverId 매핑, 오프라인 저장 |
| 6 | 복용 로그 생성·수정·삭제, 목표 진행, 증분 Pull 및 충돌 처리 | 5. 부모 약 ID 확보 후 로그 동기화, 재시도·삭제 검증 |
| 7 | 알림 예약·반복 요일·알림 탭 전환 | 3,5~6. 약 상태·계정 정리와 알림 취소 연동 |
| 8 | 전체 기록·종료 이력·주간 통계 | 5~6. 동기화된 로컬 및 서버 이력 조회 |
| 9 | 프로필 상세 편집·BMI·알림 선호·문의·앱 정보 | 3,7. 사용자 정보 갱신과 기기 예약 연동 |
| 병행 가능 | 약국 지도 및 위치 권한 | 1~2. 약 등록·인증과 독립적으로 구현 가능 |

동기화 관련 단계는 [data-sync.md](data-sync.md)의 확인 사항을 요구사항으로 확정한 후 구현한다. 이 순서는 기존 호출 관계를 바탕으로 제안한 계획이다.
