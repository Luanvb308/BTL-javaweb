use springbootweb;

insert into role(code,name) values('ADMIN','Quản trị hệ thống');
insert into role(code,name) values('USER','người dùng');

insert into user(username,password,fullname,status)
values('admin','$2a$12$AKYd605o0Bk.biP6uCOcMe6Yd0mqp45LEJXSi4y9ldy3LVXWBfS5S','admin',1);
insert into user(username,password,fullname,status)
values('nguyenvana','$2a$12$AKYd605o0Bk.biP6uCOcMe6Yd0mqp45LEJXSi4y9ldy3LVXWBfS5S','nguyen van a',1);
insert into user(username,password,fullname,status)
values('nguyenvanb','$2a$12$AKYd605o0Bk.biP6uCOcMe6Yd0mqp45LEJXSi4y9ldy3LVXWBfS5S','nguyen van b',1);

INSERT INTO user_role(user_id,role_id) VALUES (1,1);
INSERT INTO user_role(user_id,role_id) VALUES (2,2);
INSERT INTO user_role(user_id,role_id) VALUES (3,2);





INSERT INTO event_types (name) VALUES
                                   ('Nhạc sống'),
                                   ('Fan Meeting'),
                                   ('Merchandise'),
                                   ('Sân khấu & Nghệ thuật'),
                                   ('Thể thao'),
                                   ('Hội thảo & Cộng đồng'),
                                   ('Khoá học'),
                                   ('Nightlife'),
                                   ('Livestream');

INSERT INTO event (name, location, image_url, description, min_price, max_price, max_ticket, event_date, event_type_id) VALUES
                                                                                                                            ('Liveshow Sơn Tùng M-TP',
                                                                                                                             'Sân vận động Quốc gia Mỹ Đình - 1 Lê Đức Thọ, Mỹ Đình, Nam Từ Liêm, Hà Nội',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2017/07/26020200/thiet-ke-poster-su-kien-ca-nhac.jpg',
                                                                                                                             'Một đêm nhạc bùng nổ không thể bỏ lỡ dành riêng cho đại gia đình Sky và những người yêu nhạc. Liveshow Sơn Tùng M-TP tại Sân vận động Mỹ Đình hứa hẹn mang đến một sân khấu siêu hoành tráng với quy mô chưa từng có, kết hợp công nghệ âm thanh, ánh sáng và visual 3D mapping đẳng cấp quốc tế. Khán giả sẽ được cùng thần tượng "cháy" hết mình trong những bản hit tỷ view đình đám như "Lạc Trôi", "Hãy Trao Cho Anh", "Chạy Ngay Đi" cho đến những giai điệu ballad sâu lắng chạm đến trái tim. Đây không chỉ là một buổi biểu diễn, mà là hành trình nhìn lại chặng đường nghệ thuật đầy cảm hứng, đánh dấu sự trở lại ngoạn mục của ngôi sao hàng đầu V-Pop ngay tại thủ đô Hà Nội.',
                                                                                                                             1200000, 1200000, 500, '2025-12-01', 1),

                                                                                                                            ('Đêm nhạc Mỹ Linh',
                                                                                                                             'Nhà Hát Hoà Bình - 240 Đường 3 Tháng 2, Phường 12, Quận 10, Thành Phố Hồ Chí Minh',
                                                                                                                             'https://printgo.vn/uploads/media/779402/thiet-ke-poster-bang-powerpoint-5_1598862589.jpg',
                                                                                                                             'Hãy để tâm hồn bạn được vỗ về trong một đêm nhạc nồng nàn và sâu lắng cùng "giọng hát của thời gian" - Diva Mỹ Linh. Tại không gian sang trọng và ấm cúng của Nhà hát Hòa Bình, khán giả TP. HCM sẽ được du hành ngược thời gian qua những kỷ niệm đẹp nhất với các ca khúc bất hủ đã đi cùng năm tháng như "Hương Ngọc Lan", "Tóc Ngắn", "Trên Đỉnh Phù Vân". Với giọng ca đầy nội lực, kỹ thuật thanh nhạc điêu luyện nhưng vẫn giữ trọn vẹn cảm xúc chân thật, Mỹ Linh cùng ban nhạc sống sẽ mang đến những giây phút thăng hoa nghệ thuật, giúp bạn tìm lại những rung động tinh tế và bình yên nhất giữa cuộc sống bộn bề.',
                                                                                                                             800000, 800000, 400, '2025-12-05', 1),

                                                                                                                            ('Liveshow Hoàng Thùy Linh',
                                                                                                                             'Cung Văn hóa Hữu nghị Việt Xô - 91 Trần Hưng Đạo, Hoàn Kiếm, Hà Nội',
                                                                                                                             'https://apis.ezpics.vn/upload/admin/images/62/62_2023_04_20_16_11_09_9096.jpg',
                                                                                                                             'Sẵn sàng bùng nổ mọi giác quan cùng "Liveshow Hoàng Thùy Linh" – một bữa tiệc âm nhạc kết hợp nghệ thuật thị giác đầy màu sắc và sôi động bậc nhất. Nổi tiếng với tư duy âm nhạc độc đáo khi kết hợp khéo léo văn hóa dân gian Việt Nam vào các giai điệu Pop/Dance hiện đại, Hoàng Thùy Linh sẽ chiêu đãi khán giả Hà Nội một đêm diễn mãn nhãn. Bạn sẽ được thưởng thức những vũ đạo lôi cuốn, chiêm ngưỡng các bộ trang phục được thiết kế cầu kỳ và hòa mình vào những bản hit toàn cầu như "See Tình", "Gieo Quẻ". Sân khấu được đầu tư công phu hứa hẹn sẽ tái hiện một vũ trụ văn hóa vừa truyền thống, vừa thời thượng và đầy ma mị.',
                                                                                                                             1000000, 1000000, 450, '2025-12-07', 1),

                                                                                                                            ('Fan Meeting Han Sara',
                                                                                                                             'Trung tâm Văn hóa Pháp L''Espace - 24 Tràng Tiền, Hoàn Kiếm, Hà Nội',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2019/07/02105851/22.2.jpg',
                                                                                                                             'Đây là cơ hội vàng "ngàn năm có một" để các fan giao lưu trực tiếp ở cự ly gần với cô nàng ca sĩ đa tài và siêu đáng yêu Han Sara! "Fan Meeting Han Sara" được tổ chức tại không gian ấm cúng của L''Espace, là một buổi gặp gỡ thân mật dành riêng cho cộng đồng fan tại Hà Nội. Bạn sẽ được lắng nghe những chia sẻ chân thật từ đáy lòng của Han Sara về cuộc sống và sự nghiệp, tham gia các trò chơi tương tác vui nhộn để nhận quà độc quyền, và thưởng thức những màn trình diễn acoustic đặc biệt chưa từng công bố. Đừng quên mang theo máy ảnh để lưu lại những khoảnh khắc "cưng xỉu" cùng thần tượng nhé!',
                                                                                                                             500000, 500000, 300, '2025-12-10', 2),

                                                                                                                            ('Fan Meeting BTS',
                                                                                                                             'Sân vận động Quân khu 7 - 202 Hoàng Văn Thụ, Phường 2, Tân Bình, Thành Phố Hồ Chí Minh',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2017/07/26020200/thiet-ke-poster-su-kien-ca-nhac.jpg',
                                                                                                                             'Một sự kiện chấn động khiến cộng đồng ARMY Việt Nam đứng ngồi không yên! "Fan Meeting BTS" lần đầu tiên được tổ chức quy mô lớn tại TP. HCM, mang đến cơ hội không thể tin được để kết nối với các siêu sao toàn cầu. Dù đây là buổi fan meeting, quy mô và sự đầu tư về sân khấu, màn hình LED và âm thanh hứa hẹn sẽ không thua kém một concert quốc tế. Hãy chuẩn bị sẵn sàng lightstick (ARMY Bomb), thuộc lòng fanchant và cùng hàng ngàn người hâm mộ khác tạo nên một "biển tím" rực rỡ đầy cảm xúc. Cùng nhau chia sẻ tình yêu, những câu chuyện truyền cảm hứng và những khoảnh khắc quý giá với BTS ngay tại quê nhà.',
                                                                                                                             1000000, 1000000, 600, '2025-12-12', 2),

                                                                                                                            ('Fan Meeting BLACKPINK',
                                                                                                                             'Trung tâm Hội nghị Quốc gia - Phạm Hùng, Mễ Trì, Nam Từ Liêm, Hà Nội',
                                                                                                                             'https://printgo.vn/uploads/media/779402/thiet-ke-poster-bang-powerpoint-5_1598862589.jpg',
                                                                                                                             'BLACKPINK in your area! Các BLINKs Hà Nội đã sẵn sàng chưa? "Fan Meeting BLACKPINK" là dịp đặc biệt hiếm có để bạn chiêm ngưỡng nhan sắc đỉnh cao và tài năng của 4 cô gái vàng nhà YG Entertainment. Sự kiện sẽ bao gồm các phần giao lưu thân mật, phỏng vấn độc quyền về các dự án mới, chơi game tương tác cùng fan may mắn và trình diễn lại những bản hit đã làm mưa làm gió trên toàn thế giới như "DDU-DU DDU-DU", "Pink Venom". Đây là cơ hội để thấy Jisoo, Jennie, Rosé, và Lisa "bằng da bằng thịt" trong một không gian gần gũi hơn so với các buổi concert khổng lồ. Đừng bỏ lỡ cơ hội "cháy" hết mình cùng thần tượng.',
                                                                                                                             950000, 950000, 500, '2025-12-14', 2),

                                                                                                                            ('Merchandise Han Sara',
                                                                                                                             'Vincom Center Bà Triệu - 191 Bà Triệu, Lê Đại Hành, Hai Bà Trưng, Hà Nội',
                                                                                                                             'https://apis.ezpics.vn/upload/admin/images/62/62_2023_04_20_16_11_09_9096.jpg',
                                                                                                                             'Sở hữu ngay những vật phẩm độc quyền cực chất từ Han Sara! Đây là bộ sưu tập merchandise chính thức được thiết kế đặc biệt, mang đậm phong cách trẻ trung và năng động dành cho các fan. Từ những chiếc áo thun thời trang, lightstick cầm tay, photocard bộ sưu tập giới hạn cho đến các phụ kiện xinh xắn như móc khóa, túi tote, tất cả đều mang dấu ấn riêng của Han Sara. Mỗi sản phẩm không chỉ là một món đồ lưu niệm mà còn là cách tuyệt vời để thể hiện tình yêu và sự ủng hộ của bạn dành cho nữ ca sĩ. Số lượng cực kỳ có hạn, hãy nhanh tay đến điểm bán tại Hà Nội để không bỏ lỡ những item "must-have" này.',
                                                                                                                             300000, 300000, 200, '2025-12-15', 3),

                                                                                                                            ('Merchandise BTS',
                                                                                                                             'Vạn Hạnh Mall - 11 Sư Vạn Hạnh, Phường 12, Quận 10, Thành Phố Hồ Chí Minh',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2019/07/02105851/22.2.jpg',
                                                                                                                             'Tin vui cho các ARMY Sài Gòn! Bộ sưu tập merchandise chính hãng, xịn xò của BTS đã chính thức đổ bộ tại Vạn Hạnh Mall. Đây là những sản phẩm được nhập khẩu trực tiếp, đảm bảo chất lượng cao cấp và thiết kế độc quyền, từ các album mới nhất, bộ nhân vật BT21 dễ thương, cho đến các vật phẩm kỷ niệm trong các tour diễn thế giới. Dành cho các ARMY muốn sở hữu những kỷ vật quý giá để thể hiện tình yêu vô điều kiện với 7 chàng trai. Số lượng mỗi món đồ đều có hạn và dự kiến sẽ "cháy hàng" rất nhanh, vì vậy hãy đến thật sớm để chắc chắn rinh về được vật phẩm bạn yêu thích nhé!',
                                                                                                                             400000, 400000, 250, '2025-12-18', 3),

                                                                                                                            ('Merchandise BLACKPINK',
                                                                                                                             'Lotte Center Hà Nội - 54 Liễu Giai, Ngọc Khánh, Ba Đình, Hà Nội',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2017/07/26020200/thiet-ke-poster-su-kien-ca-nhac.jpg',
                                                                                                                             'Mang không khí "Born Pink" về nhà với bộ sưu tập merchandise BLACKPINK chính hãng đang được mở bán tại Hà Nội. Từ chiếc lightstick "búa hồng" biểu tượng mà mọi BLINK đều khao khát, cho đến áo hoodie thời thượng, nón kết phong cách, và bộ ảnh photobook độc quyền đẹp lung linh, tất cả đều đã sẵn sàng trên kệ. Đây là cơ hội tuyệt vời để các BLINKs sưu tầm những vật phẩm yêu thích, thể hiện cá tính thời trang và sự hâm mộ cuồng nhiệt của mình. Tất cả sản phẩm đều được kiểm duyệt kỹ càng từ YG, đảm bảo chất lượng tốt nhất. Đừng chần chừ, vì những món đồ hot nhất sẽ hết hàng trong nháy mắt!',
                                                                                                                             350000, 350000, 180, '2025-12-20', 3),

                                                                                                                            ('Kịch bản nhạc kịch Romeo & Juliet',
                                                                                                                             'Nhà hát Lớn Hà Nội - 1 Tràng Tiền, Phan Chu Trinh, Hoàn Kiếm, Hà Nội',
                                                                                                                             'https://printgo.vn/uploads/media/779402/thiet-ke-poster-bang-powerpoint-5_1598862589.jpg',
                                                                                                                             'Trải nghiệm lại câu chuyện tình yêu bi kịch nhưng vĩnh cửu và đẹp đẽ nhất mọi thời đại qua vở nhạc kịch kinh điển "Romeo & Juliet" tại thánh đường nghệ thuật Nhà hát Lớn. Với sự dàn dựng công phu, kịch bản được biên tập mới mẻ nhưng vẫn giữ nguyên giá trị văn học, cùng âm nhạc giao hưởng lay động lòng người và diễn xuất xuất thần của dàn diễn viên tài năng, vở kịch sẽ đưa khán giả Hà Nội xuyên không đến với thành Verona thơ mộng nhưng đầy rẫy hận thù gia tộc. Sân khấu được thiết kế lộng lẫy, kết hợp giữa yếu tố cổ điển Phục hưng và hơi thở hiện đại, hứa hẹn mang đến một trải nghiệm nghệ thuật sâu sắc, mãn nhãn và khó quên.',
                                                                                                                             900000, 900000, 350, '2025-12-20', 4),

                                                                                                                            ('Sân khấu nghệ thuật đường phố',
                                                                                                                             'Phố đi bộ Nguyễn Huệ - Đường Nguyễn Huệ, Bến Nghé, Quận 1, Thành Phố Hồ Chí Minh',
                                                                                                                             'https://apis.ezpics.vn/upload/admin/images/62/62_2023_04_20_16_11_09_9096.jpg',
                                                                                                                             'Hòa mình vào một không gian nghệ thuật tự do, phóng khoáng và tràn đầy năng lượng trẻ ngay tại trung tâm TP. HCM. "Sân khấu nghệ thuật đường phố" là nơi quy tụ các tài năng đa dạng từ khắp mọi nơi: từ những nhóm nhảy hip-hop điêu luyện, nghệ sĩ biểu diễn xiếc, ảo thuật gia đường phố, đến các ban nhạc hát mộc (acoustic) và các họa sĩ vẽ tranh graffiti trực tiếp. Sự kiện này mang nghệ thuật đến gần hơn với công chúng, phá vỡ mọi khoảng cách giữa người biểu diễn và khán giả. Hãy đến để tận hưởng không khí náo nhiệt, thưởng thức sự sáng tạo không giới hạn và ủng hộ nhiệt tình cho các nghệ sĩ đường phố tài năng.',
                                                                                                                             200000, 200000, 150, '2025-12-22', 4),

                                                                                                                            ('Nhạc kịch Cinderella',
                                                                                                                             'Nhà hát Tuổi Trẻ - 11 Ngô Thì Nhậm, Hai Bà Trưng, Hà Nội',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2019/07/02105851/22.2.jpg',
                                                                                                                             'Một câu chuyện cổ tích kinh điển gắn liền với tuổi thơ sẽ được tái hiện sống động trên sân khấu nhạc kịch lộng lẫy vào đúng dịp Giáng Sinh tại Hà Nội. "Nhạc kịch Cinderella" phiên bản mới sẽ làm say đắm khán giả mọi lứa tuổi với phục trang kiêu sa, sân khấu biến hình kỳ ảo, vũ đạo uyển chuyển và những giai điệu du dương được sáng tác riêng. Cùng theo chân nàng Lọ Lem hiền lành, bà tiên đỡ đầu phép thuật và chàng hoàng tử điển trai trong một đêm vũ hội kỳ diệu. Đây là món quà Giáng Sinh tuyệt vời và ý nghĩa dành cho cả gia đình và những người thân yêu, mang đến một trải nghiệm cổ tích nhiệm màu giữa đời thực.',
                                                                                                                             850000, 850000, 300, '2025-12-25', 4),

                                                                                                                            ('Giải bóng đá mùa đông',
                                                                                                                             'Sân vận động Hàng Đẫy - 9 Trịnh Hoài Đức, Cát Linh, Đống Đa, Hà Nội',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2017/07/26020200/thiet-ke-poster-su-kien-ca-nhac.jpg',
                                                                                                                             'Cùng hâm nóng bầu không khí lạnh giá của mùa đông Hà Nội với "Giải bóng đá mùa đông" đầy sôi động và kịch tính! Đây là sân chơi thể thao cộng đồng uy tín, mở cửa cho mọi lứa tuổi và trình độ, từ các đội bóng trẻ, đội văn phòng cho đến các lão tướng đam mê túc cầu. Giải đấu không chỉ là nơi tranh tài kỹ thuật, chiến thuật trên sân cỏ, mà còn là dịp tuyệt vời để rèn luyện sức khỏe, tăng cường tinh thần đồng đội và giao lưu kết bạn. Với sự cổ vũ cuồng nhiệt từ khán đài và tinh thần thi đấu fair-play, giải đấu hứa hẹn mang lại những trận cầu đẹp mắt và những bàn thắng để đời. Hãy đăng ký đội của bạn hoặc đến cổ vũ ngay!',
                                                                                                                             150000, 150000, 1000, '2025-12-25', 5),

                                                                                                                            ('Marathon quốc tế',
                                                                                                                             'Thảo Cầm Viên Sài Gòn (Cổng Lê Duẩn) - 2 Nguyễn Bỉnh Khiêm, Bến Nghé, Quận 1, Thành Phố Hồ Chí Minh',
                                                                                                                             'https://printgo.vn/uploads/media/779402/thiet-ke-poster-bang-powerpoint-5_1598862589.jpg',
                                                                                                                             'Sẵn sàng thử thách giới hạn bản thân và chinh phục những cung đường đẹp nhất TP. HCM tại giải "Marathon quốc tế" thường niên. Với quy mô hoành tráng lên đến 10.000 vận động viên chuyên nghiệp và phong trào từ trong và ngoài nước, đây là sự kiện thể thao lớn nhất trong năm của thành phố. Các cự ly thi đấu đa dạng (5km, 10km, 21km, 42km) phù hợp với mọi cấp độ thể lực. Đường chạy sẽ đi qua các địa danh biểu tượng lịch sử và hiện đại của Sài Gòn trong ánh bình minh rực rỡ. Hãy tham gia để trải nghiệm một ngày hội thể thao thực sự, vượt qua chính mình và nhận về tấm huy chương danh giá của người hoàn thành (Finisher).',
                                                                                                                             200000, 200000, 10000, '2025-12-28', 5),

                                                                                                                            ('Bóng rổ chuyên nghiệp',
                                                                                                                             'Nhà thi đấu Hoàng Mai - 104 Nguyễn An Ninh, Tương Mai, Hoàng Mai, Hà Nội',
                                                                                                                             'https://apis.ezpics.vn/upload/admin/images/62/62_2023_04_20_16_11_09_9096.jpg',
                                                                                                                             'Trải nghiệm không khí rực lửa và nghẹt thở từng giây của "Giải bóng rổ chuyên nghiệp" (VBA) ngay tại nhà thi đấu Hà Nội. Bạn sẽ được tận mắt chứng kiến những pha úp rổ (dunk) ngoạn mục, những cú ném 3 điểm chính xác đến khó tin và tinh thần thi đấu không khoan nhượng của các đội bóng hàng đầu Việt Nam. Hệ thống âm thanh cuồng nhiệt, ánh đèn sân khấu hoành tráng cùng màn trình diễn nóng bỏng của các vũ công cheerleading sẽ tạo nên một buổi tối giải trí thể thao đỉnh cao theo chuẩn quốc tế. Đừng bỏ lỡ cơ hội xem trực tiếp các ngôi sao bóng rổ và ngoại binh xuất sắc nhất thi đấu.',
                                                                                                                             120000, 120000, 800, '2025-12-30', 5),

                                                                                                                            ('Hội thảo khởi nghiệp',
                                                                                                                             'UP Co-working Space - Tầng 3, 89 Láng Hạ, Đống Đa, Hà Nội',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2019/07/02105851/22.2.jpg',
                                                                                                                             'Bạn đang ấp ủ một ý tưởng triệu đô? Hãy đến với "Hội thảo khởi nghiệp" tại Hà Nội để tìm kiếm chìa khóa biến ý tưởng đó thành hiện thực. Đây là sự kiện cộng đồng HOÀN TOÀN MIỄN PHÍ, quy tụ các nhà sáng lập thành công, các nhà đầu tư thiên thần và chuyên gia hàng đầu trong hệ sinh thái startup Việt Nam. Tại đây, bạn sẽ được lắng nghe những câu chuyện khởi nghiệp đầy cảm hứng, những bài học xương máu về gọi vốn, phát triển sản phẩm (Product-Market Fit) và chiến lược Marketing 0 đồng. Đây cũng là cơ hội vàng để networking, tìm kiếm co-founder phù hợp hoặc nhận được lời khuyên trực tiếp từ các mentor giàu kinh nghiệm.',
                                                                                                                             0, 0, 200, '2025-12-03', 6),

                                                                                                                            ('Workshop cộng đồng thiết kế',
                                                                                                                             'Dreamplex Coworking Space - 21 Nguyễn Trung Ngạn, Bến Nghé, Quận 1, Thành Phố Hồ Chí Minh',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2017/07/26020200/thiet-ke-poster-su-kien-ca-nhac.jpg',
                                                                                                                             'Một sự kiện sáng tạo miễn phí và bổ ích dành riêng cho cộng đồng designer trẻ tại TP. HCM. "Workshop cộng đồng thiết kế" là không gian cởi mở để bạn cập nhật các xu hướng thiết kế mới nhất về UI/UX, Graphic Design, Branding và Kiểu chữ (Typography). Các Art Director và Senior Designer đầu ngành sẽ chia sẻ kinh nghiệm thực chiến, các "tips & tricks" sử dụng công cụ (như Figma, Adobe CC, AI Tools) và cách xây dựng một portfolio ấn tượng để chinh phục nhà tuyển dụng. Hãy nhớ mang theo laptop của bạn để cùng thực hành tại chỗ và nhận feedback trực tiếp. Đây là cơ hội tuyệt vời để học hỏi, nâng cao tay nghề và kết nối với những người cùng đam mê.',
                                                                                                                             0, 0, 150, '2025-12-06', 6),

                                                                                                                            ('Hội thảo Marketing Online',
                                                                                                                             'Toong Co-working Space - 8 Tràng Thi, Hàng Trống, Hoàn Kiếm, Hà Nội',
                                                                                                                             'https://printgo.vn/uploads/media/779402/thiet-ke-poster-bang-powerpoint-5_1598862589.jpg',
                                                                                                                             'Thế giới digital thay đổi chóng mặt mỗi ngày, bạn đã cập nhật kịp chưa? "Hội thảo Marketing Online" (sự kiện vào cửa tự do) sẽ mang đến cho bạn cái nhìn toàn cảnh và những kiến thức thực chiến mới nhất về SEO, Google Ads, Social Media Marketing (TikTok, Facebook), và Chiến lược Nội dung (Content Strategy). Các diễn giả là những chuyên gia marketing dày dạn kinh nghiệm từ các Agency lớn sẽ chia sẻ các case study thực tế, giới thiệu các công cụ hỗ trợ hiệu quả và cách tối ưu hóa ngân sách quảng cáo để đạt ROI cao nhất. Sự kiện phù hợp cho chủ doanh nghiệp nhỏ, marketer in-house, freelancer và cả sinh viên muốn dấn thân vào ngành.',
                                                                                                                             0, 0, 180, '2025-12-09', 6),

                                                                                                                            ('Khóa học lập trình Java',
                                                                                                                             'Tòa nhà FPT - 17 Duy Tân, Dịch Vọng Hậu, Cầu Giấy, Hà Nội',
                                                                                                                             'https://apis.ezpics.vn/upload/admin/images/62/62_2023_04_20_16_11_09_9096.jpg',
                                                                                                                             'Nắm vững một trong những ngôn ngữ lập trình mạnh mẽ và phổ biến nhất thế giới với "Khóa học lập trình Java" chuyên sâu. Chương trình học được thiết kế bài bản, đi từ những kiến thức căn bản (Java Core, OOP) đến các framework nâng cao đang được doanh nghiệp săn đón (Spring Framework, JPA, Spring Boot, Microservices). Khóa học phù hợp cho cả người mới bắt đầu (zero-knowledge) và những lập trình viên muốn chuyển đổi ngôn ngữ hoặc nâng cao kỹ năng. Đặc biệt, khóa học tập trung tối đa vào thực hành qua các dự án thực tế (Project-based learning), giúp bạn xây dựng portfolio vững chắc. Đây là bước đệm hoàn hảo để bạn theo đuổi sự nghiệp Backend Developer chuyên nghiệp với mức lương hấp dẫn.',
                                                                                                                             1000000, 1000000, 50, '2025-12-08', 7),

                                                                                                                            ('Khóa học Photoshop',
                                                                                                                             'Arena Multimedia - 212 Nguyễn Đình Chiểu, Phường 6, Quận 3, Thành Phố Hồ Chí Minh',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2019/07/02105851/22.2.jpg',
                                                                                                                             'Giải phóng sức sáng tạo tiềm ẩn của bạn với "Khóa học Photoshop" từ cơ bản đến nâng cao. Khóa học này sẽ hướng dẫn bạn làm chủ phần mềm chỉnh sửa ảnh số 1 thế giới, từ việc làm quen với các công cụ cơ bản như layer, mask, blend mode cho đến các kỹ thuật retouch chân dung chuyên nghiệp, thiết kế banner quảng cáo, poster và nghệ thuật cắt ghép (manipulation). Dù bạn là người mới hoàn toàn hay muốn hệ thống hóa lại kiến thức, khóa học với giáo trình chuẩn quốc tế và bài tập thực hành phong phú sẽ giúp bạn tự tin sử dụng Photoshop cho công việc và sở thích. Học thiết kế ngay hôm nay để tạo ra những tác phẩm thị giác ấn tượng!',
                                                                                                                             500000, 500000, 40, '2025-12-11', 7),

                                                                                                                            ('Khóa học Illustrator',
                                                                                                                             'Green Academy - 148 Nguyễn Trãi, Thượng Đình, Thanh Xuân, Hà Nội',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2017/07/26020200/thiet-ke-poster-su-kien-ca-nhac.jpg',
                                                                                                                             'Làm chủ nghệ thuật thiết kế đồ họa vector với "Khóa học Adobe Illustrator cơ bản". Khóa học này tại Hà Nội được thiết kế đặc biệt để dạy bạn cách sử dụng Pen Tool thành thạo, tư duy về hình khối, cách tạo logo chuyên nghiệp, vẽ icon, minh họa nhân vật và thiết kế các ấn phẩm in ấn (namecard, brochure, standee). Với phương pháp học trực quan, thực hành 100% tại phòng máy hiện đại cùng sự hướng dẫn "cầm tay chỉ việc" tận tình của giảng viên, bạn sẽ nhanh chóng nắm bắt được tư duy thiết kế và kỹ năng phần mềm. Đây là khóa học nền tảng bắt buộc cho bất kỳ ai muốn theo đuổi con đường thiết kế đồ họa 2D chuyên nghiệp.',
                                                                                                                             450000, 450000, 35, '2025-12-13', 7),

                                                                                                                            ('Party Nightlife Hà Nội',
                                                                                                                             '1900 Le Théâtre - 8 Tạ Hiện, Hàng Buồm, Hoàn Kiếm, Hà Nội',
                                                                                                                             'https://printgo.vn/uploads/media/779402/thiet-ke-poster-bang-powerpoint-5_1598862589.jpg',
                                                                                                                             'Trải nghiệm một đêm không ngủ và bùng nổ năng lượng với "Party Nightlife Hà Nội" tại tụ điểm giải trí hot nhất thủ đô. Sự kiện là sự kết hợp hoàn hảo giữa âm nhạc điện tử (EDM, House, Tech House) sôi động được mix bởi các DJ hàng đầu Việt Nam, hệ thống ánh sáng laser huyền ảo đẳng cấp club quốc tế và menu đồ uống pha chế (cocktail, mixset) vô cùng đặc sắc. Đây là nơi lý tưởng để bạn "xõa" hết mình sau những ngày làm việc căng thẳng, gặp gỡ những người bạn mới đầy phong cách và đắm mình trong không khí lễ hội cuồng nhiệt. Hãy lên đồ thật "cháy" và sẵn sàng cho một đêm tiệc tùng đáng nhớ tại trái tim phố cổ Hà Nội.',
                                                                                                                             300000, 300000, 200, '2025-12-14', 8),

                                                                                                                            ('Party Nightlife TP. HCM',
                                                                                                                             'Chill Skybar - Tầng 26 AB Tower, 76A Lê Lai, Quận 1, Thành Phố Hồ Chí Minh',
                                                                                                                             'https://apis.ezpics.vn/upload/admin/images/62/62_2023_04_20_16_11_09_9096.jpg',
                                                                                                                             'Khám phá cuộc sống về đêm đẳng cấp và sôi động của Sài Gòn tại "Party Nightlife TP. HCM" trên quán bar tầng thượng (rooftop) nổi tiếng nhất thành phố. Sự kiện hứa hẹn một đêm tiệc tùng thượng lưu với tầm nhìn panorama tuyệt đẹp bao trọn ánh đèn thành phố. Âm nhạc đa dạng từ House, Techno đến Hip-hop thời thượng sẽ được trình diễn bởi dàn DJ khách mời quốc tế đặc biệt. Không gian sang trọng, dịch vụ VIP chuyên nghiệp và những ly cocktail sáng tạo sẽ mang đến cho bạn một trải nghiệm giải trí đỉnh cao không thể chối từ. Đây là địa điểm lý tưởng để giao lưu, thư giãn và tận hưởng nhịp đập hối hả của thành phố không bao giờ ngủ.',
                                                                                                                             350000, 350000, 250, '2025-12-17', 8),

                                                                                                                            ('Nightlife EDM Party',
                                                                                                                             'Công viên Yên Sở - Gamuda City, Hoàng Mai, Hà Nội',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2019/07/02105851/22.2.jpg',
                                                                                                                             'Một cơn lốc âm nhạc điện tử EDM sắp sửa đổ bộ và rung chuyển Hà Nội! "Nightlife EDM Party" là lễ hội âm nhạc ngoài trời quy mô lớn dành riêng cho các raver thực thụ. Với sự góp mặt của dàn line-up "khủng" gồm các DJ tên tuổi trong Top 100 DJ Mag thế giới và các tài năng trong nước, cùng hệ thống âm thanh công suất lớn và hiệu ứng visual, pháo hoa mãn nhãn, bữa tiệc này sẽ khiến bạn không thể đứng yên dù chỉ một giây. Hãy chuẩn bị tinh thần và thể lực để "quẩy" xuyên đêm cùng những giai điệu Vinahouse, Trance, Bigroom và Hardstyle bùng nổ. Cùng nhau giơ tay lên cao và cảm nhận từng nhịp bass mạnh mẽ lan tỏa trong lồng ngực.',
                                                                                                                             400000, 400000, 300, '2025-12-19', 8),

                                                                                                                            ('Livestream Han Sara Concert',
                                                                                                                             'Nền tảng Livestream Trực tuyến - Zoom / YouTube Live',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2017/07/26020200/thiet-ke-poster-su-kien-ca-nhac.jpg',
                                                                                                                             'Bạn ở xa hoặc không thể đến xem trực tiếp? Đừng lo lắng! "Livestream Han Sara Concert" sẽ mang toàn bộ không khí sôi động của buổi biểu diễn đến tận phòng khách nhà bạn. Với công nghệ livestream chất lượng cao, hình ảnh full HD sắc nét, âm thanh sống động và nhiều góc quay độc quyền (multi-cam) bao quát toàn sân khấu và hậu trường, bạn sẽ không bỏ lỡ bất kỳ khoảnh khắc đáng yêu nào của Han Sara. Hơn nữa, đây là sự kiện online MIỄN PHÍ, cho phép bạn tương tác trực tiếp với các fan khác qua khung chat thời gian thực và tham gia các mini-game dự đoán thú vị chỉ có trên sóng livestream. Hãy chuẩn bị đồ ăn vặt yêu thích và thưởng thức concert một cách thoải mái nhất ngay tại nhà.',
                                                                                                                             0, 0, 10000, '2025-12-20', 9),

                                                                                                                            ('Livestream BTS Fan Meeting',
                                                                                                                             'Nền tảng Weverse & YouTube Live Official',
                                                                                                                             'https://printgo.vn/uploads/media/779402/thiet-ke-poster-bang-powerpoint-5_1598862589.jpg',
                                                                                                                             'Dành tặng riêng cho các ARMY ở xa không có điều kiện có mặt tại TP. HCM! Buổi "Livestream BTS Fan Meeting" (hoàn toàn miễn phí) sẽ phát sóng trực tiếp toàn bộ diễn biến của sự kiện, từ phần thảm đỏ, giao lưu, chơi game cho đến các màn trình diễn đặc biệt. Bạn sẽ được xem cận cảnh những biểu cảm đáng yêu "siêu cấp" của 7 thành viên qua ống kính chất lượng cao, nghe rõ từng lời chia sẻ đầy cảm xúc và cảm nhận không khí cuồng nhiệt như đang hòa mình giữa biển người tại sân vận động. Đừng quên chuẩn bị sẵn lightstick để "quẩy" tại nhà và tham gia bình luận sôi nổi để thể hiện tình yêu to lớn của bạn với BTS. Đây là cơ hội tuyệt vời để kết nối với cộng đồng ARMY toàn cầu.',
                                                                                                                             0, 0, 10000, '2025-12-23', 9),

                                                                                                                            ('Livestream BLACKPINK Concert',
                                                                                                                             'Nền tảng YouTube Premium Live',
                                                                                                                             'https://apis.ezpics.vn/upload/admin/images/62/62_2023_04_20_16_11_09_9096.jpg',
                                                                                                                             'Trải nghiệm không khí concert "Born Pink" đẳng cấp thế giới ngay tại không gian riêng tư của bạn với "Livestream BLACKPINK Concert". Sự kiện trực tuyến miễn phí này sẽ mang đến cho bạn những màn trình diễn đỉnh cao, sân khấu dàn dựng công phu và thần thái quyến rũ, sang chảnh của 4 cô gái vàng. Với công nghệ truyền dẫn hiện đại và nhiều góc quay đa dạng, từ toàn cảnh sân vận động cho đến cận mặt từng thành viên (fancam mode), bạn sẽ cảm nhận được trọn vẹn năng lượng bùng nổ của buổi diễn. Hãy tham gia cùng hàng ngàn BLINKs khác trên toàn thế giới, cùng nhau fanchant trực tuyến và tận hưởng bữa tiệc âm nhạc thị giác đỉnh cao này mà không cần phải chen chúc.',
                                                                                                                             0, 0, 10000, '2025-12-25', 9),

                                                                                                                            ('Liveshow Bích Phương',
                                                                                                                             'Trung tâm Hội nghị Quốc gia - Cổng số 1, Đại lộ Thăng Long, Mễ Trì, Nam Từ Liêm, Hà Nội',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2019/07/02105851/22.2.jpg',
                                                                                                                             'Một đêm nhạc "đu đưa" đầy cảm xúc và bất ngờ cùng thánh nữ nhạc sầu Bích Phương. Nổi tiếng với những bản hit "triệu view" bắt tai và khả năng "kể chuyện" bằng âm nhạc đầy lôi cuốn, Bích Phương sẽ mang đến một không gian âm nhạc đa sắc thái: vừa sâu lắng, da diết với ballad, vừa hài hước, duyên dáng trong phần giao lưu, lại vừa quyến rũ, sôi động với các bản phối EDM. Khán giả Hà Nội sẽ được thưởng thức live những ca khúc quen thuộc như "Bùa Yêu", "Đi Đu Đưa Đi", "Gửi Anh Xa Nhớ". Đêm nhạc được dàn dựng công phu hứa hẹn sẽ là một trải nghiệm giải trí "trên cả tuyệt vời" với âm nhạc chất lượng cao và những tràng cười sảng khoái.',
                                                                                                                             700000, 700000, 400, '2025-12-02', 1),

                                                                                                                            ('Fan Meeting Mỹ Tâm',
                                                                                                                             'Nhà thi đấu Nguyễn Du - 116 Nguyễn Du, Phường Bến Thành, Quận 1, Thành Phố Hồ Chí Minh',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2017/07/26020200/thiet-ke-poster-su-kien-ca-nhac.jpg',
                                                                                                                             'Buổi gặp gỡ được mong chờ nhất trong năm của cộng đồng fan "Họa mi tóc nâu" đã chính thức trở lại! "Fan Meeting Mỹ Tâm" tại TP. HCM không chỉ đơn thuần là một buổi biểu diễn ca nhạc, mà là một không gian cực kỳ ấm cúng và gần gũi để "chị Đẹp" giao lưu, tâm sự những chuyện chưa kể và chơi game "lầy lội" cùng người hâm mộ lâu năm. Khán giả sẽ được nghe những chia sẻ độc quyền về cuộc sống, các dự án nghệ thuật sắp tới và thưởng thức những ca khúc ngẫu hứng được yêu cầu ngay tại chỗ. Đây là dịp hiếm có để bạn thể hiện tình cảm, tặng quà và kết nối trực tiếp với một trong những tượng đài âm nhạc được yêu mến nhất Việt Nam.',
                                                                                                                             900000, 900000, 500, '2025-12-04', 2),

                                                                                                                            ('Merchandise Mỹ Tâm',
                                                                                                                             'Vincom Mega Mall Royal City - 72A Nguyễn Trãi, Thượng Đình, Thanh Xuân, Hà Nội',
                                                                                                                             'https://printgo.vn/uploads/media/779402/thiet-ke-poster-bang-powerpoint-5_1598862589.jpg',
                                                                                                                             'Cơ hội vàng để sở hữu ngay các vật phẩm chính hãng từ "Họa mi tóc nâu" Mỹ Tâm. Bộ sưu tập "Merchandise Mỹ Tâm" đặc biệt bao gồm áo thun in hình nghệ thuật, album CD/DVD có chữ ký tươi, ly sứ, túi vải canvas và nhiều vật phẩm lưu niệm xinh xắn khác. Tất cả đều được thiết kế tinh tế, chất liệu cao cấp và mang đậm dấu ấn cá nhân cũng như phong cách âm nhạc của chị Đẹp. Đây là những sản phẩm độc quyền, được sản xuất với số lượng giới hạn (Limited Edition), là món quà tinh thần không thể thiếu cho bất kỳ fan chân chính nào. Hãy đến ngay điểm bán pop-up tại Hà Nội để thể hiện tình yêu và sự ủng hộ bền bỉ của bạn dành cho Mỹ Tâm nhé.',
                                                                                                                             350000, 350000, 250, '2025-12-06', 3),

                                                                                                                            ('Sân khấu kịch Lửa',
                                                                                                                             'Sân khấu Kịch Idecaf - 28 Lê Thánh Tôn, Bến Nghé, Quận 1, Thành Phố Hồ Chí Minh',
                                                                                                                             'https://apis.ezpics.vn/upload/admin/images/62/62_2023_04_20_16_11_09_9096.jpg',
                                                                                                                             'Một vở kịch tâm lý xã hội hiện đại đầy gai góc và sâu sắc, hứa hẹn sẽ lấy đi nước mắt của khán giả ngay từ những màn đầu tiên. "Sân khấu kịch Lửa" xoay quanh những xung đột âm ỉ trong một gia đình gia giáo, những mâu thuẫn thế hệ không thể hàn gắn và hành trình đau đớn để tìm lại giá trị đích thực của bản thân mỗi người. Với kịch bản chặt chẽ, lời thoại thấm thía và diễn xuất bùng nổ, chân thật của dàn diễn viên gạo cội làng kịch nói Sài Gòn, vở kịch sẽ đưa bạn đi qua nhiều cung bậc cảm xúc: từ căng thẳng, nghẹt thở, day dứt cho đến vỡ òa xúc động. Đây chắc chắn là một tác phẩm nghệ thuật sân khấu đáng xem và đáng suy ngẫm tại TP. HCM.',
                                                                                                                             800000, 800000, 300, '2025-12-08', 4),

                                                                                                                            ('Giải quần vợt TP. HCM',
                                                                                                                             'CLB Quần vợt Lan Anh - 291 Cách Mạng Tháng 8, Phường 12, Quận 10, Thành Phố Hồ Chí Minh',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2019/07/02105851/22.2.jpg',
                                                                                                                             'Đến và chứng kiến những trận cầu nảy lửa, kịch tính tại "Giải quần vợt TP. HCM mở rộng" được tổ chức hàng năm. Giải đấu quy tụ sự tham gia của các tay vợt hạt giống hàng đầu trong nước và các khách mời quốc tế, tranh tài quyết liệt ở các nội dung đơn nam, đơn nữ và đôi nam nữ. Khán giả sẽ được mãn nhãn với những cú giao bóng sấm sét (ace), những pha cứu bóng ngoạn mục, những cú smash uy lực và những loạt tie-break căng thẳng đến nghẹt thở. Đây là sự kiện thể thao không thể bỏ lỡ cho những người yêu thích bộ môn banh nỉ, mang đến không khí thi đấu chuyên nghiệp và sôi động ngay tại trung tâm TP. HCM.',
                                                                                                                             200000, 200000, 500, '2025-12-10', 5),

                                                                                                                            ('Hội thảo tài chính cá nhân',
                                                                                                                             'Khách sạn Meliá Hanoi - 44 Lý Thường Kiệt, Trần Hưng Đạo, Hoàn Kiếm, Hà Nội',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2017/07/26020200/thiet-ke-poster-su-kien-ca-nhac.jpg',
                                                                                                                             'Làm chủ đồng tiền và kiểm soát tương lai tài chính của bạn ngay hôm nay! "Hội thảo tài chính cá nhân" (sự kiện miễn phí) là nơi các chuyên gia tài chính, hoạch định gia hàng đầu chia sẻ những kiến thức thực tiễn và dễ hiểu nhất về quản lý chi tiêu, tiết kiệm thông minh, các kênh đầu tư hiệu quả (chứng khoán, chứng chỉ quỹ, bất động sản) và cách lập kế hoạch nghỉ hưu an nhàn. Bạn sẽ học được cách xây dựng một ngân sách cá nhân hiệu quả, hiểu rõ về sức mạnh của lãi suất kép và cách tránh xa các bẫy tài chính lừa đảo thường gặp. Sự kiện đặc biệt hữu ích cho các bạn trẻ mới đi làm và những gia đình trẻ muốn xây dựng nền tảng tài chính vững chắc.',
                                                                                                                             0, 0, 200, '2025-12-12', 6),

                                                                                                                            ('Khóa học Python nâng cao',
                                                                                                                             'Đại học Khoa học Tự nhiên - 227 Nguyễn Văn Cừ, Phường 4, Quận 5, Thành Phố Hồ Chí Minh',
                                                                                                                             'https://printgo.vn/uploads/media/779402/thiet-ke-poster-bang-powerpoint-5_1598862589.jpg',
                                                                                                                             'Đưa kỹ năng lập trình Python của bạn lên một tầm cao mới với "Khóa học Python nâng cao" chuyên biệt tại TP. HCM. Được thiết kế dành riêng cho các lập trình viên đã có kinh nghiệm nền tảng, chương trình đào sâu vào các chủ đề phức tạp như lập trình bất đồng bộ (asyncio), tối ưu hóa hiệu năng code, xử lý dữ liệu lớn (Data Science), xây dựng mô hình Machine Learning, hoặc phát triển Web Backend hiệu năng cao với Django/FastAPI. Với các bài giảng chuyên sâu từ các Senior Developer và dự án thực tế đầy thách thức, khóa học sẽ trang bị cho bạn những vũ khí công nghệ mạnh mẽ nhất để giải quyết các bài toán khó và thăng tiến nhanh chóng trong sự nghiệp IT.',
                                                                                                                             1200000, 1200000, 30, '2025-12-15', 7),

                                                                                                                            ('Nightlife Jazz Party',
                                                                                                                             'Binh Minh''s Jazz Club - 1 Tràng Tiền, Phan Chu Trinh, Hoàn Kiếm, Hà Nội',
                                                                                                                             'https://apis.ezpics.vn/upload/admin/images/62/62_2023_04_20_16_11_09_9096.jpg',
                                                                                                                             'Tạm gác lại những ồn ào phố thị và đắm chìm trong những giai điệu du dương, đầy ngẫu hứng của nhạc Jazz đích thực. "Nightlife Jazz Party" tại câu lạc bộ Jazz nổi tiếng nhất Hà Nội là một trải nghiệm âm nhạc tinh tế, sang trọng và đầy cảm xúc. Bạn sẽ được thưởng thức màn trình diễn live tuyệt vời của các ban nhạc Jazz và nghệ sĩ Saxophone tài năng, trong một không gian cổ điển ấm cúng với ánh đèn vàng dịu nhẹ, ly rượu vang nồng nàn và những câu chuyện phiếm không đầu không cuối. Đây là nơi lý tưởng để thư giãn tâm hồn sau một ngày dài làm việc, dành cho một buổi hẹn hò lãng mạn, hoặc đơn giản là để trái tim được phiêu du tự do cùng âm nhạc.',
                                                                                                                             400000, 400000, 150, '2025-12-16', 8),

                                                                                                                            ('Livestream K-Drama Fan Meeting',
                                                                                                                             'Nền tảng Họp trực tuyến Google Meet',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2019/07/02105851/22.2.jpg',
                                                                                                                             'Cơ hội có một không hai để gặp gỡ dàn diễn viên chính (Main Cast) của bộ phim K-Drama bom tấn đang "làm mưa làm gió" khắp châu Á hiện nay qua sự kiện livestream độc quyền miễn phí này. Bạn sẽ được xem các diễn viên yêu thích chia sẻ những câu chuyện hậu trường "dở khóc dở cười" chưa từng tiết lộ, tham gia chơi các trò chơi tương tác vui nhộn và xem họ tái hiện lại những cảnh phim kinh điển ngay trên sóng trực tiếp. Đặc biệt, đây là cơ hội để bạn đặt câu hỏi trực tiếp cho thần tượng của mình qua khung chat và cảm nhận sự thân thiện, đáng yêu của họ. Đừng bỏ lỡ cơ hội "đu idol" Hàn Quốc cực chất ngay tại nhà nhé!',
                                                                                                                             0, 0, 5000, '2025-12-18', 9),

                                                                                                                            ('Liveshow Ngô Kiến Huy',
                                                                                                                             'Sân khấu Nhạc Lan Anh - 291 Cách Mạng Tháng 8, Phường 12, Quận 10, Thành Phố Hồ Chí Minh',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2017/07/26020200/thiet-ke-poster-su-kien-ca-nhac.jpg',
                                                                                                                             'Chàng Bắp đa tài Ngô Kiến Huy sẽ mang đến một đêm nhạc đa sắc màu và bùng nổ cảm xúc tại TP. HCM. Khán giả sẽ được thưởng thức một "menu" âm nhạc vô cùng phong phú: từ những bản ballad "lụi tim" đã làm nên tên tuổi như "Giả Vờ Yêu", đến những ca khúc dance pop sôi động bắt trend, và tất nhiên không thể thiếu những màn tấu hài duyên dáng, hóm hỉnh đặc trưng của anh chàng. Với sự đầu tư mạnh tay về dàn dựng sân khấu, vũ đoàn và dàn khách mời đặc biệt là những người bạn thân thiết trong nghề, liveshow hứa hẹn sẽ là một bữa tiệc âm nhạc giải trí trọn vẹn, đầy ắp tiếng cười và những khoảnh khắc đáng nhớ.',
                                                                                                                             650000, 650000, 300, '2025-12-20', 1),

                                                                                                                            ('Fan Meeting Erik',
                                                                                                                             'Rạp chiếu phim Quốc gia (Phòng Event) - 87 Láng Hạ, Chợ Dừa, Đống Đa, Hà Nội',
                                                                                                                             'https://printgo.vn/uploads/media/779402/thiet-ke-poster-bang-powerpoint-5_1598862589.jpg',
                                                                                                                             'Gặp gỡ "Hoàng tử Ballad" Erik trong một buổi fan meeting vô cùng ấm cúng và thân mật được tổ chức tại Hà Nội. Đây là dịp đặc biệt để cộng đồng fan (SeaSea) được giao lưu trực tiếp, lắng nghe Erik trải lòng về hành trình âm nhạc đầy chông gai nhưng cũng đầy vinh quang và những dự định táo bạo trong tương lai. Bạn sẽ được thưởng thức live giọng hát live như nuốt đĩa qua những bản hit đình đám như "Sau Tất Cả", "Chạm Đáy Nỗi Đau" trong một không gian mộc mạc, gần gũi. Ngoài ra, các trò chơi tương tác vui nhộn và phần Q&A trả lời thắc mắc của fan hứa hẹn sẽ mang lại nhiều tiếng cười và những kỷ niệm khó quên.',
                                                                                                                             500000, 500000, 250, '2025-12-22', 2),

                                                                                                                            ('Merchandise Erik',
                                                                                                                             'Crescent Mall - 101 Tôn Dật Tiên, Tân Phú, Quận 7, Thành Phố Hồ Chí Minh',
                                                                                                                             'https://apis.ezpics.vn/upload/admin/images/62/62_2023_04_20_16_11_09_9096.jpg',
                                                                                                                             'Bộ sưu tập merchandise chính thức và mới nhất của Erik đã chính thức cập bến Crescent Mall TP. HCM. Các sản phẩm được đội ngũ của Erik thiết kế độc quyền, chăm chút tỉ mỉ từng chi tiết, thể hiện trọn vẹn tinh thần âm nhạc và gu thẩm mỹ của nam ca sĩ. Bộ sưu tập bao gồm áo phông graphic cực chất, nón kết thời trang, túi tote tiện dụng và bộ photocard long lanh. Đây là cách tuyệt vời và thiết thực nhất để các SeaSea thể hiện sự ủng hộ của mình và sở hữu những vật phẩm "chính chủ" xịn xò từ thần tượng. Số lượng sản phẩm có hạn, hãy nhanh chân đến ngay điểm bán để không bỏ lỡ cơ hội sở hữu nhé!',
                                                                                                                             300000, 300000, 200, '2025-12-24', 3),

                                                                                                                            ('Sân khấu Cải Lương',
                                                                                                                             'Rạp Đại Nam - 89 Phố Huế, Ngô Thì Nhậm, Hai Bà Trưng, Hà Nội',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2019/07/02105851/22.2.jpg',
                                                                                                                             'Một đêm thưởng thức nghệ thuật truyền thống Cải Lương đặc sắc và giàu cảm xúc ngay giữa lòng Hà Nội. Vở diễn được dàn dựng công phu, quy tụ các nghệ sĩ ưu tú, nghệ sĩ nhân dân gạo cội của làng kịch hát dân tộc, hứa hẹn tái hiện sống động những trích đoạn kinh điển và những vở tuồng xã hội nổi tiếng một thời. Đây là cơ hội quý báu để khán giả thủ đô, đặc biệt là thế hệ trẻ, tiếp cận, cảm nhận và hiểu thêm về vẻ đẹp tinh hoa của bộ môn nghệ thuật sân khấu dân tộc. Hãy đến để lắng đọng tâm hồn cùng những câu hò, điệu lý mượt mà, những làn điệu vọng cổ mùi mẫn và những câu chuyện nhân văn sâu sắc về tình người.',
                                                                                                                             600000, 600000, 200, '2025-12-26', 4),

                                                                                                                            ('Giải Vô địch bơi lội',
                                                                                                                             'Hồ bơi Yết Kiêu - 1 Nguyễn Thị Minh Khai, Bến Nghé, Quận 1, Thành Phố Hồ Chí Minh',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2017/07/26020200/thiet-ke-poster-su-kien-ca-nhac.jpg',
                                                                                                                             'Đến và chứng kiến những "kình ngư" hàng đầu quốc gia tranh tài quyết liệt tại "Giải Vô địch bơi lội các nhóm tuổi". Tại hồ bơi tiêu chuẩn quốc tế, các vận động viên xuất sắc nhất sẽ thi đấu nỗ lực ở nhiều cự ly và kiểu bơi khác nhau (bơi tự do, bơi ếch, bơi ngửa, bơi bướm) để giành lấy tấm huy chương vàng danh giá và phá vỡ các kỷ lục quốc gia. Đây là cơ hội tuyệt vời để bạn chiêm ngưỡng kỹ thuật bơi lội đỉnh cao, tốc độ rẽ nước đáng kinh ngạc và cảm nhận không khí thi đấu thể thao đầy cạnh tranh, lành mạnh. Hãy đến cổ vũ tinh thần cho các vận động viên trẻ và tiếp thêm lửa cho nền thể thao nước nhà.',
                                                                                                                             150000, 150000, 300, '2025-12-28', 5),

                                                                                                                            ('Hội thảo giáo dục',
                                                                                                                             'Khách sạn Hilton Hanoi Opera - 1 Lê Thánh Tông, Phan Chu Trinh, Hoàn Kiếm, Hà Nội',
                                                                                                                             'https://printgo.vn/uploads/media/779402/thiet-ke-poster-bang-powerpoint-5_1598862589.jpg',
                                                                                                                             'Một hội thảo chuyên đề miễn phí và vô cùng bổ ích dành cho quý phụ huynh và các em học sinh đang quan tâm đến các xu hướng giáo dục hiện đại trong kỷ nguyên số. Sự kiện sẽ bao gồm các bài tham luận chuyên sâu về phương pháp học tập chủ động, tầm quan trọng cốt lõi của giáo dục STEM/STEAM, và các bí quyết săn học bổng du học tại các trường đại học danh tiếng. Các chuyên gia giáo dục uy tín và các cựu du học sinh xuất sắc sẽ chia sẻ kinh nghiệm thực tế, lộ trình chuẩn bị hồ sơ và giải đáp mọi thắc mắc của phụ huynh. Đây là cơ hội tốt để định hướng tương lai học tập và nghề nghiệp vững chắc cho con em bạn.',
                                                                                                                             0, 0, 150, '2025-12-30', 6),

                                                                                                                            ('Khóa học SEO Marketing',
                                                                                                                             'VTC Academy - 132 Cộng Hòa, Phường 4, Tân Bình, Thành Phố Hồ Chí Minh',
                                                                                                                             'https://apis.ezpics.vn/upload/admin/images/62/62_2023_04_20_16_11_09_9096.jpg',
                                                                                                                             'Thống trị bảng xếp hạng tìm kiếm và đưa website của bạn lên top Google bền vững với "Khóa học SEO Marketing thực chiến". Khóa học chuyên sâu này tại TP. HCM sẽ cung cấp cho bạn hệ thống kiến thức toàn diện từ cơ bản đến nâng cao: từ tư duy nghiên cứu từ khóa đúng đắn, kỹ thuật tối ưu hóa On-page, chiến lược xây dựng liên kết Off-page (backlink) chất lượng đến các kỹ thuật SEO kỹ thuật (technical SEO) nâng cao. Bạn sẽ được học thông qua việc phân tích các case study thành công thực tế và thực hành tối ưu trực tiếp trên chính dự án của mình. Khóa học cực kỳ phù hợp cho marketer, chủ doanh nghiệp sở hữu website và content writer muốn nâng cao kỹ năng Digital Marketing.',
                                                                                                                             800000, 800000, 40, '2025-12-31', 7),

                                                                                                                            ('Nightlife Hip-Hop Party',
                                                                                                                             'Hero Club - 42M Đường Yên Phụ, Trúc Bạch, Ba Đình, Hà Nội',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2019/07/02105851/22.2.jpg',
                                                                                                                             'Sự kiện không thể bỏ qua dành cho các tín đồ của văn hóa đường phố và nhạc Rap! "Nightlife Hip-Hop Party" là nơi bạn được đắm mình trong không gian âm nhạc đậm chất Swag với những con beat Old School kinh điển, Trap dồn dập và Drill thời thượng nhất hiện nay. Sự kiện quy tụ các DJ chuyên dòng nhạc Hip-Hop/RnB, các Rapper khách mời nổi tiếng trong giới Underground và cả những màn Cypher nảy lửa của các vũ công B-boy. Hãy mặc lên mình bộ đồ outfit "chất chơi" nhất, rủ hội bạn thân đến để nhún nhảy theo điệu nhạc, thưởng thức các màn trình diễn rap live cực cháy và hòa mình vào không khí tự do, phóng khoáng và đầy nhiệt huyết của cộng đồng Hip-Hop Hà Nội.',
                                                                                                                             350000, 350000, 200, '2025-12-29', 8),

                                                                                                                            ('Livestream Concert Việt Nam',
                                                                                                                             'Nền tảng Facebook Live Official',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2017/07/26020200/thiet-ke-poster-su-kien-ca-nhac.jpg',
                                                                                                                             'Chương trình đặc biệt tổng hợp lại những khoảnh khắc âm nhạc đỉnh cao nhất từ các concert đình đám diễn ra tại Việt Nam trong năm qua. Buổi livestream miễn phí này sẽ phát lại những màn trình diễn ấn tượng, được dàn dựng công phu nhất, cùng những khoảnh khắc giao lưu hài hước và xúc động đáng nhớ của các nghệ sĩ hàng đầu V-Pop. Đây là cơ hội tuyệt vời để bạn "đu concert" online ngay tại nhà, sống lại những cảm xúc thăng hoa cùng âm nhạc và tham gia bình luận, chia sẻ cảm nghĩ với cộng đồng người hâm mộ trên khắp cả nước. Một bữa tiệc âm nhạc V-Pop thịnh soạn, đa sắc màu dành tặng cho tất cả mọi người dịp cuối năm.',
                                                                                                                             0, 0, 8000, '2025-12-30', 9),

                                                                                                                            ('Liveshow Tóc Tiên',
                                                                                                                             'Cung Thể thao Quần Ngựa - 30 Văn Cao, Ngọc Hồ, Ba Đình, Hà Nội',
                                                                                                                             'https://printgo.vn/uploads/media/779402/thiet-ke-poster-bang-powerpoint-5_1598862589.jpg',
                                                                                                                             'Hãy chuẩn bị tinh thần cho một đêm nhạc "cực cháy" và quyến rũ nghẹt thở với nữ hoàng trình diễn Tóc Tiên. "Liveshow Tóc Tiên" tại Hà Nội hứa hẹn sẽ là một show diễn bùng nổ thỏa mãn cả phần nghe lẫn phần nhìn. Bạn sẽ được thưởng thức những bản hit dance sôi động "tắt đèn" như "Ngày Mai" (với Vũ điệu cồng chiêng huyền thoại), "Có Ai Thương Em Như Anh", "906090" với các bản phối khí hoàn toàn mới, cùng vũ đạo điêu luyện, nóng bỏng và thần thái sân khấu cuốn hút không thể rời mắt. Sân khấu được đầu tư hoành tráng với hiệu ứng ánh sáng laser và màn hình LED hiện đại, hứa hẹn mang đến một đêm nhạc EDM-Pop đỉnh cao đẳng cấp quốc tế.',
                                                                                                                             700000, 700000, 350, '2025-12-27', 1),

                                                                                                                            ('Fan Meeting MIN',
                                                                                                                             'Soul Live Project Complex - 216 Pasteur, Phường 6, Quận 3, Thành Phố Hồ Chí Minh',
                                                                                                                             'https://apis.ezpics.vn/upload/admin/images/62/62_2023_04_20_16_11_09_9096.jpg',
                                                                                                                             'Gặp gỡ cô nàng "tắc kè hoa" MIN xinh đẹp và tài năng trong một buổi fan meeting thân mật và đầy màu sắc tại TP. HCM. Đây là dịp đặc biệt để cộng đồng Póm (fandom của MIN) được lắng nghe những chia sẻ chân thành của MIN về quá trình sáng tạo nghệ thuật, những khó khăn đã qua và những ấp ủ mới. Bạn sẽ được xem trực tiếp các màn trình diễn live các bản hit "triệu view" như "Có Em Chờ", "Trên Tình Bạn Dưới Tình Yêu" và tham gia các trò chơi tương tác cực vui nhộn cùng thần tượng. Không gian ấm cúng, gần gũi của Soul Live Project sẽ giúp bạn kết nối sâu hơn với nữ nghệ sĩ đa tài, người luôn biến hóa không ngừng và truyền cảm hứng tích cực.',
                                                                                                                             500000, 500000, 300, '2025-12-28', 2),

                                                                                                                            ('Merchandise MIN',
                                                                                                                             'Aeon Mall Long Biên - 27 Cổ Linh, Long Biên, Hà Nội',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2019/07/02105851/22.2.jpg',
                                                                                                                             'Bộ sưu tập merchandise chính thức, cực kỳ "nghệ" của MIN đã chính thức có mặt tại Aeon Mall Long Biên, mang đậm phong cách nghệ thuật độc đáo và duy mỹ của cô nàng. Các sản phẩm đa dạng từ áo phông oversize cá tính, nón bucket thời trang, túi tote tiện lợi cho đến sổ tay sáng tạo và bộ sticker độc lạ đều được thiết kế tinh tế, thể hiện rõ nét cá tính âm nhạc và màu sắc riêng biệt của MIN. Đây là những vật phẩm sưu tầm không thể thiếu để các Póm thể hiện tình yêu và sự ủng hộ với thần tượng của mình. Số lượng sản xuất giới hạn, hãy nhanh tay đến sở hữu những món đồ cực chất này trước khi chúng "bốc hơi" nhé!',
                                                                                                                             300000, 300000, 200, '2025-12-29', 3),

                                                                                                                            ('Sân khấu Nhạc Trẻ',
                                                                                                                             'Nhà Văn hóa Thanh niên - 4 Phạm Ngọc Thạch, Bến Nghé, Quận 1, Thành Phố Hồ Chí Minh',
                                                                                                                             'https://designercomvn.s3.ap-southeast-1.amazonaws.com/wp-content/uploads/2017/07/26020200/thiet-ke-poster-su-kien-ca-nhac.jpg',
                                                                                                                             'Một sân khấu âm nhạc ngoài trời hoành tráng quy tụ dàn line-up gồm những giọng ca trẻ (Gen Z) đang được yêu thích nhất hiện nay của V-Pop. "Sân khấu Nhạc Trẻ" tại TP. HCM là nơi bạn có thể thưởng thức live band những bản hit Indie/Pop/R&B đang "làm mưa làm gió" trên các bảng xếp hạng nhạc số và TikTok. Với sự tham gia của nhiều nghệ sĩ tài năng, đêm nhạc hứa hẹn mang đến bầu không khí vô cùng trẻ trung, năng động, nhiệt huyết và những màn kết hợp (collab) đầy bất ngờ và thú vị. Hãy đến để "cháy" hết mình cùng thần tượng, hòa giọng trong những ca khúc thanh xuân và tận hưởng làn gió âm nhạc mới mẻ của thế hệ mới.',
                                                                                                                             650000, 650000, 250, '2025-12-30', 4),

                                                                                                                            ('Giải bóng chuyền mùa đông',
                                                                                                                             'Nhà thi đấu Gia Lâm - 453 Nguyễn Đức Thuận, Trâu Quỳ, Gia Lâm, Hà Nội',
                                                                                                                             'https://printgo.vn/uploads/media/779402/thiet-ke-poster-bang-powerpoint-5_1598862589.jpg',
                                                                                                                             'Những pha đập bóng nảy lửa, những cú phát bóng uy lực và những tình huống chắn bóng nghẹt thở trên lưới sẽ có tại "Giải bóng chuyền mùa đông" tranh cúp toàn quốc. Sự kiện quy tụ các đội bóng chuyền nam và nữ chuyên nghiệp hàng đầu từ khắp các tỉnh thành về tranh tài, hứa hẹn mang đến những trận đấu kịch tính với chất lượng chuyên môn cực cao. Được tổ chức tại nhà thi đấu Gia Lâm, đây là cơ hội tuyệt vời để người hâm mộ thể thao thủ đô thưởng thức những màn so tài đỉnh cao, cổ vũ hết mình cho đội bóng mình yêu thích và trải nghiệm không khí thể thao cuồng nhiệt, sôi động những ngày cuối năm. Hãy đến và chứng kiến ai sẽ là nhà vô địch xứng đáng!',
                                                                                                                             150000, 150000, 400, '2025-12-31', 5);





-- Giả định ID của các sự kiện (event) chạy từ 1 đến 29 theo thứ tự đã INSERT trước đó.
-- Bảng ticket_types có các cột: id, createddate, modifieddate, name, price, event_id

INSERT INTO ticket_types (name, price, event_id, quantity) VALUES
-- 1. Liveshow Sơn Tùng M-TP
('Standard - S.Tùng MTP', 1200000, 1, 100),
('VIP Zone - S.Tùng MTP', 1800000, 1, 100),
('VVIP Backstage - S.Tùng MTP', 2400000, 1, 100),
('Early Bird - S.Tùng MTP', 960000, 1, 100),
('Economy - S.Tùng MTP', 840000, 1, 100),

-- 2. Đêm nhạc Mỹ Linh
('Standard - Mỹ Linh', 800000, 2, 100),
('VIP Zone - Mỹ Linh', 1200000, 2, 100),
('VVIP Meet&Greet - Mỹ Linh', 1600000, 2, 100),
('Early Bird - Mỹ Linh', 640000, 2, 100),
('Economy - Mỹ Linh', 560000, 2, 100),

-- 3. Liveshow Hoàng Thùy Linh
('Standard - Hoàng Thùy Linh', 1000000, 3, 100),
('VIP Zone - Hoàng Thùy Linh', 1500000, 3, 100),
('VVIP Diamond - Hoàng Thùy Linh', 2000000, 3, 100),
('Early Bird - Hoàng Thùy Linh', 800000, 3, 100),
('Economy - Hoàng Thùy Linh', 700000, 3, 100),

-- 4. Fan Meeting Han Sara
('Standard - Han Sara', 500000, 4, 100),
('VIP Zone - Han Sara', 750000, 4, 100),
('VVIP M&G - Han Sara', 1000000, 4, 100),
('Early Bird - Han Sara', 400000, 4, 100),
('Economy - Han Sara', 350000, 4, 100),

-- 5. Fan Meeting BTS
('Standard - BTS', 1000000, 5, 100),
('VIP Zone - BTS', 1500000, 5, 100),
('VVIP Golden - BTS', 2000000, 5, 100),
('Early Bird - BTS', 800000, 5, 100),
('Economy - BTS', 700000, 5, 100),

-- 6. Fan Meeting BLACKPINK
('Standard - BLACKPINK', 950000, 6, 100),
('VIP Zone - BLACKPINK', 1425000, 6, 100),
('VVIP Platinum - BLACKPINK', 1900000, 6, 100),
('Early Bird - BLACKPINK', 760000, 6, 100),
('Economy - BLACKPINK', 665000, 6, 100),

-- 7. Merchandise Han Sara
('Standard Pass - Han Sara Merch', 300000, 7, 100),
('VIP Fast Pass - Han Sara Merch', 450000, 7, 100),
('VVIP Golden Pass - Han Sara Merch', 600000, 7, 100),
('Early Access - Han Sara Merch', 240000, 7, 100),
('Basic Pass - Han Sara Merch', 210000, 7, 100),

-- 8. Merchandise BTS
('Standard Pass - BTS Merch', 400000, 8, 100),
('VIP Fast Pass - BTS Merch', 600000, 8, 100),
('VVIP Golden Pass - BTS Merch', 800000, 8, 100),
('Early Access - BTS Merch', 320000, 8, 100),
('Basic Pass - BTS Merch', 280000, 8, 100),

-- 9. Merchandise BLACKPINK
('Standard Pass - BLACKPINK Merch', 350000, 9, 100),
('VIP Fast Pass - BLACKPINK Merch', 525000, 9, 100),
('VVIP Golden Pass - BLACKPINK Merch', 700000, 9, 100),
('Early Access - BLACKPINK Merch', 280000, 9, 100),
('Basic Pass - BLACKPINK Merch', 245000, 9, 100),

-- 10. Kịch bản nhạc kịch Romeo & Juliet
('Standard - R&J', 900000, 10, 100),
('VIP Box - R&J', 1350000, 10, 100),
('VVIP Royal Box - R&J', 1800000, 10, 100),
('Early Bird - R&J', 720000, 10, 100),
('Economy - R&J', 630000, 10, 100),

-- 11. Sân khấu nghệ thuật đường phố
('Standard - Art Street', 200000, 11, 100),
('VIP Access - Art Street', 300000, 11, 100),
('VVIP Premium - Art Street', 400000, 11, 100),
('Early Bird - Art Street', 160000, 11, 100),
('Economy - Art Street', 140000, 11, 100),

-- 12. Nhạc kịch Cinderella
('Standard - Cinderella', 850000, 12, 100),
('VIP Box - Cinderella', 1275000, 12, 100),
('VVIP Royal Box - Cinderella', 1700000, 12, 100),
('Early Bird - Cinderella', 680000, 12, 100),
('Economy - Cinderella', 595000, 12, 100),

-- 13. Giải bóng đá mùa đông
('Standard Stand - Football', 150000, 13, 100),
('VIP Box - Football', 225000, 13, 100),
('VVIP Lounge - Football', 300000, 13, 100),
('Early Bird - Football', 120000, 13, 100),
('Student Stand - Football', 105000, 13, 100),

-- 14. Marathon quốc tế
('Marathon 42km', 200000, 14, 100),
('Half Marathon 21km', 150000, 14, 100),
('10km Run', 100000, 14, 100),
('Early Bird Registration', 160000, 14, 100),
('Student 5km Run', 70000, 14, 100),

-- 15. Bóng rổ chuyên nghiệp
('Standard Stand - Basketball', 120000, 15, 100),
('VIP Side - Basketball', 180000, 15, 100),
('VVIP Courtside - Basketball', 240000, 15, 100),
('Early Bird - Basketball', 96000, 15, 100),
('Student Stand - Basketball', 84000, 15, 100),

-- 16. Hội thảo khởi nghiệp
('Free Ticket - Startup', 0, 16, 100),
('VIP Q&A - Startup', 0, 16, 100),
('VVIP Mentor Access - Startup', 0, 16, 100),
('Early Bird Seat - Startup', 0, 16, 100),
('Basic Seat - Startup', 0, 16, 100),

-- 17. Workshop cộng đồng thiết kế
('Free Ticket - Design', 0, 17, 100),
('VIP Portfolio Review - Design', 0, 17, 100),
('VVIP Speaker Networking - Design', 0, 17, 100),
('Early Bird Seat - Design', 0, 17, 100),
('Basic Seat - Design', 0, 17, 100),

-- 18. Hội thảo Marketing Online
('Free Ticket - Marketing', 0, 18, 100),
('VIP Exclusive Content - Marketing', 0, 18, 100),
('VVIP Speaker Access - Marketing', 0, 18, 100),
('Early Bird Seat - Marketing', 0, 18, 100),
('Basic Seat - Marketing', 0, 18, 100),

-- 19. Khóa học lập trình Java
('Full Course - Java', 1000000, 19, 100),
('VIP Mentor 1-1 - Java', 1500000, 19, 100),
('VVIP Lifetime Access - Java', 2000000, 19, 100),
('Early Bird Registration - Java', 800000, 19, 100),
('Basic Module Access - Java', 700000, 19, 100),

-- 20. Khóa học Photoshop
('Full Course - Photoshop', 500000, 20, 100),
('VIP Feedback - Photoshop', 750000, 20, 100),
('VVIP Masterclass - Photoshop', 1000000, 20, 100),
('Early Bird Registration - Photoshop', 400000, 20, 100),
('Basic Module Access - Photoshop', 350000, 20, 100),

-- 21. Khóa học Illustrator
('Full Course - Illustrator', 450000, 21, 100),
('VIP Feedback - Illustrator', 675000, 21, 100),
('VVIP Masterclass - Illustrator', 900000, 21, 100),
('Early Bird Registration - Illustrator', 360000, 21, 100),
('Basic Module Access - Illustrator', 315000, 21, 100),

-- 22. Party Nightlife Hà Nội
('Standard Entry - 1900', 300000, 22, 100),
('VIP Table - 1900', 450000, 22, 100),
('VVIP Bottle Service - 1900', 600000, 22, 100),
('Ladies Night Entry - 1900', 240000, 22, 100),
('Basic Entry - 1900', 210000, 22, 100),

-- 23. Party Nightlife TP. HCM
('Standard Entry - Chill', 350000, 23, 100),
('VIP Table - Chill', 525000, 23, 100),
('VVIP Rooftop - Chill', 700000, 23, 100),
('Ladies Night Entry - Chill', 280000, 23, 100),
('Basic Entry - Chill', 245000, 23, 100),

-- 24. Nightlife EDM Party
('Standard - EDM', 400000, 24, 100),
('VIP Backstage - EDM', 600000, 24, 100),
('VVIP Platinum - EDM', 800000, 24, 100),
('Early Bird - EDM', 320000, 24, 100),
('Basic Entry - EDM', 280000, 24, 100),

-- 25. Livestream Han Sara Concert
('Free Access - Livestream Sara', 0, 25, 100),
('VIP Digital M&G - Livestream Sara', 0, 25, 100),
('VVIP HD Stream - Livestream Sara', 0, 25, 100),
('Basic Stream - Livestream Sara', 0, 25, 100),
('Gift Box Add-on - Livestream Sara', 50000, 25, 100),

-- 26. Livestream BTS Fan Meeting
('Free Access - Livestream BTS', 0, 26, 100),
('VIP Digital M&G - Livestream BTS', 0, 26, 100),
('VVIP Exclusive Content - Livestream BTS', 0, 26, 100),
('Basic Stream - Livestream BTS', 0, 26, 100),
('ARMY Kit Add-on - Livestream BTS', 70000, 26, 100),

-- 27. Livestream BLACKPINK Concert
('Free Access - Livestream BP', 0, 27, 100),
('VIP Digital M&G - Livestream BP', 0, 27, 100),
('VVIP HD Stream - Livestream BP', 0, 27, 100),
('Basic Stream - Livestream BP', 0, 27, 100),
('BLINK Kit Add-on - Livestream BP', 60000, 27, 100),

-- 28. Liveshow Tóc Tiên
('Standard - Tóc Tiên', 700000, 28, 100),
('VIP Zone - Tóc Tiên', 1050000, 28, 100),
('VVIP Diamond - Tóc Tiên', 1400000, 28, 100),
('Early Bird - Tóc Tiên', 560000, 28, 100),
('Economy - Tóc Tiên', 490000, 28, 100),

-- 29. Fan Meeting MIN
('Standard - MIN', 500000, 29, 100),
('VIP Zone - MIN', 750000, 29, 100),
('VVIP M&G - MIN', 1000000, 29, 100),
('Early Bird - MIN', 400000, 29, 100),
('Economy - MIN', 350000, 29, 100),

-- 30. Merchandise MIN
('Standard Pass - MIN Merch', 300000, 30, 100),
('VIP Fast Pass - MIN Merch', 450000, 30, 100),
('VVIP Golden Pass - MIN Merch', 600000, 30, 100),
('Early Access - MIN Merch', 240000, 30, 100),
('Basic Pass - MIN Merch', 210000, 30, 100),

-- 31. Sân khấu Nhạc Trẻ
('Standard - Nhạc Trẻ', 650000, 31, 100),
('VIP Zone - Nhạc Trẻ', 975000, 31, 100),
('VVIP Backstage - Nhạc Trẻ', 1300000, 31, 100),
('Early Bird - Nhạc Trẻ', 520000, 31, 100),
('Economy - Nhạc Trẻ', 455000, 31, 100),

-- 32. Giải bóng chuyền mùa đông
('Standard Stand - Volleyball', 150000, 32, 100),
('VIP Box - Volleyball', 225000, 32, 100),
('VVIP Lounge - Volleyball', 300000, 32, 100),
('Early Bird - Volleyball', 120000, 32, 100),
('Student Stand - Volleyball', 105000, 32, 100),

-- 33. Fan Meeting Mỹ Tâm
('Standard - Mỹ Tâm', 900000, 29, 100),
('VIP Zone - Mỹ Tâm', 1350000, 29, 100),
('VVIP M&G - Mỹ Tâm', 1800000, 29, 100),
('Early Bird - Mỹ Tâm', 720000, 29, 100),
('Economy - Mỹ Tâm', 630000, 29, 100),

-- 34. Merchandise Mỹ Tâm
('Standard Pass - Mỹ Tâm Merch', 350000, 30, 100),
('VIP Fast Pass - Mỹ Tâm Merch', 525000, 30, 100),
('VVIP Golden Pass - Mỹ Tâm Merch', 700000, 30, 100),
('Early Access - Mỹ Tâm Merch', 280000, 30, 100),
('Basic Pass - Mỹ Tâm Merch', 245000, 30, 100),

-- 35. Sân khấu kịch Lửa
('Standard - Kịch Lửa', 800000, 31, 100),
('VIP Box - Kịch Lửa', 1200000, 31, 100),
('VVIP Premium - Kịch Lửa', 1600000, 31, 100),
('Early Bird - Kịch Lửa', 640000, 31, 100),
('Economy - Kịch Lửa', 560000, 31, 100),

-- 36. Giải quần vợt TP. HCM
('Standard Stand - Tennis', 200000, 32, 100),
('VIP Box - Tennis', 300000, 32, 100),
('VVIP Courtside - Tennis', 400000, 32, 100),
('Early Bird - Tennis', 160000, 32, 100),
('Student Stand - Tennis', 140000, 32, 100),

-- 37. Hội thảo tài chính cá nhân
('Free Ticket - Finance', 0, 33, 100),
('VIP Q&A - Finance', 0, 33, 100),
('VVIP Mentor Access - Finance', 0, 33, 100),
('Early Bird Seat - Finance', 0, 33, 100),
('Basic Seat - Finance', 0, 33, 100),

-- 38. Khóa học Python nâng cao
('Full Course - Python', 1200000, 34, 100),
('VIP Mentor 1-1 - Python', 1800000, 34, 100),
('VVIP Lifetime Access - Python', 2400000, 34, 100),
('Early Bird Registration - Python', 960000, 34, 100),
('Basic Module Access - Python', 840000, 34, 100),

-- 39. Nightlife Jazz Party
('Standard Entry - Jazz', 400000, 35, 100),
('VIP Table - Jazz', 600000, 35, 100),
('VVIP Platinum - Jazz', 800000, 35, 100),
('Early Bird - Jazz', 320000, 35, 100),
('Basic Entry - Jazz', 280000, 35, 100),

-- 40. Livestream K-Drama Fan Meeting
('Free Access - Livestream K-Drama', 0, 36, 100),
('VIP Digital M&G - Livestream K-Drama', 0, 36, 100),
('VVIP Exclusive Content - Livestream K-Drama', 0, 36, 100),
('Basic Stream - Livestream K-Drama', 0, 36, 100),
('Merch Add-on - Livestream K-Drama', 40000, 36, 100),

-- 41. Liveshow Ngô Kiến Huy
('Standard - Ngô Kiến Huy', 650000, 37, 100),
('VIP Zone - Ngô Kiến Huy', 975000, 37, 100),
('VVIP Diamond - Ngô Kiến Huy', 1300000, 37, 100),
('Early Bird - Ngô Kiến Huy', 520000, 37, 100),
('Economy - Ngô Kiến Huy', 455000, 37, 100),

-- 42. Fan Meeting Erik
('Standard - Erik', 500000, 38, 100),
('VIP Zone - Erik', 750000, 38, 100),
('VVIP M&G - Erik', 1000000, 38, 100),
('Early Bird - Erik', 400000, 38, 100),
('Economy - Erik', 350000, 38, 100),

-- 43. Merchandise Erik
('Standard Pass - Erik Merch', 300000, 39, 100),
('VIP Fast Pass - Erik Merch', 450000, 39, 100),
('VVIP Golden Pass - Erik Merch', 600000, 39, 100),
('Early Access - Erik Merch', 240000, 39, 100),
('Basic Pass - Erik Merch', 210000, 39, 100),

-- 44. Sân khấu Cải Lương
('Standard - Cải Lương', 600000, 40, 100),
('VIP Box - Cải Lương', 900000, 40, 100),
('VVIP Royal Box - Cải Lương', 1200000, 40, 100),
('Early Bird - Cải Lương', 480000, 40, 100),
('Economy - Cải Lương', 420000, 40, 100),

-- 45. Giải Vô địch bơi lội
('Standard Stand - Bơi Lội', 150000, 41, 100),
('VIP Box - Bơi Lội', 225000, 41, 100),
('VVIP Lounge - Bơi Lội', 300000, 41, 100),
('Early Bird - Bơi Lội', 120000, 41, 100),
('Student Stand - Bơi Lội', 105000, 41, 100),

-- 46. Hội thảo giáo dục
('Free Ticket - Education', 0, 42, 100),
('VIP Q&A - Education', 0, 42, 100),
('VVIP Speaker Networking - Education', 0, 42, 100),
('Early Bird Seat - Education', 0, 42, 100),
('Basic Seat - Education', 0, 42, 100),

-- 47. Khóa học SEO Marketing
('Full Course - SEO', 800000, 43, 100),
('VIP Mentor 1-1 - SEO', 1200000, 43, 100),
('VVIP Lifetime Access - SEO', 1600000, 43, 100),
('Early Bird Registration - SEO', 640000, 43, 100),
('Basic Module Access - SEO', 560000, 43, 100),

-- 48. Nightlife Hip-Hop Party
('Standard Entry - HipHop', 350000, 44, 100),
('VIP Table - HipHop', 525000, 44, 100),
('VVIP Bottle Service - HipHop', 700000, 44, 100),
('Early Bird - HipHop', 280000, 44, 100),
('Basic Entry - HipHop', 245000, 44, 100),

-- 49. Livestream Concert Việt Nam
('Free Access - Livestream V-Pop', 0, 45, 100),
('VIP Digital M&G - Livestream V-Pop', 0, 45, 100),
('VVIP Exclusive Content - Livestream V-Pop', 0, 45, 100),
('Basic Stream - Livestream V-Pop', 0, 45, 100),
('Merch Add-on - Livestream V-Pop', 30000, 45, 100),

-- 50. Liveshow Tóc Tiên
('Standard - Tóc Tiên', 700000, 46, 100),
('VIP Zone - Tóc Tiên', 1050000, 46, 100),
('VVIP Diamond - Tóc Tiên', 1400000, 46, 100),
('Early Bird - Tóc Tiên', 560000, 46, 100),
('Economy - Tóc Tiên', 490000, 46, 100),

-- 51. Fan Meeting MIN
('Standard - MIN', 500000, 47, 100),
('VIP Zone - MIN', 750000, 47, 100),
('VVIP M&G - MIN', 1000000, 47, 100),
('Early Bird - MIN', 400000, 47, 100),
('Economy - MIN', 350000, 47, 100),

-- 52. Merchandise MIN
('Standard Pass - MIN Merch', 300000, 48, 100),
('VIP Fast Pass - MIN Merch', 450000, 48, 100),
('VVIP Golden Pass - MIN Merch', 600000, 48, 100),
('Early Access - MIN Merch', 240000, 48, 100),
('Basic Pass - MIN Merch', 210000, 48, 100),

-- 53. Sân khấu Nhạc Trẻ
('Standard - Nhạc Trẻ', 650000, 49, 100),
('VIP Zone - Nhạc Trẻ', 975000, 49, 100),
('VVIP Backstage - Nhạc Trẻ', 1300000, 49, 100),
('Early Bird - Nhạc Trẻ', 520000, 49, 100),
('Economy - Nhạc Trẻ', 455000, 49, 100),

-- 54. Giải bóng chuyền mùa đông
('Standard Stand - Volleyball', 150000, 50, 100),
('VIP Box - Volleyball', 225000, 50, 100),
('VVIP Lounge - Volleyball', 300000, 50, 100),
('Early Bird - Volleyball', 120000, 50, 100),
('Student Stand - Volleyball', 105000, 50, 100);
INSERT INTO `voucher` (name, discount_percentage, start_date, end_date, status, apply_to_all_events)
VALUES
    ('Voucher Giảm 10%', 10, '2025-11-01', '2025-12-31', 1, TRUE),
    ('Voucher Black Friday', 20, '2025-11-20', '2025-11-30', 1, FALSE),
    ('Voucher Không Hoạt Động', 5, '2025-10-01', '2025-10-31', 0, TRUE);



INSERT INTO event_status (event_id, total_ticket_purchased, total_ticket_entered, total_ticket_deleted, revenue) VALUES
                                                                                                                     (1, 480, 450, 5, 576000000),
                                                                                                                     (2, 320, 300, 2, 256000000),
                                                                                                                     (3, 400, 380, 10, 400000000),
                                                                                                                     (4, 250, 240, 5, 125000000),
                                                                                                                     (5, 600, 580, 0, 600000000),
                                                                                                                     (6, 500, 495, 0, 475000000),
                                                                                                                     (7, 150, 150, 2, 45000000),
                                                                                                                     (8, 250, 250, 0, 100000000),
                                                                                                                     (9, 180, 180, 0, 63000000),
                                                                                                                     (10, 280, 260, 8, 252000000),
                                                                                                                     (11, 120, 110, 3, 24000000),
                                                                                                                     (12, 200, 190, 5, 170000000),
                                                                                                                     (13, 800, 750, 20, 120000000),
                                                                                                                     (14, 5000, 4500, 100, 1000000000),
                                                                                                                     (15, 600, 550, 15, 72000000),
                                                                                                                     (16, 180, 150, 10, 0),
                                                                                                                     (17, 140, 130, 5, 0),
                                                                                                                     (18, 170, 160, 8, 0),
                                                                                                                     (19, 45, 45, 1, 45000000),
                                                                                                                     (20, 35, 35, 0, 17500000),
                                                                                                                     (21, 30, 28, 2, 13500000),
                                                                                                                     (22, 180, 160, 10, 54000000),
                                                                                                                     (23, 220, 200, 12, 77000000),
                                                                                                                     (24, 280, 250, 15, 112000000),
                                                                                                                     (25, 5000, 4200, 0, 0),
                                                                                                                     (26, 9500, 8000, 0, 0),
                                                                                                                     (27, 9800, 9000, 0, 0),
                                                                                                                     (28, 350, 330, 5, 245000000),
                                                                                                                     (29, 480, 470, 2, 432000000),
                                                                                                                     (30, 200, 200, 0, 70000000),
                                                                                                                     (31, 250, 240, 5, 200000000),
                                                                                                                     (32, 300, 280, 10, 60000000),
                                                                                                                     (33, 190, 170, 5, 0),
                                                                                                                     (34, 25, 25, 0, 30000000),
                                                                                                                     (35, 120, 100, 5, 48000000),
                                                                                                                     (36, 3000, 2500, 0, 0),
                                                                                                                     (37, 270, 250, 8, 175500000),
                                                                                                                     (38, 230, 220, 5, 115000000),
                                                                                                                     (39, 150, 150, 0, 45000000),
                                                                                                                     (40, 160, 150, 2, 96000000),
                                                                                                                     (41, 200, 180, 5, 30000000),
                                                                                                                     (42, 100, 80, 10, 0),
                                                                                                                     (43, 30, 30, 1, 24000000),
                                                                                                                     (44, 180, 160, 10, 63000000),
                                                                                                                     (45, 4000, 3500, 0, 0),
                                                                                                                     (46, 300, 280, 10, 210000000),
                                                                                                                     (47, 280, 270, 5, 140000000),
                                                                                                                     (48, 190, 190, 0, 57000000),
                                                                                                                     (49, 220, 200, 5, 143000000),
                                                                                                                     (50, 300, 280, 10, 45000000);