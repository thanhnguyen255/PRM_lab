import '../models/book.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Sample Data: 4 Books with 5+ Chapters each
// ─────────────────────────────────────────────────────────────────────────────

final List<Book> sampleBooks = [
  Book(
    id: 'great-expectations',
    title: 'Great Expectations',
    author: 'Charles Dickens',
    genre: 'Tiểu thuyết cổ điển',
    description:
        'Câu chuyện về Pip, một cậu bé mồ côi nghèo khó lớn lên trong vùng đầm lầy nước Anh, và hành trình trưởng thành đầy biến cố của cậu sau khi được một ân nhân bí ẩn bảo trợ.',
    coverEmoji: '🏰',
    coverColors: ['#1A237E', '#283593'],
    chapters: [
      Chapter(
        index: 0,
        title: 'Chương 1: Danh tính của tôi',
        content: '''
Tên tôi là Phillip Pirrip, nhưng lưỡi tôi lúc nhỏ không thể phát âm cả hai từ đó, nên tôi tự đặt cho mình cái tên ngắn gọn là Pip.

Tôi sinh ra ở một ngôi làng nhỏ ven sông trong vùng đồng bằng thấp của nước Anh. Cha mẹ tôi mất từ sớm, tôi chỉ biết hình dáng của họ qua những tấm bia mộ đơn sơ trong nghĩa địa làng. Bia mộ của cha tôi khắc tên "Philip Pirrip", còn mẹ tôi là "Georgiana, vợ của Philip Pirrip".

Tôi sống cùng người chị gái duy nhất – người mà từ rất lâu rồi đã gả cho thợ rèn Joe Gargery. Joe là một người đàn ông cao lớn, hiền lành, với đôi mắt màu xanh lam dịu dàng. Anh ấy là người bạn thật sự của tôi trong cái tuổi thơ cô đơn ấy.

Buổi chiều hôm đó, trời tối sầm lại. Tôi ngồi khóc một mình bên những nấm mộ, lòng đầy sợ hãi khi bóng tối bao phủ vùng đầm lầy rộng lớn...
''',
      ),
      Chapter(
        index: 1,
        title: 'Chương 2: Người tù và chiếc bánh',
        content: '''
"Đứng im! Đừng nhúc nhích!"

Một giọng nói khàn khàn, đáng sợ đột ngột vang lên từ sau lưng tôi. Tôi run rẩy quay lại và nhìn thấy một người đàn ông khổng lồ đang bước ra từ bụi rậm. Ông ta mặc bộ quần áo tù nhân xám xịt, chân đeo vòng sắt, gương mặt gầy guộc và đôi mắt đỏ hoe vì lạnh.

"Cậu bé! Mày tên gì? Mày sống ở đâu?"

Tôi run sợ nhưng vẫn trả lời: "Pip, thưa ông. Tôi sống cùng chị tôi, vợ ông thợ rèn Gargery, ở làng kế bên ạ."

Người tù nhìn tôi chằm chằm, rồi bỗng nhiên nắm lấy cổ áo tôi: "Cậu sẽ mang cho ta một cái giũa và thức ăn. Sáng sớm ngày mai. Nếu không làm, ta sẽ tìm thằng bạn đồng bọn của ta – nó còn hung ác hơn ta nhiều – và sai nó giết cậu!"

Đêm đó tôi không ngủ được. Tôi nằm nghe tiếng gió rít qua ô cửa sổ nhỏ, lòng đầy lo lắng...
''',
      ),
      Chapter(
        index: 2,
        title: 'Chương 3: Nhà cô Havisham',
        content: '''
Một ngày, cô Pumblechook dẫn tôi đến nhà cô Havisham – Satis House, một ngôi nhà lớn tối tăm nằm sau những bức tường đá cao. Tất cả cửa sổ đều bịt kín bằng gỗ.

Người đón tôi là một cô bé tầm tuổi tôi, xinh đẹp nhưng lạnh lùng: "Tôi là Estella. Theo tôi."

Cô dẫn tôi qua những hành lang tối, lên một cầu thang cũ kỹ và đưa tôi vào một căn phòng kỳ lạ. Căn phòng không có ánh sáng tự nhiên, chỉ thắp đèn nến. Và giữa căn phòng, ngồi trên chiếc ghế bọc nhung đỏ, là cô Havisham – người phụ nữ già mặc váy cưới đã ố vàng theo năm tháng.

"Đến đây, chơi bài cùng ta," bà nói, giọng khô khan như tiếng lá rụng.

Tôi nhìn quanh và thấy bàn ăn bày tiệc vẫn còn nguyên từ ngày nào đó xa xưa, bánh cưới đã mốc, nến đã tan chảy và đông cứng lại...
''',
      ),
      Chapter(
        index: 3,
        title: 'Chương 4: Tin tức bất ngờ',
        content: '''
Năm tháng trôi qua. Tôi đã lớn hơn, đang học nghề rèn cùng anh Joe khi một ngày, luật sư Jaggers đến gặp tôi.

"Thưa cậu Pip," ông ta nói bằng giọng lạnh lùng, thận trọng, "tôi mang đến cho cậu một tin tức có thể làm thay đổi cuộc đời cậu hoàn toàn."

Ông ngồi xuống, mở cặp da: "Có một người bảo trợ giấu tên muốn giúp cậu. Cậu sẽ được nhận một khoản tiền lớn và được lên London để học làm một quý ông. Điều kiện duy nhất: cậu không được hỏi tên người bảo trợ cho đến khi họ tự tiết lộ."

Trái tim tôi đập rộn ràng. London! Tôi sẽ trở thành quý ông. Tôi đinh ninh rằng người bảo trợ kia chính là cô Havisham – bà đang muốn tôi lấy Estella...
''',
      ),
      Chapter(
        index: 4,
        title: 'Chương 5: London và sự thật',
        content: '''
London hiện ra trước mắt tôi rực rỡ và đông đúc. Tôi kết bạn với Herbert Pocket, học cách ăn mặc, đi đứng và cư xử như một quý ông thực sự.

Nhiều năm sau, trong một đêm mưa gió dữ dội, có người gõ cửa phòng tôi. Tôi mở ra và nhìn thấy một người đàn ông già, gầy gò nhưng đôi mắt quen thuộc...

Tôi rùng mình nhận ra: đây chính là Abel Magwitch – người tù ngày xưa trong đầm lầy!

"Cậu Pip," ông ta thì thầm, nước mắt chảy dài, "chính tôi là người bảo trợ cậu. Tôi kiếm tiền ở Australia, tất cả vì cậu – vì đứa bé đã cứu tôi năm xưa."

Cả thế giới trong tôi sụp đổ. Không phải cô Havisham. Không phải Estella. Mà là người tù trốn thoát...
''',
      ),
      Chapter(
        index: 5,
        title: 'Chương 6: Cái giá của tham vọng',
        content: '''
Sự thật ập đến như cơn lốc. Magwitch không được phép quay lại Anh – nếu bị phát hiện, ông sẽ bị xử tử. Và mọi tài sản của ông có thể bị tịch thu.

Tôi phải giúp ông trốn thoát.

Trong đêm sương mù dày đặc trên sông Thames, chúng tôi cố gắng đưa Magwitch lên tàu đi nước ngoài. Nhưng thuyền cảnh sát đã chờ sẵn. Một tên phản bội đã tố cáo chúng tôi.

Magwitch bị bắt. Ông bị thương nặng trong cuộc rượt đuổi. Tại phiên tòa, ông bị kết án tử hình vì tội vi phạm lệnh đày ải.

Tôi ngồi bên giường bệnh của ông trong những ngày cuối đời. Lúc sắp ra đi, ông thì thầm: "Cậu là đứa con trai tốt, Pip ơi. Cậu không bao giờ bỏ rơi tôi..."

Tôi nắm chặt tay ông và lần đầu tiên, tôi thực sự hiểu được ý nghĩa của tình người...
''',
      ),
    ],
  ),
  Book(
    id: 'dac-nhan-tam',
    title: 'Đắc Nhân Tâm',
    author: 'Dale Carnegie',
    genre: 'Kỹ năng sống',
    description:
        'Cuốn sách kinh điển về nghệ thuật giao tiếp và ứng xử với con người. Hướng dẫn bạn cách chiếm được cảm tình của mọi người và tạo dựng các mối quan hệ tốt đẹp.',
    coverEmoji: '🤝',
    coverColors: ['#1B5E20', '#2E7D32'],
    chapters: [
      Chapter(
        index: 0,
        title: 'Phần 1: Kỹ thuật cơ bản trong việc đối nhân xử thế',
        content: '''
Nguyên tắc 1: KHÔNG CHỈ TRÍCH, KHÔNG LÊN ÁN, KHÔNG PHÀN NÀN

Năm 1931, một tên tội phạm khét tiếng tên Two Gun Crowley bị bao vây trong căn hộ ở New York. Khi cảnh sát bắt được hắn, họ tìm thấy trong túi áo hắn một lá thư: "Dưới lần áo này là một trái tim mệt mỏi, nhưng là trái tim hiền lành, không làm hại ai."

Crowley không tự trách bản thân mình. Và đây chính là điều bình thường của con người.

Chín mươi chín phần trăm những người mà chúng ta muốn thay đổi và cải thiện cũng sẽ tự bào chữa cho mình. Khi chúng ta chỉ trích ai đó, chúng ta chỉ kích động sự phòng thủ của họ mà không tạo ra được sự thay đổi bền vững nào cả.

**Hãy nhớ:** "Hãy đừng phán xét để khỏi bị phán xét."
''',
      ),
      Chapter(
        index: 1,
        title: 'Phần 2: Bí quyết để người khác yêu mến bạn',
        content: '''
Nguyên tắc 1: HÃY THỰC SỰ QUAN TÂM ĐẾN NGƯỜI KHÁC

Alfred Adler, nhà tâm lý học nổi tiếng người Áo, đã viết trong cuốn sách của mình: "Người nào không quan tâm đến đồng loại chính là người gặp phải nhiều khó khăn nhất trong cuộc sống và gây ra nhiều tổn thương nhất cho người khác. Từ những người như vậy mà sinh ra mọi thất bại của con người."

Theodore Roosevelt thức dậy sớm mỗi sáng để học tên của tất cả những người phục vụ trong nhà – từ người hầu đến người nấu bếp. Ông biết rằng việc nhớ tên người khác là cách thể hiện sự quan tâm chân thật nhất.

**Bài học thực hành:**
- Chú ý lắng nghe khi người khác nói về bản thân họ
- Nhớ ngày sinh nhật, sở thích của bạn bè
- Hỏi thăm về gia đình, công việc của họ
- Và quan trọng nhất: hãy thực sự muốn biết, không phải giả vờ
''',
      ),
      Chapter(
        index: 2,
        title: 'Phần 3: Nghệ thuật làm cho người khác đồng ý với bạn',
        content: '''
Nguyên tắc 1: TRÁNH TRANH LUẬN

Benjamin Franklin từng nói: "Nếu bạn tranh luận, bác bỏ và phản bác, đôi khi bạn có thể thắng. Nhưng đó là chiến thắng rỗng tuếch, vì bạn sẽ không bao giờ có được thiện chí của người kia."

Thực tế trong một cuộc tranh luận, dù bạn thắng hay thua, bạn đều thua. Nếu thua, bạn thua. Nếu thắng, bạn cũng thua – vì bạn đã làm cho người kia cảm thấy xấu hổ và kém cỏi. Họ sẽ oán giận bạn.

**9 nguyên tắc để thoát khỏi tranh luận:**
1. Chào đón sự bất đồng
2. Đừng tin ngay vào phản ứng đầu tiên của bạn
3. Kiểm soát cảm xúc
4. Hãy lắng nghe đầu tiên
5. Tìm kiếm điểm đồng thuận
6. Hãy thành thật
7. Hứa suy nghĩ về quan điểm của đối phương
8. Cảm ơn đối phương vì đã quan tâm
9. Hoãn hành động để cho cả hai bên suy nghĩ
''',
      ),
      Chapter(
        index: 3,
        title: 'Phần 4: Làm thế nào để thay đổi người khác',
        content: '''
Nguyên tắc: KHEN TRƯỚC RỒI MỚI CHỈ RA SAI SÓT

Một nha sĩ đang nhổ răng cho bệnh nhân. Ông có thể làm điều đó mà không gây ra quá nhiều đau đớn bằng cách bôi thuốc tê trước. Đó cũng là cách chúng ta nên làm khi muốn chỉ ra lỗi lầm của ai đó.

Khi Calvin Coolidge nói với cô thư ký: "Cô ấy mặc chiếc váy rất đẹp hôm nay. Tôi muốn nhắc cô một điều nhỏ về cách đặt dấu chấm câu..." – đó là cách khéo léo để đưa ra phê bình.

**Phương pháp hiệu quả:**
Bắt đầu bằng lời khen chân thành → Đưa ra chỉ trích mang tính xây dựng → Kết thúc bằng lời động viên

Sử dụng "và" thay vì "nhưng":
❌ "Bạn đã làm tốt, NHƯNG bạn cần cải thiện..."
✅ "Bạn đã làm tốt, VÀ nếu bạn cải thiện thêm..."
''',
      ),
      Chapter(
        index: 4,
        title: 'Phần 5: Thư từ mà kết quả kỳ diệu',
        content: '''
NHỮNG BỨC THƯ CHINH PHỤC LÒNG NGƯỜI

John D. Rockefeller, một trong những người giàu nhất thế giới, từng viết một bức thư đến đối tác kinh doanh của ông đang trong tình trạng khủng hoảng:

"Bức thư của anh đã làm tôi hiểu rõ hơn về những khó khăn mà anh đang đối mặt... Tôi hiểu điều này không dễ dàng gì... Và tôi chắc chắn rằng với tài năng và sự quyết tâm của anh, chúng ta sẽ tìm được giải pháp tốt nhất."

Không một lời buộc tội. Không một lời chỉ trích. Chỉ là sự thấu hiểu và tin tưởng.

**Công thức cho một bức thư hiệu quả:**
1. Mở đầu bằng lời khen chân thành
2. Thể hiện sự thấu hiểu tình huống của họ
3. Đặt vấn đề nhẹ nhàng, như thể hỏi ý kiến
4. Kết thúc bằng lời tin tưởng và động viên

Hãy nhớ: Người ta không quan tâm đến những gì bạn nghĩ cho đến khi họ biết bạn quan tâm đến họ bao nhiêu.
''',
      ),
    ],
  ),
  Book(
    id: 'hoang-tu-be',
    title: 'Hoàng Tử Bé',
    author: 'Antoine de Saint-Exupéry',
    genre: 'Triết học - Văn học',
    description:
        'Câu chuyện về một hoàng tử bé đến từ một hành tinh xa xôi, hành trình của cậu qua các hành tinh khác nhau và bài học về tình yêu, trách nhiệm và ý nghĩa cuộc sống.',
    coverEmoji: '🌹',
    coverColors: ['#4A148C', '#6A1B9A'],
    chapters: [
      Chapter(
        index: 0,
        title: 'Chương 1: Bức vẽ số 1 và số 2',
        content: '''
Khi còn nhỏ, tôi đọc được trong một cuốn sách về Rừng Nguyên Sinh, kể rằng một con trăn đã nuốt một con mồi lớn. Và tôi đã vẽ bức tranh đầu tiên của mình – hình dạng một con trăn đang nuốt con voi.

Tôi đưa cho người lớn xem và hỏi họ có sợ không. Họ trả lời: "Tại sao phải sợ một cái mũ?"

Đó không phải là mũ. Đó là con trăn đang tiêu hóa con voi. Nhưng vì người lớn không hiểu, tôi vẽ thêm bức tranh thứ hai – lần này nhìn xuyên bên trong – để họ thấy con voi trong bụng trăn.

Người lớn khuyên tôi nên bỏ qua những bức tranh trăn – bên trong hay bên ngoài – và thay vào đó hãy chú tâm học địa lý, lịch sử, số học và ngữ pháp.

Đó là lý do tại sao tôi từ bỏ sự nghiệp họa sĩ vĩ đại của mình...
''',
      ),
      Chapter(
        index: 1,
        title: 'Chương 2: Cuộc gặp gỡ ở sa mạc',
        content: '''
Sáu năm trước, động cơ máy bay của tôi bị hỏng ở giữa sa mạc Sahara. Tôi hoàn toàn cô đơn, không một người nào trong vòng nghìn dặm.

Rồi khi bình minh vừa ló dạng, tôi bị đánh thức bởi một giọng nói nhỏ bé kỳ lạ: "Làm ơn... vẽ cho tôi một con cừu đi!"

Tôi trợn tròn mắt. Trước mặt tôi là một cậu bé nhỏ bé rất kỳ lạ, đứng nhìn tôi chăm chú, rất nghiêm túc. Tôi đã vẽ và vẽ, nhưng cậu bé đều lắc đầu. Cuối cùng tôi vẽ một cái hộp và nói: "Con cừu bạn muốn ở trong đó."

Và kỳ lạ thay, cậu bé cười rạng rỡ: "Đây là đúng cái tôi muốn rồi! Chắc con cừu này cần nhiều cỏ lắm nhỉ..."

Đó là lần đầu tiên tôi gặp Hoàng Tử Bé.
''',
      ),
      Chapter(
        index: 2,
        title: 'Chương 3: Hành tinh B-612',
        content: '''
Tôi dần dần hiểu hơn về hành tinh của Hoàng Tử Bé – một hành tinh nhỏ xíu hơn cả một ngôi nhà, mang tên B-612.

Trên hành tinh đó có ba ngọn núi lửa – hai cái còn hoạt động và một cái đã tắt. Mỗi buổi sáng, cậu bé quét dọn ba ngọn núi lửa, kể cả cái đã tắt – vì không bao giờ biết trước.

Và trên hành tinh đó còn có một bông hoa hồng duy nhất – một bông hoa kiêu kỳ, đỏng đảnh và hay đòi hỏi. Bông hoa hay kêu ca nhưng Hoàng Tử Bé yêu nó tha thiết.

"Tôi đã ngốc nghếch," cậu kể với tôi một hôm. "Tôi nên lắng nghe bông hoa, không phải lắng nghe những lời nó nói. Những bông hoa không nhất quán giữa lời nói và hành động. Nhưng tôi còn quá trẻ để biết yêu thương đúng cách..."
''',
      ),
      Chapter(
        index: 3,
        title: 'Chương 4: Những hành tinh kỳ lạ',
        content: '''
Trên đường đến Trái Đất, Hoàng Tử Bé đã ghé thăm nhiều hành tinh nhỏ.

**Hành tinh thứ nhất:** Một ông vua ngồi trên ngai vàng, thống trị tất cả. Nhưng thực ra không có ai để thống trị. Cậu bé nhanh chóng rời đi.

**Hành tinh thứ hai:** Một người tự phụ chỉ muốn được khen ngợi. "Bạn có khâm phục tôi không?" – Cậu bé thấy người lớn thật kỳ lạ.

**Hành tinh thứ ba:** Một kẻ nghiện rượu, uống rượu vì xấu hổ vì mình nghiện rượu – một vòng tròn luẩn quẩn đáng thương.

**Hành tinh thứ tư:** Một doanh nhân bận rộn đếm những ngôi sao để làm "chủ sở hữu" của chúng. "Để làm gì?" – "Để giàu có." – "Để làm gì khi giàu?" – "Để mua thêm nhiều sao hơn..."

Cậu bé không hiểu người lớn tại sao lại lạ như vậy...
''',
      ),
      Chapter(
        index: 4,
        title: 'Chương 5: Con cáo và bí mật',
        content: '''
Trên Trái Đất, Hoàng Tử Bé gặp một con cáo. Con cáo xin cậu bé "thuần hóa" mình.

"Thuần hóa nghĩa là gì?" Cậu hỏi.

"Nghĩa là tạo ra mối liên hệ," Con cáo giải thích. "Cho đến bây giờ, với tôi, cậu chỉ là một cậu bé nhỏ giống như hàng trăm nghìn cậu bé khác. Và tôi cũng không cần cậu. Còn cậu cũng không cần tôi. Nhưng nếu cậu thuần hóa tôi, chúng ta sẽ cần đến nhau. Với tôi, cậu sẽ là độc nhất trên đời. Với cậu, tôi sẽ là độc nhất trên đời..."

Và khi sắp chia tay, Con cáo nói với Hoàng Tử Bé một bí mật: "Điều thiết yếu thì mắt không nhìn thấy được. Chỉ có trái tim mới nhìn thấy đúng. Chính thời gian cậu bỏ ra cho bông hoa hồng của mình mới làm nó trở nên quan trọng với cậu vậy."
''',
      ),
      Chapter(
        index: 5,
        title: 'Chương 6: Cuộc chia ly và ý nghĩa',
        content: '''
"Bây giờ đến lúc tôi phải về rồi," Hoàng Tử Bé nói với tôi.

Tôi hiểu. Hành tinh B-612 đang cần cậu. Bông hoa hồng kiêu kỳ đang một mình ở đó, không có cậu chăm sóc.

"Đêm nay đừng đến," tôi nài nỉ.

"Tôi sẽ trông như đang chết. Nhưng đó không phải là sự thật..."

Khi con rắn cắn cậu bé, tôi không kịp ngăn lại. Cậu ngã xuống nhẹ nhàng như một cây gỗ đổ, không một tiếng động nào.

Ngày hôm sau, tôi không tìm thấy xác cậu bé ở đó.

---

Bây giờ, đã sáu năm trôi qua. Khi tôi nhìn lên bầu trời đêm đầy sao, tôi biết rằng ở một nơi nào đó – trên hành tinh B-612 bé nhỏ – có một hoàng tử bé đang cười đùa bên cạnh bông hoa hồng của mình.

Và tất cả những ngôi sao kia đều ngân lên tiếng cười ấy.
''',
      ),
    ],
  ),
  Book(
    id: 'nhung-nguoi-khon-kho',
    title: 'Những Người Khốn Khổ',
    author: 'Victor Hugo',
    genre: 'Tiểu thuyết cổ điển',
    description:
        'Kiệt tác văn học Pháp kể về cuộc đời Jean Valjean – từ một tù nhân khốn cùng đến một con người cao thượng, trong bối cảnh xã hội Pháp đầy bất công thế kỷ 19.',
    coverEmoji: '⚖️',
    coverColors: ['#B71C1C', '#C62828'],
    chapters: [
      Chapter(
        index: 0,
        title: 'Quyển I, Phần 1: Một người ngay thẳng',
        content: '''
Vào năm 1815, ông Charles-François-Bienvenu Myriel là giám mục thành Digne. Ông là người già bảy lăm tuổi, đã giữ chức giám mục ở Digne từ năm 1806.

Ông Myriel không giàu. Dinh thự giám mục rộng lớn nhưng ông đã nhường nó làm bệnh viện, còn mình sống trong một ngôi nhà nhỏ bên cạnh. Thu nhập của ông, ông phân chia cho người nghèo, chỉ giữ lại đúng đủ sống.

Một buổi tối mùa đông năm ấy, một người đàn ông cao lớn, mệt mỏi, đầy bụi đường gõ cửa nhà ông. Người đó vừa bị đuổi khỏi tất cả quán trọ trong thành phố – vì là cựu tù nhân.

"Mời vào," ông giám mục nói, "ngồi sưởi ấm đi. Tối nay chúng ta dùng bữa cùng nhau. Bạn ở lại đây đêm nay nhé."

Người đàn ông đó – tên là Jean Valjean – ngạc nhiên đến mức không nói được gì.
''',
      ),
      Chapter(
        index: 1,
        title: 'Quyển I, Phần 2: Jean Valjean',
        content: '''
Jean Valjean là ai?

Cha mẹ mất sớm, ông lớn lên với người chị gái và bảy đứa cháu nhỏ. Ông làm thợ tỉa cành cây, kiếm sống qua ngày. Nhưng rồi một mùa đông khắc nghiệt, không có việc làm, một trong những đứa cháu nhỏ gần chết đói, ông đã đập vỡ kính tiệm bánh mì và lấy một ổ bánh.

Vì tội đó, ông bị kết án năm năm tù khổ sai.

Năm năm trở thành mười chín năm vì những lần bỏ trốn thất bại.

Mười chín năm địa ngục đã biến một con người bình thường thành một tên tù nguy hiểm trong mắt xã hội. Khi ra tù, không ai chịu cho ông thuê phòng, không ai cho ông làm việc. Hộ chiếu màu vàng của cựu tù nhân là dấu hiệu bị ruồng bỏ.

Đêm đó, tại nhà giám mục Myriel, lòng Jean Valjean đang đen tối như than...
''',
      ),
      Chapter(
        index: 2,
        title: 'Quyển I, Phần 3: Nến bạc và sự cứu chuộc',
        content: '''
Nửa đêm hôm đó, Jean Valjean thức giấc. Nhà giám mục ngủ bình yên. Jean Valjean đứng dậy và lấy tủ bạc của nhà thờ – những bộ đĩa bạc quý giá.

Sáng hôm sau, cảnh sát bắt ông trên đường với tang vật. Họ dẫn ông trở lại gặp giám mục.

"À, bạn trở lại rồi!" ông giám mục nói, nhìn Jean Valjean bình tĩnh. Rồi quay sang cảnh sát: "Tôi vui vì anh ấy quay lại. Nhưng tôi quên rồi – bạn ơi, tôi đã tặng cho anh đôi chân nến nữa, sao anh không lấy?"

Cảnh sát trố mắt nhìn. Jean Valjean run rẩy.

Khi cảnh sát rời đi, ông giám mục nắm tay Jean Valjean và thì thầm: "Jean Valjean, người anh em của tôi, bạn không còn thuộc về điều xấu xa nữa rồi. Tôi đã mua linh hồn của bạn bằng những chiếc đĩa bạc này. Tôi tặng nó cho Thiên Chúa."

Jean Valjean bước ra khỏi nhà giám mục, và lần đầu tiên trong mười chín năm, ông khóc...
''',
      ),
      Chapter(
        index: 3,
        title: 'Quyển II: Fantine',
        content: '''
Tám năm sau, một người đàn ông giàu có và nhân từ tên Madeleine đang điều hành một nhà máy và làm thị trưởng thành phố Montreuil-sur-Mer. Người đó chính là Jean Valjean, đã đổi tên và bắt đầu cuộc đời mới.

Nhưng trong xưởng của ông có Fantine – một người phụ nữ xinh đẹp, bất hạnh, đang bí mật gửi tiền nuôi đứa con gái nhỏ Cosette tại một gia đình khác.

Khi bị sa thải và không còn tiền, Fantine buộc phải bán tóc, bán răng, rồi bán cả bản thân mình để nuôi con. Cô ngã bệnh nặng.

Jean Valjean biết được sự thật. Ông đến bệnh viện gặp Fantine và hứa: "Tôi sẽ tìm Cosette đến bên bà. Tôi hứa với bà điều đó."

Fantine mỉm cười lần cuối cùng trong đời...
''',
      ),
      Chapter(
        index: 4,
        title: 'Quyển III: Cosette và tình phụ tử',
        content: '''
Jean Valjean đến nhà vợ chồng Thénardier – những kẻ đang nuôi Cosette như một đứa ở. Trong khi hai cô con gái nhà chủ mặc đẹp và vui chơi, Cosette nhỏ bé trong manh quần áo rách, chân không giày giữa trời đông.

Ông mua cho Cosette một con búp bê đẹp – điều mà cô bé chưa bao giờ dám mơ tới.

Rồi ông trả tiền chuộc Cosette và đưa cô bé về Paris.

Trong nhiều năm sau đó, ở căn gác nhỏ tại Paris, Jean Valjean và Cosette sống như cha con. Ông học đọc, học viết, học tất cả mọi thứ để dạy cô bé. Ông chăm sóc cô, yêu thương cô.

Nhưng thanh tra Javert – kẻ không bao giờ tha thứ – vẫn đang truy lùng...
''',
      ),
      Chapter(
        index: 5,
        title: 'Quyển IV: Tình yêu và Cách mạng',
        content: '''
Cosette lớn lên trở thành một người thiếu nữ xinh đẹp. Cô gặp Marius Pontmercy – một thanh niên nghèo nhưng đầy nhiệt huyết, tham gia cuộc cách mạng 1832.

Marius và Cosette yêu nhau. Nhưng Jean Valjean lo sợ mất đứa con gái – người duy nhất còn lại với ông.

Khi cuộc nổi dậy nổ ra tại Paris, Marius bị thương nặng trên chiến lũy. Jean Valjean, thay vì bỏ trốn, đã vào tận chiến lũy cứu Marius – cõng anh ta qua những đường hầm thoát nước tối tăm và hôi thối dưới Paris.

Ông cứu người yêu của con gái, dù điều đó có nghĩa là ông sẽ mất Cosette mãi mãi...

Và khi sắp ra đi, Jean Valjean thì thầm với Cosette: "Cha yêu con, con ơi. Được yêu thương là một điều tốt đẹp lắm. Hãy sống hạnh phúc nhé..."

Ánh nến leo lét. Jean Valjean nhắm mắt. Khuôn mặt ông thanh thản như người đã hoàn thành xong sứ mệnh của cuộc đời.
''',
      ),
    ],
  ),
];
