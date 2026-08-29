# Kế hoạch sản phẩm TCal

## Định hướng sản phẩm

TCal là ứng dụng lịch cá nhân ưu tiên Android dành cho người dùng Việt Nam. Ứng dụng hiển thị đồng thời ngày dương lịch và âm lịch Việt Nam, cho phép tạo sự kiện, ngày kỷ niệm và lời nhắc theo một trong hai loại lịch.

Ứng dụng được xây dựng bằng Flutter với Material 3 để dùng chung mã nguồn cho iOS, web và máy tính để bàn trong tương lai. Ứng dụng hoạt động offline-first; không cần tài khoản hoặc mạng để xem lịch, tạo sự kiện và nhận lời nhắc.

## Mục tiêu MVP

- Hiển thị ngày dương và âm trong các chế độ xem lịch tháng, tuần, ngày và agenda.
- Tạo, chỉnh sửa và xóa sự kiện với tiêu đề, thời gian, ghi chú, màu sắc và một hoặc nhiều lời nhắc.
- Hỗ trợ sự kiện dương lịch diễn ra một lần hoặc lặp lại.
- Hỗ trợ sự kiện âm lịch diễn ra một lần hoặc lặp lại hằng năm, kèm quy tắc rõ ràng cho tháng nhuận âm lịch.
- Gửi thông báo cục bộ trên Android ngay cả khi ứng dụng đã đóng hoặc thiết bị khởi động lại.
- Cung cấp danh sách sự kiện sắp tới, tìm kiếm và bộ lọc.
- Có unit test cho toàn bộ logic nghiệp vụ quan trọng trước khi hoàn thành MVP.

## Quy tắc sản phẩm cốt lõi

- Mỗi sự kiện phải ghi rõ được lặp theo dương lịch hay âm lịch. Sự kiện âm lịch không được chỉ lưu bằng ngày dương lịch đã quy đổi tại thời điểm hiện tại.
- Event chỉ lưu **ngày gốc** phù hợp với `calendarType`: event dương chỉ có `solarDate`, event âm chỉ có `lunarDate`. Ngày còn lại là dữ liệu dẫn xuất để hiển thị/tra cứu, không lưu vào Event như nguồn dữ liệu gốc.
- Phép tính âm lịch mặc định dùng quy ước Việt Nam và múi giờ `Asia/Ho_Chi_Minh`; đây là một phần của quy tắc tính, không chỉ là múi giờ hiển thị. Không dùng engine lịch Trung Quốc làm nguồn kết quả cho lịch Việt Nam.
- Với sự kiện âm lịch lặp lại vào tháng nhuận, người dùng chọn: chỉ tháng thường, chỉ tháng nhuận hoặc cả hai.
- `lunarLeapMonthPolicy` chỉ có nghĩa khi `calendarType = lunar` và recurrence là `yearly`; với event dương lịch hoặc event không lặp, giá trị này bị bỏ qua và không ảnh hưởng occurrence.
- Với `lunarLeapMonthPolicy = both`, năm có tháng nhuận sinh occurrence cho cả tháng thường và tháng nhuận. Hai occurrence quy đổi thành hai ngày dương khác nhau, nên có `originalOccurrenceCivilDateKey` khác nhau và không xung đột unique constraint override.
- Phạm vi recurrence MVP được giới hạn rõ: sự kiện âm lịch chỉ `none | yearly`; sự kiện dương lịch hỗ trợ `none | yearly | monthly | weekly`. Không có `custom` trong MVP.
- Với sự kiện âm lịch `yearly`, `interval` bị cố định là `1` (mỗi năm âm lịch). `interval > 1` cho lịch âm không thuộc MVP; chỉ bổ sung khi có specification riêng về năm neo và tháng nhuận.
- `monthly` là cùng ngày trong mỗi **tháng dương lịch**, không phải lặp sau một số ngày. Nếu ngày 29/30/31 không tồn tại ở tháng đích, bỏ occurrence tháng đó; không tự dời sang ngày khác.
- Occurrence bị engine bỏ vì ngày không tồn tại ở tháng/năm đích (ví dụ monthly ngày 31 hoặc ngày âm 30 không hợp lệ) **không tạo** `EventOccurrenceOverride`, không hiện như user đã skip và không được tính vào `afterCount`. Resolver tiếp tục duyệt để tìm occurrence hợp lệ kế tiếp: `nextOccurrenceAtUtcMillis`/`nextOccurrenceCivilDateKey` nhảy qua tháng/năm bị bỏ, không dừng chuỗi. Đây là engine omission, khác với `skip` do người dùng chủ động tạo.
- `weekly` là lặp theo một hoặc nhiều thứ trong tuần dương lịch, có thể đặt chu kỳ `intervalWeeks`.
- Recurrence có thể kết thúc theo không thời hạn, ngày kết thúc hoặc số occurrence. `afterCount` đếm các occurrence hợp lệ của quy tắc gốc trước khi áp dụng override/skip.
- `afterCount` **không kéo dài chuỗi khi người dùng skip occurrence**: ví dụ recurrence có `afterCount = 10` vẫn kết thúc sau occurrence gốc thứ 10 dù 3 occurrence trong số đó bị skip. Đây là semantics chủ ý, tương thích tư duy iCalendar phổ biến; UI diễn đạt là “Kết thúc sau 10 lần theo lịch”, không phải “sau 10 lời nhắc đã hiển thị”.
- Sự kiện cả ngày là một **ngày địa phương**, không được đổi thành UTC timestamp rồi gây lệch ngày. Sự kiện có giờ phải lưu cả giờ địa phương và `timeZoneId`, với quy ước đổi múi giờ được xác định rõ.
- Sự kiện lặp lại phải hỗ trợ ngoại lệ: bỏ một lần xảy ra hoặc dời/chỉnh riêng một lần xảy ra. Không được giả định một cờ `recurrence` là đủ cho mọi tình huống.
- MVP chỉnh sửa/xóa từ một occurrence lặp lại chỉ có hai phạm vi rõ ràng: **“Chỉ lần này”** (tạo `EventOccurrenceOverride` với `replace` hoặc `skip`) và **“Toàn bộ chuỗi”** (chỉnh Event gốc). Không hỗ trợ “Lần này và các lần sau” trong MVP; tính năng đó cần split series thành Event mới, quy tắc chuyển override và specification riêng.
- Xóa “Chỉ lần này” luôn đặt override `skip`. Nếu occurrence đã có override `replace`, thao tác này thay `replace` bằng `skip` trong cùng transaction: replacement bị hủy và occurrence gốc bị bỏ hoàn toàn.
- Khi xóa “Toàn bộ chuỗi”, soft-delete Event và toàn bộ `EventOccurrenceOverride` còn hiệu lực của nó trong cùng transaction, rồi chạy notification reconcile. Đây là xóa toàn bộ chuỗi, không chỉ occurrence người dùng đang mở.
- Cache occurrence không phải nguồn dữ liệu gốc và tách theo loại event: `nextOccurrenceAtUtcMillis` là số nguyên epoch milliseconds UTC của **thời điểm bắt đầu** cho event có giờ; `nextOccurrenceCivilDateKey` là **`int` 8 chữ số theo decimal `YYYYMMDD`** (ví dụ `20241231`) của ngày dương đã quy đổi cho event cả ngày. Không dùng UTC midnight để biểu diễn/sắp xếp ngày cả ngày; UI/log format key qua helper, không lưu chuỗi ngày.
- Encode/decode/format `CivilDateKey` là API của `calendar_core` (data layer chỉ chuyển đổi kiểu khi lưu/đọc Drift). Widget không được tự ghép, parse hoặc format số `YYYYMMDD`.
- Phạm vi ngày MVP của `calendar_core` và toàn bộ UI lịch là **1900-01-01 đến 2100-12-31** theo `Asia/Ho_Chi_Minh`. Tạo/chỉnh event hoặc điều hướng lịch ngoài phạm vi bị validation từ chối với thông báo rõ; resolver không tự đoán kết quả ngoài phạm vi này.
- `calendarRulesVersion` chỉ tăng khi thay đổi có thể làm kết quả chuyển đổi/occurrence khác đi (sửa logic thiên văn, quy tắc lịch, fixture/reference data), do maintainer tăng cùng changelog và review. Khi version tăng, cache UI được lazy-recompute; các cache occurrence/index của Event được global re-index qua reconcile outbox trước release hoặc ngay lần app chạy kế tiếp, không thay đổi dữ liệu gốc Event. Re-index hàng loạt tuân theo nguyên tắc hiệu năng: chạy isolate, không chặn UI.
- Mỗi bản ghi có UUID, `createdAt`, `updatedAt`, `deletedAt`; các giá trị tính toán có `calendarRulesVersion` để có thể tái tạo sau khi thay đổi quy tắc hay dữ liệu tham chiếu.
- Nguồn runtime là `calendar_core` của TCal; không gọi API lịch bên thứ ba và không đóng gói bảng lịch không rõ quyền sử dụng. Fixture chỉ là oracle kiểm thử versioned, không phải nguồn dữ liệu gốc của Event.
- Trước khi bắt đầu bước 2 phải hoàn tất hồ sơ nguồn dữ liệu: commit/tag bất biến, bản LICENSE/NOTICE, hash fixture, phạm vi năm và kết quả rà soát provenance. Không dùng source GPL, nguồn chỉ dùng cá nhân/phi thương mại, hoặc source không chứng minh được quyền phân phối thương mại.
- Trước khi phát hành, ngày tháng phải được đối chiếu với bảng lịch Việt Nam có thẩm quyền và quyền sử dụng/phê duyệt bằng văn bản; không phát hành chỉ dựa vào repo cộng đồng. Việc đối chiếu bao phủ ít nhất 20 năm, gồm các năm có khác biệt Việt Nam–Trung Quốc.

## Kiến trúc

- **Ứng dụng:** Flutter với Material 3, tối ưu trước hết cho Android.
- **`calendar_core`:** package Dart thuần, không phụ thuộc Flutter, SQLite hay platform. Chịu trách nhiệm cho `CivilDate`, `LunarDate`, chuyển đổi âm/dương, Can–Chi nếu cần, validation, recurrence và tính lần xảy ra kế tiếp.
- **Projection hiển thị:** domain/UI gọi `calendar_core` để quy đổi ngày gốc của Event hoặc occurrence sang ngày còn lại. Calendar grid cache phép đổi lịch theo `CivilDate + calendarRulesVersion`; cache này chỉ là dữ liệu dẫn xuất, bị hủy/tính lại khi ngày hiển thị hoặc `calendarRulesVersion` thay đổi.
- **Miền nghiệp vụ:** use case và model sự kiện độc lập với UI; `LunarOccurrenceResolver` là engine riêng cho recurrence âm lịch, không ép recurrence âm lịch vào RRULE Gregorian.
- **Dữ liệu:** SQLite qua Drift, có tầng repository. Schema và migration được đặt trong data layer; UI không truy vấn database trực tiếp.
- **Nền tảng:** notification scheduler, receiver khi boot/timezone/date/time thay đổi và permission Android được cô lập sau interface để có thể test giả lập.
- **Đồng bộ tương lai:** repository không để lộ chi tiết Drift. Backup/restore TCal dùng format nội bộ có version schema; import/export ICS chỉ là ranh giới tích hợp bên ngoài và chỉ hỗ trợ tập con recurrence được công bố rõ ràng.
- **Phạm vi nền tảng:** Android là nền tảng đầy đủ cho MVP. Web/desktop trong tương lai dùng lại UI, domain và data khi phù hợp, nhưng không cam kết notification nền tương đương Android.
- **State management:** dùng Riverpod qua `flutter_riverpod`. Riverpod quản lý dependency injection, state chia sẻ và state bất đồng bộ từ repository; `calendar_core`, domain model/use case và repository interface không được phụ thuộc Riverpod hay Flutter.
- **Code style Riverpod:** dùng `riverpod_annotation` + `riverpod_generator` + `build_runner`; mọi application provider mới dùng `@riverpod`/`@Riverpod`, không trộn cú pháp provider thủ công. `riverpod_lint` là bắt buộc trong analysis. Các package này phải được kiểm tra/pin theo lockfile và license MIT trước khi thêm.
- **Quy ước state:** state cục bộ, tạm thời của một widget (focus, animation, text đang nhập chưa lưu) dùng `StatefulWidget`/`setState`; state màn hình, selection ngày, filter, theme, dữ liệu từ Drift và trạng thái command dùng Riverpod. Không dùng provider như service locator tùy tiện hoặc lưu bản sao mutable của Event.
- **Provider design:** function provider `@riverpod` dùng cho repository/service, dữ liệu dẫn xuất và truy vấn; class provider `@riverpod class … extends _\$…` dùng cho CRUD/reconcile. Provider có tham số dùng tham số hàm được generate thay cho `.family`; tham số phải immutable và có equality ổn định. Mặc định giữ lifecycle auto-dispose; chỉ đặt `keepAlive: true` khi có lý do được ghi chú. State command là immutable gồm loading/data/error; widget chỉ `watch/select` phần state cần thiết để giới hạn rebuild.
- **Kiểm thử state:** test provider bằng `ProviderContainer` và override repository/platform adapter giả. Mỗi test có container độc lập; không dùng global mutable state.
- **Generated code:** commit file `*.g.dart` do Riverpod sinh, không sửa tay. Trước khi commit chạy `dart run build_runner build --delete-conflicting-outputs`; CI chạy lại lệnh này và fail nếu generated code khác với repository.
- **Quyết định dependency:** giữ Flutter, Material 3, Riverpod, Drift và local-notification adapter; dependency mới chỉ được thêm sau khi kiểm tra license, maintenance và nhu cầu không thể giải quyết bằng stack hiện có.

## CI/CD

- Dùng **GitHub Actions**; workflow được đặt tại `.github/workflows/`. Pin Flutter/Dart, Java và Android SDK/Gradle theo cấu hình toolchain của repository để build tái lập được.
- CI chạy trên mọi pull request và push vào `main`: lấy dependency có lockfile, sinh/kiểm tra Riverpod generated code, kiểm tra format, chạy `flutter analyze` (gồm `riverpod_lint`), unit/widget/property test và build debug APK Android. Một thay đổi không được merge nếu bất kỳ gate nào thất bại.
- CI xuất artifact cho mỗi run: debug APK, `coverage/lcov.info`, kết quả/log test khi thất bại và ảnh golden-test diff khi có. Coverage được theo dõi từ đầu; ngay khi bước 2 hoàn thành fixture baseline, CI bắt buộc tối thiểu **80% line coverage riêng cho `calendar_core`**. Chỉ thay đổi ngưỡng bằng cập nhật plan được review, không dùng lý do “suite chưa ổn định” để trì hoãn gate.
- Integration test Android, quyền notification, reboot và exact alarm chạy trên emulator/thiết bị thật theo job riêng sau khi tính năng có mặt; tối thiểu chạy trước release và không thay thế bằng unit test.
- CD chỉ chạy thủ công khi tạo tag release `vX.Y.Z`: build AAB Android đã ký, đính kèm vào GitHub Release và tạo changelog. MVP không tự động publish Play Store; phát hành Play cần bước phê duyệt riêng.
- Keystore, password và credential phát hành chỉ lưu trong GitHub Actions Secrets/Environment bảo vệ; không chạy trong PR từ fork, không đưa vào artifact/log. Workflow dùng quyền tối thiểu và dependency/action được pin version cụ thể.
- Khi bật phân phối Google Play, keystore trong CI là **upload key**; Google Play App Signing quản lý app-signing key cuối cùng. Không lưu hoặc dùng app-signing key của Play trong repository/CI.

## Mô hình dữ liệu sự kiện

```text
Event
- id: UUID
- title, note, color
- calendarType: solar | lunar
- allDay: bool
- solarDate?: day, month, year?                   // bắt buộc khi calendarType = solar; null khi lunar
- lunarDate?: day, month, lunarYear?, isLeapMonth? // bắt buộc khi calendarType = lunar; null khi solar
- localTime?, timeZoneId?                          // chỉ dùng cho sự kiện có giờ
- recurrence:
  kind: none | yearly | monthly | weekly
  interval: int = 1                          // lunar yearly bắt buộc = 1 trong MVP
  weekDays?: [mon..sun]                      // chỉ weekly; cho phép một hoặc nhiều thứ
  ends: never | onDate | afterCount
  endDate?, occurrenceCount?
- lunarLeapMonthPolicy: regular | leap | both        // chỉ hiệu lực với lunar + yearly
- reminders: [{ id, offsetMinutes }]
- nextOccurrenceAtUtcMillis?: int                    // timed event: epoch ms UTC, cache/index
- nextOccurrenceCivilDateKey?: int                   // all-day: decimal YYYYMMDD (vd 20241231), cache/index
- calendarRulesVersion
- createdAt, updatedAt, deletedAt

EventOccurrenceOverride
- id: UUID
- eventId
- originalOccurrenceCivilDateKey: int                // decimal YYYYMMDD của occurrence gốc
- action: skip | replace
- replacementPatch?                                // patch cho occurrence khi action = replace
- createdAt, updatedAt, deletedAt
```

`LunarDate.isLeapMonth` biểu diễn tháng nhuận của bản ghi gốc; với sự kiện lặp lại, `lunarLeapMonthPolicy` quyết định những tháng nào tạo occurrence. Cần validation để không tạo một ngày âm lịch không tồn tại trong năm đích. Invariant bắt buộc: đúng một trong `solarDate` hoặc `lunarDate` có giá trị và phải khớp `calendarType`; `allDay = false` bắt buộc có cả `localTime` và `timeZoneId`, còn `allDay = true` bắt buộc cả hai null; nếu còn occurrence, timed event chỉ có `nextOccurrenceAtUtcMillis`, all-day event chỉ có `nextOccurrenceCivilDateKey`; event không còn occurrence có thể để cả hai null. `interval >= 1`; `weekDays` bắt buộc và không rỗng với recurrence `weekly`; `endDate` hoặc `occurrenceCount` bắt buộc tương ứng khi recurrence có điều kiện kết thúc. Khi `recurrence.kind = none`, bắt buộc `ends = never`, `endDate = null` và `occurrenceCount = null`.

`EventOccurrenceOverride.originalOccurrenceCivilDateKey` luôn là `int` decimal `YYYYMMDD` của **ngày dương gốc** của occurrence trước khi apply override. Với event có giờ, ngày này được xác định theo `timeZoneId` của event, không dùng UTC epoch milliseconds; với event cả ngày, nó cùng quy ước với `nextOccurrenceCivilDateKey`. Key do `calendar_core` sinh, không để UI tự ghép; Drift đặt unique constraint `(eventId, originalOccurrenceCivilDateKey)`. Định danh theo CivilDate giúp override vẫn tra đúng occurrence khi “Toàn bộ chuỗi” thay đổi giờ hoặc múi giờ.

`replacementPatch` chỉ tồn tại khi `action = replace` và chỉ chứa các field occurrence được thay đổi, như title, note, color, ngày dương mới khi occurrence được dời đến, all-day/giờ/múi giờ hoặc reminder. Ngày mới trong patch có thể khác `originalOccurrenceCivilDateKey`, vốn luôn giữ ngày gốc chỉ để lookup override. Patch có thể override bất kỳ field hiển thị/instance nào của Event gốc, nhưng **không được** override `id`, `calendarType`, recurrence, ngày gốc `solarDate/lunarDate`, lifecycle fields hay identity của chuỗi. “Sửa Chỉ lần này” luôn tạo/cập nhật `replace`; “Sửa Toàn bộ chuỗi” chỉ sửa Event gốc, không xóa hay sửa patch hiện có. Occurrence `replace` được resolve bằng Event gốc mới rồi áp patch: field có trong patch giữ giá trị riêng, field không có trong patch nhận giá trị mới của chuỗi. Sau merge, resolver phải validate lại toàn bộ invariant occurrence; khi lưu patch hoặc sửa Event gốc, validate các `replace` phụ thuộc trước commit. Nếu có occurrence resolve không hợp lệ (ví dụ `allDay` và local time/timezone mâu thuẫn), chặn lưu và báo occurrence cần chỉnh; không lưu trạng thái dẫn xuất không hợp lệ.

## Trải nghiệm người dùng

- MVP chỉ phát hành tiếng Việt, nhưng toàn bộ user-facing string dùng Flutter `gen-l10n`/ARB từ đầu; không hard-code text tiếng Việt trong widget/domain. Tiếng Việt là locale duy nhất của MVP, các locale khác là phạm vi sau MVP.
- Tab mặc định là **Hôm nay**: ngày dương lớn, ngày âm rõ, agenda trong ngày nằm ngay bên dưới.
- Ở lịch tháng, ngày dương là nhãn chính, ngày âm là nhãn phụ; event chỉ dùng marker/chấm màu và mở agenda khi chọn ngày để giữ ô lịch dễ đọc.
- Form tạo sự kiện bắt đầu bằng lựa chọn rõ ràng “Theo dương lịch” hoặc “Theo âm lịch”. Khi chọn âm lịch, hiển thị ví dụ ngày dương tương ứng của lần xảy ra kế tiếp.
- Khi chọn âm lịch, UI chỉ hiển thị “Không lặp” và “Hằng năm”; khi chọn dương lịch, UI mới hiển thị “Hằng tuần”, “Hằng tháng” và “Hằng năm”.
- Khi sửa hoặc xóa một occurrence của event lặp lại, hiển thị sheet chọn “Chỉ lần này” hoặc “Toàn bộ chuỗi”, kèm ngày occurrence đang thao tác. “Chỉ lần này” không sửa Event gốc; “Toàn bộ chuỗi” mở form Event gốc. Không hiển thị lựa chọn “Lần này và các lần sau” trong MVP.
- Xóa “Chỉ lần này” không hiển thị confirm dialog nặng; sau thao tác hiển thị Snackbar có **Hoàn tác**. Hoàn tác khôi phục đúng trạng thái override trước thao tác: nếu trước đó là `replace`, phục hồi `replace`; nếu chưa có override, xóa `skip` vừa tạo. Undo là một thay đổi occurrence mới: lưu override và enqueue `reconcileRequestedAt` qua cùng transaction/outbox như mọi thay đổi Event. Xóa “Toàn bộ chuỗi” vẫn luôn yêu cầu confirm dialog.
- Trước khi xóa “Toàn bộ chuỗi”, hiển thị confirm dialog bắt buộc: nêu rõ Event và mọi override sẽ bị xóa mềm, số override bị ảnh hưởng, cùng số occurrence hiệu lực trong **90 ngày tới**. Với chuỗi không có ngày kết thúc, UI dùng “và tất cả các lần sau” thay vì giả vờ có tổng số hữu hạn.
- Chính sách tháng nhuận dùng ngôn ngữ đời thường: “Chỉ tháng thường”, “Chỉ tháng nhuận”, “Cả hai”, kèm giải thích ngắn.
- Có quick template cho “Sinh nhật âm”, “Giỗ”, “Kỷ niệm” và “Nhắc việc”; template chỉ điền mặc định, người dùng luôn có thể chỉnh.
- Agenda và kết quả tìm kiếm luôn gắn nhãn `[Âm]` hoặc `[Dương]` để tránh nhầm lẫn.
- MVP không đưa nội dung bói toán/xem ngày tốt xấu vào luồng chính; chỉ bổ sung khi có yêu cầu và nguồn dữ liệu kiểm chứng được.

## Hiệu năng và độ tin cậy

- Chỉ tính âm lịch cho các ngày đang hiển thị và một vùng đệm nhỏ; cache theo `CivilDate + calendarRulesVersion`. Không tính cả năm hay thực hiện phép đổi lịch trong `build()`.
- Calendar pager, agenda và tìm kiếm phải tải lười. Dùng builder cho grid/list lớn; giới hạn rebuild theo widget/state cần thiết.
- Truy vấn agenda theo khoảng thời gian và index `nextOccurrenceAtUtcMillis`/ `nextOccurrenceCivilDateKey`; không quét toàn bộ sự kiện mỗi lần mở màn hình.
- Drift/database chạy ngoài UI isolate khi profiling cho thấy I/O làm rớt frame. Tác vụ nặng như tính occurrence hàng loạt, lọc lớn, import/export chạy isolate.
- Không tối ưu isolate hay chia sẻ database giữa isolate từ sớm. Chỉ cấu hình nâng cao khi profiling hoặc background worker chứng minh cần thiết.
- Thiết bị baseline hiệu năng MVP là **Redmi 10 2022 (selene), 4 GB RAM, Android 13/MIUI stable**. Profile build được đo trên thiết bị này; mỗi kết quả phải ghi app build, phiên bản OS/MIUI, trạng thái pin/nhiệt và chế độ tiết kiệm pin.
- Đo bằng profile build trên baseline: thời gian cold start, frame khi vuốt tháng, số query khi đổi ngày, thời gian reconcile notification, số reminder đã schedule/deferred và dung lượng database.

## Thông báo và lập lịch

- Dùng thời gian có timezone (`zonedSchedule` hoặc lớp platform tương đương), không dùng timestamp mơ hồ.
- TCal tự tính occurrence và quyết định reminder cần đặt; notification plugin/platform adapter chỉ chịu trách nhiệm đăng ký, hủy và hiển thị notification.
- Khi người dùng bật reminder lần đầu, xin quyền notification theo ngữ cảnh. Khi người dùng chọn “Nhắc đúng giờ”, hiển thị màn giải thích ngắn rồi mở Android Special App Access cho exact alarm; chỉ gọi schedule exact sau khi kiểm tra quyền thực tế.
- Nếu exact alarm bị từ chối hoặc bị thu hồi, **không schedule âm thầm**. Người dùng chọn một trong hai: “Nhắc gần giờ” (inexact, có thể đến muộn; TCal không hứa một giới hạn số phút) hoặc “Không đặt lời nhắc”. Lựa chọn được lưu theo từng reminder và có thể đổi sau.
- Reminder có trạng thái hiển thị rõ ở form, chi tiết event và Settings: `exactScheduled`, `approximateScheduled`, `pendingWindow`, `needsExactPermission`, `notificationPermissionDenied`, `deferred`, `failed`, hoặc `missedWhileLocked` kèm hành động khắc phục. `missedWhileLocked` là trạng thái audit theo **từng reminder occurrence**, hiển thị trong lịch sử audit reminder ở màn chi tiết Event và Settings; không thay thế trạng thái schedule của occurrence tương lai, không hiện banner và không gửi notification bù. Nhãn giao diện cho `approximateScheduled` là “Nhắc gần giờ — có thể trễ”; `pendingWindow` hiển thị “Sẽ được đặt khi còn trong 90 ngày”; `missedWhileLocked` hiển thị “Đã bỏ lỡ khi thiết bị chưa được mở khóa”.
- Khi app quay lại foreground, reconcile, hoặc Android báo thay đổi quyền, kiểm tra lại permission. Reminder exact mất quyền chuyển sang `needsExactPermission`; chỉ chuyển thành `approximateScheduled` nếu người dùng đã chọn fallback “Nhắc gần giờ”.
- Reconcile dùng **sliding window từ `now()` lúc reconcile chạy đến `now() + 90 ngày`**, không làm tròn về đầu ngày. Trong cửa sổ này, tính mọi reminder occurrence hợp lệ; hủy schedule TCal đã lỗi thời, đăng ký lại schedule hợp lệ và lưu trạng thái audit.
- `nextOccurrenceAtUtcMillis`/`nextOccurrenceCivilDateKey` luôn cache occurrence kế tiếp dù nó nằm ngoài cửa sổ 90 ngày. Reminder của occurrence ngoài cửa sổ có trạng thái `pendingWindow`: đây là trạng thái bình thường, chưa cần schedule và không phải lỗi/cảnh báo.
- Giới hạn tối đa **250 reminder đang được đăng ký** để giữ khoảng an toàn dưới các giới hạn không đồng nhất của Android/OEM. Khi vượt giới hạn, ưu tiên reminder sớm nhất; các reminder **nằm trong cửa sổ nhưng không được đăng ký vì vượt giới hạn** có trạng thái `deferred` hiển thị trong Settings/chi tiết event, không được im lặng coi như đã đặt.
- Chạy WorkManager định kỳ hằng ngày chỉ để duy trì coverage 90 ngày và xử lý reminder `deferred`; WorkManager không giao notification đúng giờ.
- Lưu `lastSuccessfulCoverageReconcileAt` trong SQLite notification audit log. Notification audit và reconcile outbox là **hai bảng riêng**: audit lưu trạng thái/kết quả reconcile, outbox lưu yêu cầu pending. Nếu `now() - lastSuccessfulCoverageReconcileAt > 48 giờ`, hoặc không đọc được audit/database, coi coverage là stale: Settings hiển thị cảnh báo `coverageStale` (“Làm mới lời nhắc đang bị hệ thống trì hoãn”) và app thử chạy reconcile ngay khi được mở/foreground hoặc ngay khi database truy cập lại được. Không hủy schedule hệ thống đang tồn tại một cách mù quáng khi database lỗi. `deferred` do vượt trần 250 vẫn hiển thị độc lập; không giả định WorkManager chắc chắn chạy hoặc schedule im lặng các reminder đã lỡ coverage.
- Với thiết bị/OEM có battery optimization mạnh, Settings cung cấp hướng dẫn theo ngữ cảnh để người dùng kiểm tra battery optimization/cho phép app hoạt động nền khi có `coverageStale` hoặc reminder chẩn đoán thất bại. Không tự yêu cầu quyền bỏ tối ưu pin, không cam kết notification tuyệt đối khi OEM chặn app; kiểm thử thiết bị thật gồm Redmi/Xiaomi baseline và tối thiểu một Samsung, một Oppo/realme, một Vivo.
- Khi event thay đổi, transaction chỉ lưu Event/override và ghi durable `reconcileRequestedAt` vào SQLite audit/outbox; **sau khi transaction commit**, trigger reconcile bất đồng bộ ngay. Không gọi notification platform scheduler bên trong transaction. Nếu app/process dừng giữa commit và trigger, app mở/foreground hoặc worker kế tiếp đọc yêu cầu còn pending và chạy reconcile.
- Reconcile xử lý outbox theo hướng idempotent/coalesce: đây là reconcile **toàn cục**, nên nhiều thay đổi event trong cùng khoảng debounce ngắn không tạo nhiều lượt scheduler. Outbox upsert một request `notification_reconcile` pending duy nhất (cập nhật `reconcileRequestedAt`/lý do thay vì thêm row); worker xử lý một lần reconcile cho batch đó. Chỉ sau khi reconcile hoàn tất thành công mới mark-done hoặc xóa request outbox tương ứng; khi thất bại, request giữ trạng thái pending để retry, không tạo vòng reconcile dư sau các lần thành công.
- Reconcile cũng chạy sau app mở, boot hoàn tất, timezone/date/time thay đổi và khi cập nhật `calendarRulesVersion`.
- MVP đảm bảo reconcile và reminder sau reboot **khi người dùng đã mở khóa thiết bị**. Direct Boot (reminder trước lần mở khóa đầu tiên) là phạm vi sau MVP vì cần device-encrypted storage, receiver direct-boot-aware và thiết kế riêng tư riêng.
- Với reminder rơi vào trước lần mở khóa đầu tiên sau reboot, MVP không cam kết delivery. Sau unlock, reconcile chỉ schedule reminder tương lai; reminder đã quá hạn được audit là `missedWhileLocked`, không bắn notification bù bất ngờ.
- Không thêm WorkManager vào đường giao notification đúng giờ. WorkManager chỉ dùng cho bảo trì không cần đúng giờ, gồm coverage reconcile hằng ngày hoặc migration.
- Có kiểm thử thiết bị thật trên Android 13+ cho quyền notification, exact alarm bị từ chối/thu hồi, UX fallback gần giờ, reboot sau unlock và battery optimization. Matrix bắt buộc gồm Redmi/Xiaomi baseline, tối thiểu một Samsung, một Oppo/realme và một Vivo.

## Nguyên tắc triển khai

- Mọi thay đổi mã nguồn phải bám sát kế hoạch này và các yêu cầu đã được thống nhất.
- Không suy đoán hành vi, cấu trúc dữ liệu hoặc quy tắc nghiệp vụ. Khi logic chưa bao phủ một tình huống, làm rõ hoặc cập nhật kế hoạch trước khi viết mã.
- Mọi thay đổi logic nghiệp vụ phải đi kèm unit test phù hợp.
- Chỉ sử dụng thư viện, SDK và tài nguyên miễn phí có giấy phép cho phép sử dụng và phân phối thương mại. Trước khi thêm dependency hoặc port thuật toán, kiểm tra license, provenance của mã nguồn, điều khoản sử dụng và yêu cầu ghi nhận tác giả.
- Không sao chép mã từ repository GPL hoặc nguồn giới hạn sử dụng cá nhân vào mã nguồn TCal nếu chưa có quyết định license phù hợp.

## Chiến lược kiểm thử và dữ liệu tham chiếu

- **Baseline kỹ thuật đã chốt:** dùng `hungtrd/amlich` (MIT) ở commit SHA được pin và lưu kèm bản LICENSE/NOTICE làm oracle sinh fixture ban đầu ở múi giờ `Asia/Ho_Chi_Minh`. Không copy mã nguồn Go vào TCal, không thêm dependency runtime và không coi repo này là nguồn nhà nước/có thẩm quyền.
- **Nguồn xác minh quy tắc:** tài liệu giải thích quy tắc âm lịch Việt Nam của Hồ Ngọc Đức chỉ dùng để đối chiếu hành vi, đặc biệt quy tắc tháng 11, trung khí và các ca Việt Nam–Trung Quốc; không sao chép mã/tables từ nguồn có điều khoản không tương thích.
- Fixture được commit trong repository dưới dạng dữ liệu TCal có metadata: `fixtureVersion`, phạm vi ngày, timezone, oracle URL + commit SHA, license notice, SHA-256 và người/ngày phê duyệt. Mọi thay đổi fixture phải qua review riêng.
- Duy trì fixture âm lịch Việt Nam cho tối thiểu 20 năm; bao gồm Tết, đầu/cuối tháng âm, tháng nhuận và các năm Việt Nam–Trung Quốc khác nhau như 1985, 2007, 2030, 2053.
- **Release blocker:** trước bản phát hành công khai, fixture phải được đối chiếu và ký duyệt với bảng lịch có thẩm quyền mà TCal có quyền sử dụng/phân phối bằng văn bản. Nếu chưa có nguồn này, chỉ cho phép build nội bộ/beta không công bố là lịch tham chiếu chính thức.
- Property test cho chuyển đổi: `solar -> lunar -> solar` phải hồi quy đúng; lunar hợp lệ -> solar -> lunar phải giữ cả `isLeapMonth`.
- Unit test recurrence cho ngày 29/30 âm, năm đích không có ngày đó, ngày 29/30/31 dương ở tháng thiếu ngày, yearly dương `interval = 2` neo ngày 29/2 gặp năm không nhuận, weekly nhiều thứ/interval, điều kiện kết thúc, chính sách `regular | leap | both` (gồm `both` tạo hai key override khác nhau), override/skip, phạm vi edit-this/edit-all, xóa mềm toàn bộ chuỗi cùng override, và Undo xóa “Chỉ lần này” phải phục hồi `replace` có trước đó; bao phủ cả nhiều reminder và timezone change.
- Test boundary `calendar_core` ở 1900-01-01/2100-12-31 và reject ngoài phạm vi; regression test version bump phải lazy-invalidate UI cache, global re-index cache occurrence và không thay đổi Event source data.
- Regression test cho notification reconcile sau chỉnh sửa event, reboot, thay đổi timezone, notification permission bị từ chối và exact-alarm permission bị từ chối/thu hồi; gồm transition `pendingWindow -> deferred` khi occurrence đi vào cửa sổ 90 ngày nhưng đã vượt quota 250 reminder, `coverageStale` khi `lastSuccessfulCoverageReconcileAt` quá 48 giờ hoặc audit không đọc được, và reboot trước unlock làm occurrence quá hạn thành `missedWhileLocked` mà không gửi notification bù.
- Golden/widget test cho lịch tháng 42 ô ở dark mode, cỡ chữ lớn và tháng có nhiều event marker.
- Chạy toàn bộ test trong CI với mỗi thay đổi đến `calendar_core`, model sự kiện, recurrence, reminder hoặc migration.

## Lộ trình triển khai

1. Khởi tạo Flutter, điều hướng, Material 3, Riverpod root scope + code generation/lint, Drift database, repository boundary, i18n với `lib/l10n/app_vi.arb`, `flutter_localizations` và `generate: true` trong `pubspec.yaml`, toolchain được pin và GitHub Actions CI cho generated-code check/format/analyze/test/debug APK.
2. Khóa hồ sơ nguồn dữ liệu trước khi code: pin oracle MIT, archive LICENSE/NOTICE, sinh fixture có hash, rà soát provenance và xác định đường lấy bảng lịch có thẩm quyền cho release; sau đó xây dựng, kiểm thử `calendar_core` với chuyển đổi âm/dương và validation. Bước này chỉ hoàn thành khi fixture baseline đã commit và CI enforce tối thiểu 80% line coverage cho `calendar_core`.
3. Xây dựng engine occurrence: recurrence dương, recurrence âm, chính sách tháng nhuận, override/skip và phép tính lần kế tiếp.
4. Triển khai màn Hôm nay, lịch tháng, chi tiết ngày và agenda với lazy paging, cache ngày âm và marker sự kiện; dùng fake repository/event giả để phát triển UI, interaction và profile trước.
5. Triển khai CRUD sự kiện dương lịch, rồi CRUD âm lịch cùng các quick template và validation rõ ràng; thay fake repository ở bước 4 bằng repository Drift thật.
6. Triển khai notification reconciliation, quyền Android 13+, boot/timezone/date/time receiver, kiểm thử sau reboot khi đã unlock và fallback khi không có exact alarm.
7. Bổ sung danh sách sự kiện sắp tới, tìm kiếm và bộ lọc theo loại lịch, màu, reminder và khoảng ngày.
8. Bổ sung ngày lễ Việt Nam dưới dạng dữ liệu tham chiếu có version, tách biệt với event do người dùng tạo.
9. Triển khai backup/export cục bộ bằng format nội bộ của TCal có version schema, validation khi khôi phục và kiểm thử round-trip dữ liệu; đây không phải ICS. Android dùng Storage Access Framework (`ACTION_CREATE_DOCUMENT`/`ACTION_OPEN_DOCUMENT`) để người dùng chọn nơi lưu/mở file, không xin broad storage permission.
10. Profile hiệu năng, hoàn thiện accessibility/dark mode/cỡ chữ lớn, sửa regression và chạy bộ test đầy đủ.
11. Sau MVP: đánh giá rồi mới triển khai **import ICS từ ứng dụng/dịch vụ bên ngoài** theo tập con recurrence công bố rõ; đây không phải luồng restore backup TCal. Sau đó là đồng bộ tài khoản, lịch chia sẻ, widget Android và mở rộng iOS/web/desktop từ mã nguồn dùng chung.

## Tiêu chí nghiệm thu MVP

- Ngày âm lịch khớp fixture versioned trong tối thiểu 20 năm, bao gồm tháng nhuận và các ca khác biệt với lịch Trung Quốc; trước public release, fixture đã được đối chiếu/ký duyệt với bảng lịch có thẩm quyền và quyền sử dụng rõ ràng.
- Một sự kiện âm lịch lặp hằng năm xuất hiện đúng ngày dương đã quy đổi từng năm; chính sách tháng nhuận và override/skip hoạt động đúng.
- Thông báo vẫn hoạt động khi ứng dụng đóng và sau reboot khi người dùng đã unlock; trạng thái exact/gần giờ/không có quyền/deferred của từng reminder được báo rõ, và không có fallback gần giờ nào được schedule khi chưa có lựa chọn minh bạch của người dùng.
- Các chế độ xem lịch giúp phân biệt trực quan event âm/dương và vẫn dễ dùng ở cỡ chữ lớn.
- Vuốt tháng, mở agenda và tìm kiếm không có jank thấy được trên Redmi 10 2022 baseline; kết quả profile và điều kiện đo được lưu cùng release candidate.
- Logic nghiệp vụ quan trọng có unit/property/regression test bao phủ trường hợp thường, biên và hồi quy đã biết.
