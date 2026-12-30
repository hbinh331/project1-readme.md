USE readme_md;

INSERT INTO BOOKS (bookID, title, author, description, cover) VALUES
(1, 'Hóa học lượng tử', 'ReadMe', 'Nhập môn hóa học lượng tử: từ lưỡng tính sóng hạt, phương trình Schrödinger đến orbital nguyên tử.', 'hoa-hoc-luong-tu.jpg'),
(2, 'Binh pháp Tôn Tử', 'Tôn Tử', 'Tác phẩm quân sự kinh điển của Trung Hoa cổ đại, bàn về cách tính toán, lập kế hoạch và giành thắng lợi.', 'binh-phap-ton-tu.jpg'),
(3, 'Kiến trúc máy tính', 'ReadMe', 'Tìm hiểu máy tính hoạt động thế nào: các thành phần chính, chu kỳ lệnh, bộ nhớ đệm và đường ống.', 'kien-truc-may-tinh.jpg'),
(4, 'Sự im lặng của bầy cừu', 'Thomas Harris', 'Giới thiệu tiểu thuyết trinh thám tâm lý về nữ học viên FBI Clarice Starling và bác sĩ Hannibal Lecter.', 'su-im-lang-cua-bay-cuu.jpg');

INSERT INTO CHAPTERS (bookID, chapterNumber, title, content) VALUES
(1, 1, 'Vì sao cần cơ học lượng tử?',
'Cuối thế kỷ 19, vật lý cổ điển giải thích rất tốt chuyển động của hành tinh, con lắc hay viên đạn. Nhưng khi áp dụng cho nguyên tử, nó cho kết quả sai.

Theo điện động lực học cổ điển, electron quay quanh hạt nhân phải liên tục phát ra bức xạ và mất năng lượng, rồi rơi vào hạt nhân gần như ngay lập tức. Thực tế thì nguyên tử lại bền vững.

Năm 1900, Max Planck đưa ra giả thuyết năng lượng được trao đổi theo từng lượng nhỏ, gọi là lượng tử, với E = hν. Trong đó h là hằng số Planck, khoảng 6,626 × 10⁻³⁴ J·s, còn ν là tần số.

Năm 1924, Louis de Broglie cho rằng mọi hạt vật chất đều có tính chất sóng, với bước sóng λ = h/p, trong đó p là động lượng. Với vật lớn, bước sóng này quá nhỏ để nhận ra. Với electron, nó cùng cỡ với kích thước nguyên tử nên không thể bỏ qua.

Hóa học lượng tử dùng các quy luật đó để giải thích cấu tạo nguyên tử, liên kết hóa học và tính chất của phân tử.'),

(1, 2, 'Phương trình Schrödinger',
'Trong cơ học lượng tử, trạng thái của một hệ được mô tả bằng hàm sóng, ký hiệu là ψ. Bản thân ψ không đo được trực tiếp, nhưng |ψ|² cho biết mật độ xác suất tìm thấy hạt tại một vị trí.

Phương trình Schrödinger không phụ thuộc thời gian có dạng gọn:

Ĥψ = Eψ

Ĥ là toán tử Hamilton, đại diện cho tổng động năng và thế năng của hệ. E là năng lượng tương ứng với trạng thái ψ.

Ví dụ đơn giản nhất là hạt trong hộp một chiều có chiều dài L. Hạt chuyển động tự do bên trong nhưng không thể ra ngoài. Giải phương trình, ta được các mức năng lượng:

E = n²h² / (8mL²), với n = 1, 2, 3, ...

Có hai điều đáng chú ý. Năng lượng chỉ nhận các giá trị rời rạc, và mức thấp nhất không bằng 0. Cả hai đều không có trong vật lý cổ điển.'),

(1, 3, 'Orbital nguyên tử và số lượng tử',
'Giải phương trình Schrödinger cho nguyên tử hydro, ta thu được các hàm sóng gọi là orbital nguyên tử. Orbital không phải quỹ đạo như đường đi của hành tinh, mà mô tả vùng không gian nơi electron có khả năng xuất hiện.

Mỗi orbital được xác định bởi ba số lượng tử:

- Số lượng tử chính n = 1, 2, 3, ... cho biết lớp electron.
- Số lượng tử phụ l nhận giá trị từ 0 đến n - 1, cho biết hình dạng. Các giá trị 0, 1, 2, 3 ứng với orbital s, p, d, f.
- Số lượng tử từ m nhận giá trị từ -l đến +l, cho biết hướng trong không gian.

Electron còn có số lượng tử spin, bằng +1/2 hoặc -1/2. Theo nguyên lý loại trừ Pauli, hai electron trong cùng một nguyên tử không thể có cả bốn số lượng tử giống nhau. Vì vậy mỗi orbital chứa tối đa hai electron.

Từ quy tắc này, ta hiểu được vì sao bảng tuần hoàn có cấu trúc như hiện nay.'),

(2, 1, 'Kế sách',
'Mở đầu tác phẩm, Tôn Tử khẳng định việc binh là chuyện hệ trọng của quốc gia, liên quan đến sống chết và tồn vong, nên không thể không xem xét kỹ.

Trước khi đánh, cần so sánh hai bên qua năm yếu tố:

- Đạo: dân có đồng lòng với người lãnh đạo hay không.
- Thiên: thời tiết, mùa và thời điểm.
- Địa: địa hình xa gần, hiểm trở hay bằng phẳng.
- Tướng: tài trí, uy tín, lòng nhân, dũng cảm và nghiêm minh.
- Pháp: tổ chức, kỷ luật và hậu cần.

Ông cũng cho rằng dùng binh là dùng mưu. Mạnh thì tỏ ra yếu, ở gần thì làm như ở xa, để đối phương phán đoán sai.

Kết luận của thiên này là ai tính toán kỹ trước khi ra trận thì nhiều khả năng thắng, ai tính toán sơ sài thì dễ thua.'),

(2, 2, 'Tác chiến',
'Thiên thứ hai bàn về cái giá của chiến tranh. Nuôi một đội quân lớn tốn kém từng ngày: lương thực, xe cộ, vũ khí và vận chuyển đường xa.

Vì vậy Tôn Tử cho rằng việc binh cốt ở thắng nhanh, không nên kéo dài. Đánh lâu thì quân mệt mỏi, vũ khí hao mòn, ngân khố cạn kiệt, và nước khác có thể thừa cơ tấn công.

Ông khuyên nên tận dụng lương thực lấy được của đối phương thay vì vận chuyển toàn bộ từ trong nước. Vận chuyển đường xa làm dân nghèo đi.

Bài học rút ra vượt khỏi chuyện quân sự: trước khi bắt đầu một việc lớn, cần tính cả chi phí để duy trì nó, không chỉ chi phí lúc khởi đầu.'),

(2, 3, 'Mưu công',
'Tôn Tử viết rằng trăm trận trăm thắng chưa phải là cách giỏi nhất. Không cần đánh mà khuất phục được đối phương mới là giỏi nhất.

Ông xếp các cách từ cao đến thấp: phá mưu kế của địch, phá liên minh của địch, đánh quân đội của địch, và cuối cùng mới là đánh thành. Đánh thành là lựa chọn bất đắc dĩ vì tốn thời gian và thiệt hại lớn.

Cuối thiên là ý nổi tiếng nhất của cả tác phẩm:

- Biết người biết ta, trăm trận không nguy.
- Không biết người mà chỉ biết ta, một trận thắng một trận thua.
- Không biết người cũng không biết ta, trận nào cũng nguy.

Nguyên văn nói là không nguy, không phải trăm trận trăm thắng như nhiều người vẫn nhớ.'),

(3, 1, 'Các thành phần của máy tính',
'Phần lớn máy tính ngày nay dựa trên mô hình von Neumann: chương trình và dữ liệu cùng nằm trong bộ nhớ, bộ xử lý lần lượt lấy lệnh ra để thực hiện.

Một máy tính gồm các thành phần chính:

- CPU: thực hiện các lệnh. Bên trong có khối điều khiển, khối tính toán số học và logic (ALU), cùng các thanh ghi.
- Bộ nhớ chính (RAM): lưu chương trình và dữ liệu đang dùng, mất nội dung khi tắt máy.
- Bộ nhớ lưu trữ: ổ SSD hoặc HDD, giữ dữ liệu lâu dài.
- Thiết bị vào ra: bàn phím, màn hình, card mạng.
- Bus: đường truyền nối các thành phần với nhau.

Khi bạn mở một chương trình, hệ điều hành nạp nó từ ổ lưu trữ vào RAM, sau đó CPU mới bắt đầu thực hiện.'),

(3, 2, 'Chu kỳ lệnh',
'CPU làm việc bằng cách lặp đi lặp lại một chu kỳ:

- Nạp lệnh: lấy lệnh tại địa chỉ ghi trong thanh ghi PC (program counter).
- Giải mã: xác định đó là lệnh gì và cần dữ liệu nào.
- Thực hiện: ALU tính toán.
- Truy cập bộ nhớ: đọc hoặc ghi dữ liệu nếu lệnh yêu cầu.
- Ghi kết quả: lưu vào thanh ghi.

Thời gian chạy của một chương trình được tính bằng công thức:

Thời gian = Số lệnh × CPI × Thời gian một chu kỳ

CPI là số chu kỳ trung bình cho một lệnh. Ví dụ, một chương trình có 1 tỷ lệnh, CPI bằng 2, chạy trên CPU 2 GHz sẽ mất 1 giây.

Công thức này cho thấy tần số cao hơn chưa chắc đã nhanh hơn, vì còn phụ thuộc số lệnh và CPI.'),

(3, 3, 'Bộ nhớ đệm và đường ống',
'CPU nhanh hơn RAM rất nhiều. Nếu lần nào cũng chờ RAM thì phần lớn thời gian CPU sẽ ngồi không. Bộ nhớ đệm (cache) là vùng nhớ nhỏ nhưng rất nhanh, nằm giữa CPU và RAM.

Cache hiệu quả nhờ tính cục bộ:

- Cục bộ thời gian: dữ liệu vừa dùng thường sẽ được dùng lại.
- Cục bộ không gian: dữ liệu nằm cạnh nhau thường được dùng cùng nhau.

Ví dụ, cache trúng 95% số lần truy cập, mỗi lần mất 1 ns, và mỗi lần trượt tốn thêm 100 ns. Thời gian truy cập trung bình là 1 + 0,05 × 100 = 6 ns, nhanh hơn nhiều so với luôn chờ RAM.

Một kỹ thuật khác là đường ống (pipeline): chia lệnh thành nhiều công đoạn và làm gối nhau, giống dây chuyền lắp ráp. Từng lệnh không nhanh hơn, nhưng số lệnh hoàn thành trong một đơn vị thời gian tăng lên.'),

(4, 1, 'Giới thiệu tác phẩm',
'Sự im lặng của bầy cừu là tiểu thuyết của nhà văn Mỹ Thomas Harris, xuất bản năm 1988. Đây là cuốn thứ hai có nhân vật Hannibal Lecter, sau Rồng đỏ ra mắt năm 1981.

Câu chuyện theo chân Clarice Starling, một học viên FBI được giao phỏng vấn Lecter, bác sĩ tâm thần thiên tài đồng thời là kẻ sát nhân đang bị giam giữ. Cấp trên của cô hy vọng Lecter có thể giúp hiểu được một kẻ giết người hàng loạt đang lẩn trốn.

Năm 1991, tác phẩm được đạo diễn Jonathan Demme chuyển thể thành phim, với Jodie Foster và Anthony Hopkins đóng chính. Phim đoạt năm giải Oscar quan trọng: phim hay nhất, đạo diễn, nam chính, nữ chính và kịch bản chuyển thể.'),

(4, 2, 'Các nhân vật chính',
'Clarice Starling: học viên FBI thông minh và kiên trì. Cô phải chứng tỏ năng lực trong một môi trường chủ yếu là nam giới, đồng thời mang theo những ký ức tuổi thơ chưa nguôi.

Hannibal Lecter: bác sĩ tâm thần lịch thiệp, uyên bác và cực kỳ nguy hiểm. Ông ta quan sát người khác rất sắc bén và chỉ đưa thông tin khi nhận lại được điều mình muốn.

Jack Crawford: người đứng đầu bộ phận Khoa học Hành vi của FBI, cũng là người giao nhiệm vụ cho Starling.

Buffalo Bill: biệt danh báo chí đặt cho kẻ sát nhân mà FBI đang truy tìm.

Sức hút của truyện nằm nhiều ở các cuộc đối thoại giữa Starling và Lecter, nơi mỗi người đều cố đọc suy nghĩ của người kia.'),

(4, 3, 'Ý nghĩa nhan đề',
'Lưu ý: phần này tiết lộ một chi tiết quan trọng của truyện.

Nhan đề bắt nguồn từ ký ức tuổi thơ của Clarice Starling. Sau khi cha mất, cô sống ở trang trại của họ hàng và một đêm tỉnh giấc vì tiếng kêu của những con cừu sắp bị giết. Cô cố cứu một con nhưng không thành.

Tiếng kêu ấy theo cô đến tận khi trưởng thành. Nó tượng trưng cho những nạn nhân mà cô chưa cứu được, và cũng là lý do sâu xa khiến cô chọn công việc này.

Vì vậy, sự im lặng của bầy cừu chính là sự bình yên mà Starling tìm kiếm: nếu cứu được một người, có lẽ tiếng kêu trong ký ức sẽ ngừng lại.');


INSERT INTO BOOKS (bookID, title, author, description, cover) VALUES
(5, 'Truyện Kiều', 'Nguyễn Du', 'Kiệt tác thơ lục bát của văn học Việt Nam, kể về cuộc đời mười lăm năm lưu lạc của Thúy Kiều.', 'truyen-kieu.jpg'),
(6, 'Hai vạn dặm dưới đáy biển', 'Jules Verne', 'Kể lại chuyến phiêu lưu của giáo sư Aronnax trên con tàu ngầm Nautilus của thuyền trưởng Nemo bí ẩn.', 'hai-van-dam-duoi-day-bien.jpg'),
(7, 'Nhập môn cơ sở dữ liệu', 'ReadMe', 'Làm quen với cơ sở dữ liệu quan hệ: bảng, khóa, câu lệnh SQL và cách chỉ mục giúp tìm kiếm nhanh.', 'nhap-mon-co-so-du-lieu.jpg'),
(8, 'Nhập môn thiên văn học', 'ReadMe', 'Từ hệ Mặt Trời đến các thiên hà xa xôi: những kiến thức đầu tiên cho người thích ngắm bầu trời.', 'nhap-mon-thien-van-hoc.jpg');

INSERT INTO CHAPTERS (bookID, chapterNumber, title, content) VALUES
(5, 1, 'Mở đầu',
'Trăm năm trong cõi người ta,
Chữ tài chữ mệnh khéo là ghét nhau.
Trải qua một cuộc bể dâu,
Những điều trông thấy mà đau đớn lòng.
Lạ gì bỉ sắc tư phong,
Trời xanh quen thói má hồng đánh ghen.
Cảo thơm lần giở trước đèn,
Phong tình cổ lục còn truyền sử xanh.
Rằng: Năm Gia Tĩnh triều Minh,
Bốn phương phẳng lặng, hai kinh vững vàng.
Có nhà viên ngoại họ Vương,
Gia tư nghĩ cũng thường thường bậc trung.
Một trai con thứ rốt lòng,
Vương Quan là chữ, nối dòng nho gia.'),

(5, 2, 'Chị em Thúy Kiều',
'Đầu lòng hai ả tố nga,
Thúy Kiều là chị, em là Thúy Vân.
Mai cốt cách, tuyết tinh thần,
Mỗi người một vẻ, mười phân vẹn mười.
Vân xem trang trọng khác vời,
Khuôn trăng đầy đặn, nét ngài nở nang.
Hoa cười ngọc thốt đoan trang,
Mây thua nước tóc, tuyết nhường màu da.
Kiều càng sắc sảo, mặn mà,
So bề tài, sắc, lại là phần hơn.
Làn thu thủy, nét xuân sơn,
Hoa ghen thua thắm, liễu hờn kém xanh.
Một hai nghiêng nước nghiêng thành,
Sắc đành đòi một, tài đành họa hai.
Thông minh vốn sẵn tính trời,
Pha nghề thi họa, đủ mùi ca ngâm.
Cung thương lầu bậc ngũ âm,
Nghề riêng ăn đứt hồ cầm một trương.
Khúc nhà tay lựa nên chương,
Một thiên bạc mệnh lại càng não nhân.
Phong lưu rất mực hồng quần,
Xuân xanh xấp xỉ tới tuần cập kê.
Êm đềm trướng rủ màn che,
Tường đông ong bướm đi về mặc ai.'),

(5, 3, 'Cảnh ngày xuân',
'Ngày xuân con én đưa thoi,
Thiều quang chín chục đã ngoài sáu mươi.
Cỏ non xanh tận chân trời,
Cành lê trắng điểm một vài bông hoa.
Thanh minh trong tiết tháng ba,
Lễ là tảo mộ, hội là đạp thanh.
Gần xa nô nức yến anh,
Chị em sắm sửa bộ hành chơi xuân.
Dập dìu tài tử giai nhân,
Ngựa xe như nước, áo quần như nêm.
Ngổn ngang gò đống kéo lên,
Thoi vàng vó rắc tro tiền giấy bay.
Tà tà bóng ngả về tây,
Chị em thơ thẩn dan tay ra về.
Bước dần theo ngọn tiểu khê,
Lần xem phong cảnh có bề thanh thanh.
Nao nao dòng nước uốn quanh,
Dịp cầu nho nhỏ cuối ghềnh bắc ngang.'),

(6, 1, 'Con quái vật ngoài khơi',
'Năm 1866, giới hàng hải xôn xao vì một chuyện lạ. Nhiều con tàu báo tin đã gặp ngoài khơi một vật thể dài, hình thoi, đôi lúc phát sáng, to và nhanh hơn bất kỳ con cá voi nào từng biết.

Người thì cho đó là một hòn đảo trôi, người lại tin là quái vật biển. Khi một con tàu chở khách bị đâm thủng, dư luận đòi phải diệt trừ nó.

Giáo sư Pierre Aronnax, nhà tự nhiên học người Pháp, cho rằng đây là một loài kỳ lân biển khổng lồ. Ông được mời lên tàu chiến Abraham Lincoln của Mỹ để tham gia cuộc săn đuổi, cùng người giúp việc trung thành Conseil và tay lao móc cừ khôi Ned Land.

Sau nhiều tháng tìm kiếm vô ích, một đêm nọ, ánh sáng kỳ lạ hiện lên giữa mặt biển đen.'),

(6, 2, 'Lên tàu Nautilus',
'Cuộc chạm trán diễn ra chớp nhoáng. Con tàu chiến bị húc mạnh, Aronnax rơi xuống biển. Conseil nhảy theo ông chủ, còn Ned Land cũng bị hất khỏi tàu.

Ba người bám được vào lưng con quái vật và nhận ra điều không ai ngờ tới: nó làm bằng thép. Đó là một con tàu ngầm.

Họ được đưa vào trong và gặp chủ nhân của nó, người tự xưng là thuyền trưởng Nemo. Ông đã cắt đứt mọi quan hệ với đất liền. Biển cho ông thức ăn, quần áo và cả nguồn năng lượng để chạy tàu bằng điện.

Nemo cho ba người được đi lại tự do trên tàu, với một điều kiện: họ sẽ không bao giờ được rời khỏi Nautilus.'),

(6, 3, 'Thế giới dưới đáy biển',
'Qua ô cửa kính lớn của phòng khách, Aronnax nhìn thấy những điều chưa nhà khoa học nào từng thấy: rừng san hô, đàn cá đủ màu sắc và xác những con tàu đắm nằm lặng lẽ dưới đáy sâu.

Ông mặc đồ lặn đi bộ dưới đáy đại dương, thăm tàn tích thành phố Atlantis và theo Nautilus đến tận Nam Cực. Con tàu suýt bị kẹt dưới băng, rồi lại phải chiến đấu với bầy mực khổng lồ.

Aronnax say mê khám phá, còn Ned Land chỉ mong được tự do. Nemo thì vẫn là một bí ẩn: lúc rộng lượng, lúc lại đầy thù hận.

Nhan đề thường bị hiểu nhầm là độ sâu. Thật ra đó là quãng đường con tàu đã đi dưới mặt nước.'),

(7, 1, 'Bảng, dòng và cột',
'Cơ sở dữ liệu quan hệ lưu thông tin trong các bảng. Mỗi bảng mô tả một loại đối tượng, ví dụ sách hoặc chương.

- Cột là một thuộc tính, như tên sách hay tác giả. Mỗi cột có một kiểu dữ liệu.
- Dòng là một đối tượng cụ thể, như một cuốn sách.

Để phân biệt các dòng, mỗi bảng có một khóa chính. Giá trị của nó không được trùng và không được để trống. Người ta thường dùng một số nguyên tự tăng, vì tên sách có thể trùng nhau.

Vì sao không ghi hết vào một bảng? Nếu mỗi chương đều lặp lại tên sách và tác giả, sửa tên tác giả sẽ phải sửa ở nhiều dòng, và rất dễ bỏ sót. Tách thành nhiều bảng giúp mỗi thông tin chỉ nằm ở một nơi.'),

(7, 2, 'Khóa ngoại và quan hệ',
'Khi dữ liệu nằm ở nhiều bảng, cần có cách nối chúng lại. Khóa ngoại là cột chứa giá trị khóa chính của một bảng khác.

Ví dụ, bảng chương có cột bookID trỏ tới bảng sách. Một cuốn sách có nhiều chương, còn mỗi chương chỉ thuộc một cuốn. Đây là quan hệ một - nhiều, và khóa ngoại luôn nằm ở phía nhiều.

Khóa ngoại còn bảo vệ dữ liệu. Hệ quản trị sẽ từ chối thêm chương cho một cuốn sách không tồn tại.

Với quan hệ nhiều - nhiều, chẳng hạn sách và thể loại, ta cần thêm một bảng trung gian. Mỗi dòng của bảng này ghi lại một cặp sách và thể loại.'),

(7, 3, 'Truy vấn và chỉ mục',
'SQL là ngôn ngữ dùng để làm việc với cơ sở dữ liệu. Bốn thao tác cơ bản nhất là SELECT để đọc, INSERT để thêm, UPDATE để sửa và DELETE để xóa.

Một câu truy vấn thường có dạng:

SELECT title FROM BOOKS WHERE author = ''Nguyễn Du'' ORDER BY title;

Câu này nghĩa là: lấy tên các cuốn sách của Nguyễn Du, sắp xếp theo tên.

Nếu bảng có hàng triệu dòng, việc dò từng dòng sẽ rất chậm. Chỉ mục giải quyết vấn đề này, giống như mục lục tra cứu ở cuối sách: tìm trong danh sách đã sắp xếp rồi đi thẳng tới đúng chỗ.

Đổi lại, chỉ mục tốn thêm dung lượng và làm việc thêm, sửa dữ liệu chậm hơn một chút. Vì vậy chỉ nên tạo cho những cột thường dùng để tìm kiếm.'),

(8, 1, 'Hệ Mặt Trời',
'Mặt Trời chiếm khoảng 99,8% khối lượng của cả hệ. Lực hấp dẫn của nó giữ cho tám hành tinh quay xung quanh.

Bốn hành tinh bên trong là Sao Thủy, Sao Kim, Trái Đất và Sao Hỏa. Chúng nhỏ và có bề mặt rắn.

Bốn hành tinh bên ngoài lớn hơn nhiều. Sao Mộc và Sao Thổ chủ yếu gồm hydro và heli. Sao Thiên Vương và Sao Hải Vương chứa nhiều nước, amoniac và metan.

Vành đai nổi tiếng của Sao Thổ không phải một khối liền. Nó gồm vô số mảnh băng và đá, từ hạt bụi đến tảng lớn cỡ ngôi nhà.

Từ năm 2006, Sao Diêm Vương được xếp vào nhóm hành tinh lùn.'),

(8, 2, 'Ánh sáng và khoảng cách',
'Khoảng cách trong vũ trụ lớn đến mức kilômét không còn tiện dùng. Các nhà thiên văn dùng năm ánh sáng, tức quãng đường ánh sáng đi được trong một năm, khoảng 9.460 tỷ kilômét.

- Ánh sáng từ Mặt Trăng đến Trái Đất mất hơn 1 giây.
- Từ Mặt Trời mất khoảng 8 phút 20 giây.
- Từ Cận Tinh, ngôi sao gần Mặt Trời nhất, mất khoảng 4,2 năm.

Điều này dẫn đến một hệ quả thú vị: nhìn càng xa là nhìn càng sâu vào quá khứ. Khi ngắm một ngôi sao cách 100 năm ánh sáng, bạn đang thấy nó của 100 năm trước.'),

(8, 3, 'Đời sống của một ngôi sao',
'Sao sinh ra từ những đám mây khí và bụi khổng lồ. Lực hấp dẫn kéo vật chất co lại, tâm đám mây nóng dần lên. Khi đủ nóng, hydro bắt đầu kết hợp thành heli và ngôi sao phát sáng.

Mặt Trời đã sáng khoảng 4,6 tỷ năm và còn đủ nhiên liệu cho chừng 5 tỷ năm nữa. Sau đó nó sẽ phình to thành sao khổng lồ đỏ, rồi co lại thành sao lùn trắng.

Những ngôi sao nặng hơn nhiều lại có cuộc đời ngắn và dữ dội. Chúng kết thúc bằng vụ nổ siêu tân tinh, để lại sao neutron hoặc lỗ đen.

Nhiều nguyên tố trong cơ thể chúng ta, như canxi trong xương và sắt trong máu, được tạo ra trong lòng các ngôi sao và khi chúng phát nổ.');