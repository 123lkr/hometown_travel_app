import 'package:flutter/material.dart';

void main() {
  runApp(const TravelApp());
}

// ==================== 数据模型 ====================

class Attraction {
  final String nameZh, nameKo, descZh, descKo, famous, imgIcon;
  final List<String> tags;
  final Color imgColor;
  const Attraction({
    required this.nameZh, required this.nameKo,
    required this.descZh, required this.descKo,
    required this.famous, required this.imgIcon,
    required this.tags, required this.imgColor,
  });
}

class Food {
  final String nameZh, nameKo, descZh, descKo, features, imgIcon;
  final Color imgColor;
  const Food({
    required this.nameZh, required this.nameKo,
    required this.descZh, required this.descKo,
    required this.features, required this.imgIcon,
    required this.imgColor,
  });
}

class RouteStop {
  final String zh, ko;
  const RouteStop(this.zh, this.ko);
}

class Route {
  final String nameZh, nameKo, duration;
  final List<RouteStop> stops;
  const Route({required this.nameZh, required this.nameKo, required this.duration, required this.stops});
}

class Highlight {
  final String zh, ko;
  const Highlight(this.zh, this.ko);
}

class CityData {
  final String key, nameZh, nameKo, taglineZh, taglineKo, icon, descZh, descKo;
  final Color headerColor, accentColor;
  final List<Highlight> highlights;
  final List<Attraction> attractions;
  final List<Food> foods;
  final List<Route> routes;
  const CityData({
    required this.key, required this.nameZh, required this.nameKo,
    required this.taglineZh, required this.taglineKo,
    required this.icon, required this.descZh, required this.descKo,
    required this.headerColor, required this.accentColor,
    required this.highlights, required this.attractions,
    required this.foods, required this.routes,
  });
}

// ==================== 城市数据 ====================

const List<CityData> cities = [
  CityData(
    key: 'jining', nameZh: '济宁', nameKo: '지닝',
    taglineZh: '孔孟之乡 · 运河之都', taglineKo: '공자·맹자의 고향 · 운하의 수도',
    icon: '🏠', headerColor: Color(0xFF8B4513), accentColor: Color(0xFFD2A679),
    descZh: '济宁市位于山东省西南部，是儒家文化发源地，素有「孔孟之乡、运河之都」的美誉。总面积1.1万平方公里，常住人口约830万。',
    descKo: '지닝시는 산둥성 서남부에 위치한 유교 문화의 발상지입니다. \'공자와 맹자의 고향, 운하의 수도\'라는 미명을 가집니다.',
    highlights: [
      Highlight('儒家文化发源地', '유교 문화 발상지'),
      Highlight('京杭大运河重要节点', '경항 대운하 중요 거점'),
      Highlight('中国优秀旅游城市', '중국 우수 관광 도시'),
      Highlight('国家级历史文化名城', '국가급 역사문화 명성'),
    ],
    attractions: [
      Attraction(nameZh: '曲阜三孔 (孔庙·孔府·孔林)', nameKo: '취푸 삼공 (공묘·공부·공림)',
        descZh: '世界文化遗产，祭祀孔子的祠庙建筑群。孔庙是中国最大的孔庙，孔府是孔子嫡系后裔府第，孔林是孔子家族墓地。',
        descKo: '세계문화유산으로 공자를 제사하는 사당 건축군입니다.',
        tags: ['世界遗产', '5A景区', '儒家文化'], famous: '大成殿·重光门·孔子墓',
        imgIcon: '🏛️', imgColor: Color(0xFF8B0000)),
      Attraction(nameZh: '邹城孟庙孟府', nameKo: '쩌우청 맹묘·맹부',
        descZh: '祭祀亚圣孟子的庙宇和府邸，全国重点文物保护单位。始建于北宋，规模宏大。',
        descKo: '아성 맹자를 제사하는 사당과 저택으로 전국 중점 문물 보호 단위입니다.',
        tags: ['全国文保', '4A景区', '儒家文化'], famous: '棂星门·亚圣殿·孟府大堂',
        imgIcon: '⛩️', imgColor: Color(0xFF4A2511)),
      Attraction(nameZh: '微山湖旅游区', nameKo: '웨이산호 관광구',
        descZh: '中国北方最大的淡水湖，5A级景区。夏季万亩荷花盛开，可乘船游览。',
        descKo: '중국 북방 최대 담수호입니다. 여름 만발한 연꽃을 배로 유람할 수 있습니다.',
        tags: ['5A景区', '自然风光', '湿地生态'], famous: '万亩荷塘·微山岛·纪念园',
        imgIcon: '🪷', imgColor: Color(0xFF2E7D32)),
      Attraction(nameZh: '水泊梁山风景区', nameKo: '수박 양산 풍경구',
        descZh: '《水浒传》故事发源地。登忠义堂感受一百单八将的英雄气概。',
        descKo: '『수호전』 이야기의 발원지. 충의당에 올라 108명 영웅의 기개를 느껴보세요.',
        tags: ['4A景区', '历史文化', '水浒文化'], famous: '忠义堂·黑风口·断金亭',
        imgIcon: '🏔️', imgColor: Color(0xFF5D4037)),
      Attraction(nameZh: '太白楼', nameKo: '태백루',
        descZh: '纪念唐代大诗人李白的建筑，位于古运河北岸。李白曾在济宁居住23年。',
        descKo: '당나라 대시인 이백을 기념하는 건축물. 이백은 지닝에서 23년간 거주했습니다.',
        tags: ['历史文化', '名人故居', '3A景区'], famous: '太白楼诗碑·李白纪念馆',
        imgIcon: '🏯', imgColor: Color(0xFFB8860B)),
    ],
    foods: [
      Food(nameZh: '甏肉干饭', nameKo: '벙러우 간판',
        descZh: '济宁最具代表性的传统小吃，五花肉配特制酱料慢火炖煮，肥而不腻。',
        descKo: '지닝 대표 전통小吃. 삼겹살을 특제 소스에 약불로 오래 조려 부드럽고 느끼하지 않습니다.',
        features: '百年老店 · 非遗美食', imgIcon: '🍖', imgColor: Color(0xFFBF360C)),
      Food(nameZh: '孔府菜', nameKo: '공부 요리',
        descZh: '中国最高规格官府菜之一，源自孔子嫡系后裔府邸。代表菜有「诗礼银杏」「一品豆腐」。',
        descKo: '중국 최고 규격 관부 요리로 공부에서 유래.',
        features: '官府菜 · 非物质文化遗产', imgIcon: '🍲', imgColor: Color(0xFF33691E)),
      Food(nameZh: '济宁夹饼', nameKo: '지닝 자삥',
        descZh: '街头最受欢迎的早餐，现烤烧饼夹各种配菜和酱料，自由搭配。',
        descKo: '길거리 최고 인기 아침식사. 갓 구운 빵에 다양한 반찬과 소스를 넣어 자유롭게 선택.',
        features: '街头小吃 · 百搭自由', imgIcon: '🥙', imgColor: Color(0xFFF57F17)),
      Food(nameZh: '糁汤', nameKo: '싼탕',
        descZh: '传统早餐汤品，羊肉或鸡肉熬制加麦仁胡椒，鲜香暖胃。',
        descKo: '전통 아침 수프. 양고기나 닭고기로 끓여 밀·후추를 넣어 속을 따뜻하게.',
        features: '百年传承 · 营养早餐', imgIcon: '🍵', imgColor: Color(0xFF6D4C41)),
      Food(nameZh: '玉堂酱菜', nameKo: '위탕 장채',
        descZh: '中华老字号，始创1714年，传统工艺腌制，清代曾为贡品。',
        descKo: '중화노자호, 1714년 창립. 전통 공법 절임, 청나라 때 공물.',
        features: '中华老字号 · 省级非遗', imgIcon: '🫙', imgColor: Color(0xFF558B2F)),
    ],
    routes: [
      Route(nameZh: '一日文化精华游', nameKo: '1일 문화 정수 투어', duration: '1天',
        stops: [
          RouteStop('上午：曲阜三孔', '오전: 취푸 삼공'),
          RouteStop('中午：孔府菜', '점심: 공부 요리'),
          RouteStop('下午：邹城孟庙孟府', '오후: 맹묘·맹부'),
          RouteStop('傍晚：太白楼', '저녁: 태백루'),
        ]),
      Route(nameZh: '两日深度体验游', nameKo: '2일 심층 체험 투어', duration: '2天',
        stops: [
          RouteStop('Day1：三孔 → 孔府菜 → 尼山圣境', 'Day1: 삼공 → 공부 요리 → 니산 성경'),
          RouteStop('Day2：微山湖乘船 → 甏肉干饭 → 返程', 'Day2: 웨이산호 유람선 → 벙러우 간판 → 귀환'),
        ]),
      Route(nameZh: '三日全景游', nameKo: '3일 전경 투어', duration: '3天',
        stops: [
          RouteStop('Day1：三孔 → 尼山圣境', 'Day1: 삼공 → 니산 성경'),
          RouteStop('Day2：孟庙 → 微山湖', 'Day2: 맹묘 → 웨이산호'),
          RouteStop('Day3：水泊梁山 → 太白楼 → 返程', 'Day3: 수박 양산 → 태백루 → 귀환'),
        ]),
    ],
  ),
  CityData(
    key: 'suqian', nameZh: '宿迁', nameKo: '쑤첸',
    taglineZh: '项羽故里 · 中国酒都', taglineKo: '항우의 고향 · 중국 술의 수도',
    icon: '🏛️', headerColor: Color(0xFF4A148C), accentColor: Color(0xFFB39DDB),
    descZh: '宿迁市位于江苏省北部，是西楚霸王项羽的故乡，素有「华夏文明之脉」的美誉。总面积8555平方公里，常住人口约500万。',
    descKo: '쑤첸시는 장쑤성 북부, 서초패왕 항우의 고향입니다. 총면적 8,555km², 상주인구 약 500만 명.',
    highlights: [
      Highlight('项羽故里', '항우의 고향'),
      Highlight('中国酒都（洋河/双沟）', '중국 술의 수도'),
      Highlight('骆马湖湿地生态', '뤄마호 습지 생태'),
      Highlight('全国文明城市', '전국 문명 도시'),
    ],
    attractions: [
      Attraction(nameZh: '项王故里', nameKo: '항왕 고리',
        descZh: '西楚霸王项羽出生地，有项羽手植槐、霸王鼎等历史遗迹。',
        descKo: '서초패왕 항우 출생지. 항우가 심은 회화나무, 패왕정 등 역사 유적.',
        tags: ['4A景区', '历史文化', '项羽故里'], famous: '手植槐·霸王鼎·英风阁',
        imgIcon: '⚔️', imgColor: Color(0xFF6A1B9A)),
      Attraction(nameZh: '三台山国家森林公园', nameKo: '싼타이산 국가삼림공원',
        descZh: '万亩花海、森林氧吧。春季梨花二月兰盛开，秋季粉黛乱子草成为网红。',
        descKo: '만무 꽃밭과 산림 산소방. 봄 배꽃·제비꽃, 가을 핑크뮬리가 인기.',
        tags: ['4A景区', '自然风光', '花海'], famous: '衲田花海·镜湖·天和塔',
        imgIcon: '🌸', imgColor: Color(0xFFE91E63)),
      Attraction(nameZh: '骆马湖旅游度假区', nameKo: '뤄마호 관광 휴양구',
        descZh: '江苏四大淡水湖之一，体验摩托艇、沙滩排球等水上项目。',
        descKo: '장쑤 4대 담수호. 모터보트·비치발리볼 등 수상 스포츠 가능.',
        tags: ['省级度假区', '水上运动', '亲子'], famous: '沙滩公园·湖滨公园·罗曼园',
        imgIcon: '🏖️', imgColor: Color(0xFF0288D1)),
      Attraction(nameZh: '洋河酒厂文化旅游区', nameKo: '양허 주류 공장 문화 관광구',
        descZh: '中国白酒之都核心区。参观百年地下酒窖，品尝洋河大曲。',
        descKo: '백주 수도 핵심. 백년 지하 주고 관람, 양허 대곡 시음.',
        tags: ['4A景区', '工业旅游', '酒文化'], famous: '地下酒窖·美人泉·酿酒车间',
        imgIcon: '🍶', imgColor: Color(0xFFBF360C)),
      Attraction(nameZh: '洪泽湖湿地公园', nameKo: '훙쩌후 습지 공원',
        descZh: '国家级湿地自然保护区，候鸟天堂。乘船穿行芦苇荡。',
        descKo: '국가급 습지 보호구, 철새 천국. 배 타고 갈대밭 통과.',
        tags: ['国家级保护区', '湿地生态', '观鸟'], famous: '芦苇迷宫·水杉林·观鸟台',
        imgIcon: '🦆', imgColor: Color(0xFF33691E)),
    ],
    foods: [
      Food(nameZh: '宿迁擀面皮', nameKo: '쑤첸 간몐피',
        descZh: '手工擀制凉皮筋道爽滑，配秘制辣椒油和醋，酸辣开胃。',
        descKo: '손으로 만든 량피, 쫄깃하고 부드러움. 비법 고추기름+식초로 새콤매콤.',
        features: '地方名吃 · 非遗美食', imgIcon: '🍝', imgColor: Color(0xFFE65100)),
      Food(nameZh: '洋河大曲', nameKo: '양허 대곡',
        descZh: '中国八大名酒之一，始于隋唐。「甜绵软净香」风格闻名天下。',
        descKo: '중국 8대 명주, 수당 시대 시작. \'달콤하고 부드럽고 깨끗하고 향기로운\' 풍미.',
        features: '中国名酒 · 中华老字号', imgIcon: '🥃', imgColor: Color(0xFF1A237E)),
      Food(nameZh: '骆马湖银鱼', nameKo: '뤄마호 은어',
        descZh: '通体透明的特产银鱼，肉质鲜嫩，做银鱼炒蛋或银鱼羹俱佳。',
        descKo: '투명한 특산 은어, 부드러운 육질. 은어 계란볶음·수프로 조리.',
        features: '地方特产 · 淡水珍品', imgIcon: '🐟', imgColor: Color(0xFF0277BD)),
      Food(nameZh: '泗洪大闸蟹', nameKo: '쓰훙 대게',
        descZh: '洪泽湖优质水域养殖，蟹黄饱满、肉质鲜美。',
        descKo: '훙쩌후 우수 수질 양식. 크림 가득, 육질 선미.',
        features: '地理标志产品 · 秋季时令', imgIcon: '🦀', imgColor: Color(0xFFD84315)),
      Food(nameZh: '乾隆贡酥', nameKo: '건륭 공소',
        descZh: '传统糕点，乾隆下江南品尝后赞不绝口。外酥内软甜而不腻。',
        descKo: '전통 과자, 건륭제 강남 순행 시 극찬. 바삭하고 달콤.',
        features: '百年传承 · 宫廷贡品', imgIcon: '🥮', imgColor: Color(0xFFF9A825)),
    ],
    routes: [
      Route(nameZh: '一日文化体验游', nameKo: '1일 문화 체험', duration: '1天',
        stops: [
          RouteStop('上午：项王故里', '오전: 항왕 고리'),
          RouteStop('中午：擀面皮+银鱼', '점심: 간몐피 + 은어'),
          RouteStop('下午：洋河酒厂', '오후: 양허 주류 공장'),
          RouteStop('傍晚：骆马湖落日', '저녁: 뤄마호 낙조'),
        ]),
      Route(nameZh: '两日生态休闲游', nameKo: '2일 생태 레저', duration: '2天',
        stops: [
          RouteStop('Day1：三台山花海 → 镜湖', 'Day1: 싼타이산 꽃밭 → 징후'),
          RouteStop('Day2：洪泽湖湿地 → 大闸蟹宴 → 返程', 'Day2: 훙쩌후 습지 → 대게 연회 → 귀환'),
        ]),
      Route(nameZh: '三日深度全景游', nameKo: '3일 심층 전경', duration: '3天',
        stops: [
          RouteStop('Day1：项王故里 → 洋河酒厂', 'Day1: 항왕 고리 → 양허 주류 공장'),
          RouteStop('Day2：三台山 → 骆马湖', 'Day2: 싼타이산 → 뤄마호'),
          RouteStop('Day3：洪泽湖 → 大闸蟹 → 返程', 'Day3: 훙쩌후 → 대게 → 귀환'),
        ]),
    ],
  ),
  CityData(
    key: 'rizhao', nameZh: '日照', nameKo: '르자오',
    taglineZh: '东方太阳城 · 水上运动之都', taglineKo: '동방 태양의 도시 · 수상 스포츠의 수도',
    icon: '🌊', headerColor: Color(0xFF00695C), accentColor: Color(0xFF80CBC4),
    descZh: '日照市位于山东省东南部黄海之滨，因「日出初光先照」得名。总面积5359平方公里，常住人口约300万。',
    descKo: '르자오시는 산둥성 동남부 황해 연안, \'해가 가장 먼저 비추는 곳\'. 총면적 5,359km².',
    highlights: [
      Highlight('东方太阳城', '동방 태양의 도시'),
      Highlight('联合国人居奖城市', 'UN 해비타트상 수상 도시'),
      Highlight('中国优秀旅游城市', '중국 우수 관광 도시'),
      Highlight('水上运动之都', '수상 스포츠의 수도'),
    ],
    attractions: [
      Attraction(nameZh: '万平口海滨风景区', nameKo: '완핑커우 해변 풍경구',
        descZh: '日照最具代表性海滨景区，4公里优质沙滩。可游泳、日光浴。',
        descKo: '르자오 대표 해변, 4km 우수 모래사장. 수영·일광욕.',
        tags: ['4A景区', '海滨浴场', '免费开放'], famous: '金沙滩·潮汐塔·帆船基地',
        imgIcon: '🏖️', imgColor: Color(0xFFFF8F00)),
      Attraction(nameZh: '日照海滨国家森林公园', nameKo: '르자오 해변 국가삼림공원',
        descZh: '全国首批国家森林公园，江北最大水杉林带，林海相依天然氧吧。',
        descKo: '전국 최초 국가삼림공원, 강북 최대 삼나무 숲.',
        tags: ['4A景区', '森林公园', '天然氧吧'], famous: '水杉林·森林浴场·木栈道',
        imgIcon: '🌲', imgColor: Color(0xFF2E7D32)),
      Attraction(nameZh: '五莲山风景区', nameKo: '우롄산 풍경구',
        descZh: '奇峰异石峡谷幽深。苏轼赞叹「奇秀不减雁荡」。春季杜鹃花海壮观。',
        descKo: '기이한 봉우리와 깊은 계곡. 소식 극찬. 봄 진달래 꽃밭 장관.',
        tags: ['4A景区', '地质奇观', '佛教名山'], famous: '五莲山大佛·光明寺·九仙山',
        imgIcon: '⛰️', imgColor: Color(0xFF4E342E)),
      Attraction(nameZh: '灯塔风景区', nameKo: '등대 풍경구',
        descZh: '日照标志性景点，观日出听涛声最佳地点，礁石群夕阳下格外壮观。',
        descKo: '르자오 랜드마크. 일출·파도 소리 최적 장소.',
        tags: ['标志景点', '日出观景', '免费'], famous: '灯塔·礁石公园·日出广场',
        imgIcon: '🗼', imgColor: Color(0xFF1565C0)),
      Attraction(nameZh: '刘家湾赶海园', nameKo: '류자완 갯벌 체험원',
        descZh: '中国最大赶海园，退潮后挖蛤蜊捉螃蟹，适合亲子家庭。',
        descKo: '중국 최대 갯벌 체험원. 썰물 후 조개 캐기·게 잡기.',
        tags: ['4A景区', '亲子旅游', '渔家文化'], famous: '赶海体验·海鲜加工·渔家乐',
        imgIcon: '🦐', imgColor: Color(0xFF00838F)),
    ],
    foods: [
      Food(nameZh: '日照海鲜大咖', nameKo: '르자오 해산물 대가',
        descZh: '螃蟹、对虾、扇贝、皮皮虾等新鲜海味，大铁盘蒸制或爆炒。',
        descKo: '게·대하·가리비·갯가재 등 신선 해산물을 대형 철판에 쪄내거나 볶아냄.',
        features: '地方招牌 · 海鲜盛宴', imgIcon: '🦞', imgColor: Color(0xFFD84315)),
      Food(nameZh: '日照煎饼', nameKo: '르자오 젠빙',
        descZh: '小米玉米等杂粮为原料，薄如纸香脆可口，可卷大葱虾皮食用。',
        descKo: '좁쌀·옥수수 등 잡곡 원료. 종이처럼 얇고 바삭.',
        features: '传统主食 · 非遗美食', imgIcon: '🫓', imgColor: Color(0xFFF9A825)),
      Food(nameZh: '西施舌', nameKo: '서시설',
        descZh: '日照海域特产贝类，形似美女舌头得名。肉质细嫩味道极鲜。',
        descKo: '르자오 해역 특산 조개. 육질 부드럽고 감칠맛 뛰어남.',
        features: '海产珍品 · 季节限定', imgIcon: '🐚', imgColor: Color(0xFFAD1457)),
      Food(nameZh: '日照绿茶', nameKo: '르자오 녹차',
        descZh: '中国最北端绿茶产区，高纬度昼夜温差大，叶片厚香气浓耐冲泡。',
        descKo: '중국 최북단 녹차 산지. 고위도·큰 일교차로 잎 두껍고 향 진함.',
        features: '地理标志产品 · 江北第一茶', imgIcon: '🍵', imgColor: Color(0xFF33691E)),
      Food(nameZh: '海沙子面', nameKo: '하이샤쯔 몐',
        descZh: '用极小贝类「海沙子」熬浓汤做面卤，鲜香浓郁，本地人最爱。',
        descKo: '아주 작은 조개로 진한 육수 내어 면에 부음. 현지인 최애.',
        features: '地方特色 · 渔家风味', imgIcon: '🍜', imgColor: Color(0xFFBF360C)),
    ],
    routes: [
      Route(nameZh: '一日滨海休闲游', nameKo: '1일 해변 레저', duration: '1天',
        stops: [
          RouteStop('清晨：灯塔看日出', '새벽: 등대 일출 감상'),
          RouteStop('上午：万平口沙滩', '오전: 완핑커우 모래사장'),
          RouteStop('中午：海鲜大咖', '점심: 해산물 대가'),
          RouteStop('下午：森林公园骑行', '오후: 삼림 공원 자전거'),
        ]),
      Route(nameZh: '两日山海风光游', nameKo: '2일 산해 풍경', duration: '2天',
        stops: [
          RouteStop('Day1：灯塔日出 → 万平口 → 森林公园', 'Day1: 등대 일출 → 완핑커우 → 삼림 공원'),
          RouteStop('Day2：五莲山 → 九仙山 → 绿茶品鉴 → 返程', 'Day2: 우롄산 → 지우셴산 → 녹차 시음 → 귀환'),
        ]),
      Route(nameZh: '三日深度体验游', nameKo: '3일 심층 체험', duration: '3天',
        stops: [
          RouteStop('Day1：灯塔 → 万平口 → 海鲜夜市', 'Day1: 등대 → 완핑커우 → 해산물 야시장'),
          RouteStop('Day2：五莲山 → 光明寺 → 九仙山', 'Day2: 우롄산 → 광명사 → 지우셴산'),
          RouteStop('Day3：刘家湾赶海 → 绿茶茶园 → 返程', 'Day3: 류자완 갯벌 체험 → 녹차 다원 → 귀환'),
        ]),
    ],
  ),
  CityData(
    key: 'guangzhou', nameZh: '广州', nameKo: '광저우',
    taglineZh: '千年商都 · 食在广州', taglineKo: '천년 상업 도시 · 미식의 수도',
    icon: '🌸', headerColor: Color(0xFFB71C1C), accentColor: Color(0xFFEF9A9A),
    descZh: '广州市位于广东省中南部，广东省省会。总面积7434平方公里，常住人口约1880万。拥有2200多年建城史，是岭南文化中心地。',
    descKo: '광저우시는 광둥성 성도. 총면적 7,434km², 상주인구 약 1,880만. 2,200년 이상 역사의 링난 문화 중심지.',
    highlights: [
      Highlight('千年商都', '천년 상업 도시'),
      Highlight('美食之都（食在广州）', '미식의 수도'),
      Highlight('国家中心城市', '국가 중심 도시'),
      Highlight('花城', '꽃의 도시'),
    ],
    attractions: [
      Attraction(nameZh: '广州塔（小蛮腰）', nameKo: '광저우 타워',
        descZh: '广州地标，总高600米中国第一高塔。世界最高摩天轮和户外观景平台。',
        descKo: '광저우 랜드마크, 600m 중국 최고 타워. 세계 최고 관람차·야외 전망대.',
        tags: ['地标建筑', '5A景区', '观景'], famous: '488米观景台·摩天轮·极速云霄',
        imgIcon: '🗼', imgColor: Color(0xFFFF6F00)),
      Attraction(nameZh: '白云山风景区', nameKo: '바이윈산 풍경구',
        descZh: '南粤名山，5A级景区「羊城第一秀」。登摩星岭俯瞰广州全景。',
        descKo: '남월 명산, 5A급 \'양성 제일의 빼어난 산\'. 모싱링에서 광저우 전경 감상.',
        tags: ['5A景区', '城市绿肺', '登高'], famous: '摩星岭·桃花涧·鸣春谷',
        imgIcon: '🏞️', imgColor: Color(0xFF2E7D32)),
      Attraction(nameZh: '陈家祠（陈氏书院）', nameKo: '천씨 사당',
        descZh: '岭南建筑艺术明珠。木雕石雕砖雕陶塑铁铸工艺精湛，百粤冠祠。',
        descKo: '링난 건축 예술의 보석. 목각·석각·벽돌조각·도자기 정교.',
        tags: ['全国文保', '4A景区', '岭南建筑'], famous: '三雕二塑一铸一画',
        imgIcon: '🏛️', imgColor: Color(0xFF4E342E)),
      Attraction(nameZh: '沙面岛', nameKo: '샤몐다오',
        descZh: '珠江沙洲，曾是英法租界，保留大量19世纪欧陆风格建筑。',
        descKo: '주강 사주, 영국·프랑스 조계지였음. 19세기 유럽풍 건축물 다수 보존.',
        tags: ['历史街区', '欧陆建筑', '免费'], famous: '露德圣母堂·沙面大街·白天鹅宾馆',
        imgIcon: '🏰', imgColor: Color(0xFF78909C)),
      Attraction(nameZh: '长隆旅游度假区', nameKo: '창룽 관광 휴양구',
        descZh: '5A级景区，集野生动物世界、欢乐世界、水上乐园、国际大马戏于一体。',
        descKo: '5A급, 야생동물원·놀이공원·워터파크·서커스 집결.',
        tags: ['5A景区', '主题乐园', '亲子'], famous: '大熊猫三胞胎·垂直过山车',
        imgIcon: '🎢', imgColor: Color(0xFFC62828)),
    ],
    foods: [
      Food(nameZh: '广式早茶', nameKo: '광식 조차 (一盅两件)',
        descZh: '广州饮食文化灵魂。虾饺烧卖叉烧包凤爪肠粉，配茶慢品人生。',
        descKo: '광저우 식문화 영혼. 딤섬·샤오마이·차슈바오·닭발·창펀, 차와 함께.',
        features: '世界非遗 · 生活方式', imgIcon: '🫖', imgColor: Color(0xFFD84315)),
      Food(nameZh: '白切鸡', nameKo: '바이체지',
        descZh: '粤菜头牌，清远鸡浸煮至皮爽肉滑，蘸姜葱油食用鲜美至极。',
        descKo: '광둥 요리 대표. 칭위안 닭 은근히 삶아 껍질 쫄깃·살 부드러움.',
        features: '粤菜经典 · 清远鸡', imgIcon: '🍗', imgColor: Color(0xFFF9A825)),
      Food(nameZh: '广式烧鹅', nameKo: '광식 소아',
        descZh: '广州烧腊之王。乌鬃鹅秘制酱料腌制明炉烤制，皮脆肉嫩汁多。',
        descKo: '광저우 구이 왕. 비법 소스 재운 후 화덕 구이. 껍질 바삭·육즙 풍부.',
        features: '烧腊之王 · 街坊美食', imgIcon: '🦆', imgColor: Color(0xFFBF360C)),
      Food(nameZh: '艇仔粥', nameKo: '팅짜이저우',
        descZh: '源自珠江水上人家，鱼片虾仁鱿鱼花生油条入粥，粥底绵滑。',
        descKo: '주강 수상 가정 유래. 생선회·새우·오징어·땅콩·유탸오 넣어.',
        features: '水上人家传统 · 广州名粥', imgIcon: '🥣', imgColor: Color(0xFF6D4C41)),
      Food(nameZh: '广式糖水', nameKo: '광식 탕수이',
        descZh: '广州人的甜蜜日常。双皮奶、杨枝甘露、红豆沙、芝麻糊，种类繁多。',
        descKo: '광저우인 달콤한 일상. 더블 스킨 밀크·망고 사고·팥죽·깨죽 다양.',
        features: '甜品文化 · 四季皆宜', imgIcon: '🍧', imgColor: Color(0xFFAD1457)),
    ],
    routes: [
      Route(nameZh: '一日经典游', nameKo: '1일 클래식', duration: '1天',
        stops: [
          RouteStop('上午：陈家祠 → 沙面岛', '오전: 천씨 사당 → 샤몐다오'),
          RouteStop('中午：饮早茶', '점심: 조차 (딤섬)'),
          RouteStop('下午：广州塔 → 花城广场', '오후: 광저우 타워 → 꽃의 도시 광장'),
          RouteStop('晚上：珠江夜游', '저녁: 주강 야간 유람'),
        ]),
      Route(nameZh: '两日深度美食游', nameKo: '2일 미식 투어', duration: '2天',
        stops: [
          RouteStop('Day1：早茶 → 陈家祠 → 沙面 → 广州塔夜景', 'Day1: 조차 → 천씨 사당 → 샤몐 → 광저우 타워 야경'),
          RouteStop('Day2：白云山 → 烧鹅午餐 → 荔枝湾 → 返程', 'Day2: 바이윈산 → 소아 점심 → 리즈완 → 귀환'),
        ]),
      Route(nameZh: '三日全景欢乐游', nameKo: '3일 전경 해피', duration: '3天',
        stops: [
          RouteStop('Day1：早茶 → 陈家祠 → 珠江夜游', 'Day1: 조차 → 천씨 사당 → 주강 야간 유람'),
          RouteStop('Day2：长隆野生动物世界+大马戏', 'Day2: 창룽 야생동물원 + 대형 서커스'),
          RouteStop('Day3：白云山 → 广州塔 → 返程', 'Day3: 바이윈산 → 광저우 타워 → 귀환'),
        ]),
    ],
  ),
];

// ==================== 主 App ====================

class TravelApp extends StatelessWidget {
  const TravelApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '中国家乡旅行推荐',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8B4513)),
        useMaterial3: true,
        fontFamily: 'sans-serif',
      ),
      home: const CitySelectPage(),
    );
  }
}

// ==================== 城市选择页 ====================

class CitySelectPage extends StatelessWidget {
  const CitySelectPage({super.key});

  static const _cityBg = {
    'jining':    Color(0xFFFFF3E0),
    'suqian':    Color(0xFFF3E5F5),
    'rizhao':    Color(0xFFE0F2F1),
    'guangzhou': Color(0xFFFFEBEE),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      body: Column(
        children: [
          Container(
            color: const Color(0xFF3E2723),
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 48, 24, 24),
            child: const Column(
              children: [
                Text('🏙️  中国家乡旅行推荐', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFFFFF8E1))),
                SizedBox(height: 4),
                Text('중국 고향 여행 추천', style: TextStyle(fontSize: 16, color: Color(0xFFBCAAA4))),
                SizedBox(height: 8),
                Text('请选择您的家乡城市  /  고향 도시를 선택하세요', style: TextStyle(fontSize: 13, color: Color(0xFFBCAAA4))),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.5,
                children: cities.map((city) => _CityCard(city: city, bgColor: _cityBg[city.key]!)).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CityCard extends StatelessWidget {
  final CityData city;
  final Color bgColor;
  const _CityCard({required this.city, required this.bgColor});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CityDetailPage(city: city))),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        color: bgColor,
        child: Column(
          children: [
            Container(height: 6, decoration: BoxDecoration(color: city.headerColor, borderRadius: const BorderRadius.vertical(top: Radius.circular(12)))),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(city.icon, style: const TextStyle(fontSize: 36)),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(city.nameZh, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: city.headerColor)),
                        const SizedBox(width: 6),
                        Text(city.nameKo, style: const TextStyle(fontSize: 12, color: Color(0xFF8D6E63))),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(city.taglineZh, style: TextStyle(fontSize: 10, color: city.accentColor), textAlign: TextAlign.center),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== 城市详情页（带底部导航）====================

class CityDetailPage extends StatefulWidget {
  final CityData city;
  const CityDetailPage({super.key, required this.city});
  @override
  State<CityDetailPage> createState() => _CityDetailPageState();
}

class _CityDetailPageState extends State<CityDetailPage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final city = widget.city;
    final pages = [
      HomePage(city: city),
      AttractionsPage(city: city),
      FoodsPage(city: city),
      RoutesPage(city: city),
      AiInfoPage(city: city),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      appBar: AppBar(
        backgroundColor: city.headerColor,
        foregroundColor: Colors.white,
        title: Row(
          children: [
            Text(city.icon, style: const TextStyle(fontSize: 22)),
            const SizedBox(width: 8),
            Text('${city.nameZh}  ${city.nameKo}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
          ],
        ),
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: city.headerColor,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (i) => setState(() => _selectedIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: '首页/홈'),
          BottomNavigationBarItem(icon: Icon(Icons.landscape), label: '景点/명소'),
          BottomNavigationBarItem(icon: Icon(Icons.restaurant), label: '美食/음식'),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: '路线/코스'),
          BottomNavigationBarItem(icon: Icon(Icons.smart_toy), label: 'AI'),
        ],
      ),
    );
  }
}

// ==================== 首页 ====================

class HomePage extends StatelessWidget {
  final CityData city;
  const HomePage({super.key, required this.city});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionTitle(title: '${city.nameZh}欢迎您', sub: '${city.nameKo}에 오신 것을 환영합니다'),
          _InfoCard(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('🏙️ ${city.nameZh}概况 / ${city.nameKo} 개요',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: city.headerColor)),
              const SizedBox(height: 8),
              Text(city.descZh, style: const TextStyle(fontSize: 14, color: Color(0xFF4E342E))),
              const SizedBox(height: 4),
              Text(city.descKo, style: const TextStyle(fontSize: 12, color: Color(0xFF8D6E63))),
            ],
          )),
          const SizedBox(height: 12),
          _InfoCard(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('✨ 城市亮点 / 도시 하이라이트',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: city.headerColor)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8, runSpacing: 8,
                children: city.highlights.map((h) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(color: city.accentColor, borderRadius: BorderRadius.circular(8)),
                  child: Column(
                    children: [
                      Text(h.zh, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
                      Text(h.ko, style: const TextStyle(fontSize: 10, color: Color(0xFF3E2723))),
                    ],
                  ),
                )).toList(),
              ),
            ],
          )),
        ],
      ),
    );
  }
}

// ==================== 景点页 ====================

class AttractionsPage extends StatelessWidget {
  final CityData city;
  const AttractionsPage({super.key, required this.city});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: city.attractions.length + 1,
      itemBuilder: (context, i) {
        if (i == 0) return _SectionTitle(title: '代表旅游景点', sub: '대표 관광지');
        final idx = i - 1;
        final a = city.attractions[idx];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Card(
            elevation: 3,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 图片
                SizedBox(
                  height: 200,
                  width: double.infinity,
                  child: Image.asset(
                    'assets/images/attractions/${city.key}_${idx + 1}.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: a.imgColor,
                      child: Center(child: Text(a.imgIcon, style: const TextStyle(fontSize: 60))),
                    ),
                  ),
                ),
                // 标题栏
                Container(
                  color: a.imgColor,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Row(
                    children: [
                      Expanded(child: Text(a.nameZh, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white))),
                      Text(a.nameKo, style: const TextStyle(fontSize: 11, color: Color(0xFFFFE0B2))),
                    ],
                  ),
                ),
                // 内容
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(a.descZh, style: const TextStyle(fontSize: 13, color: Color(0xFF4E342E))),
                      const SizedBox(height: 4),
                      Text(a.descKo, style: const TextStyle(fontSize: 11, color: Color(0xFF8D6E63))),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 6, runSpacing: 4,
                        children: a.tags.map((t) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(color: const Color(0xFFEFEBE9), borderRadius: BorderRadius.circular(4)),
                          child: Text('#$t', style: const TextStyle(fontSize: 11, color: Color(0xFF5D4037))),
                        )).toList(),
                      ),
                      const SizedBox(height: 6),
                      Text('📍 必看/필수관람：${a.famous}', style: TextStyle(fontSize: 11, color: city.accentColor)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ==================== 美食页 ====================

class FoodsPage extends StatelessWidget {
  final CityData city;
  const FoodsPage({super.key, required this.city});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: city.foods.length + 1,
      itemBuilder: (context, i) {
        if (i == 0) return _SectionTitle(title: '代表美食', sub: '대표 음식');
        final idx = i - 1;
        final f = city.foods[idx];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Card(
            elevation: 3,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                SizedBox(
                  width: 120, height: 130,
                  child: Image.asset(
                    'assets/images/foods/${city.key}_${idx + 1}.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: f.imgColor,
                      child: Center(child: Text(f.imgIcon, style: const TextStyle(fontSize: 40))),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(child: Text(f.nameZh, style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: city.headerColor))),
                            Text(f.nameKo, style: const TextStyle(fontSize: 10, color: Color(0xFF8D6E63))),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(f.descZh, style: const TextStyle(fontSize: 12, color: Color(0xFF4E342E)), maxLines: 2, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 4),
                        Text(f.descKo, style: const TextStyle(fontSize: 10, color: Color(0xFF8D6E63)), maxLines: 1, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(color: f.imgColor, borderRadius: BorderRadius.circular(4)),
                          child: Text('🏷 ${f.features}', style: const TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ==================== 路线页 ====================

class RoutesPage extends StatelessWidget {
  final CityData city;
  const RoutesPage({super.key, required this.city});

  static const _routeColors = [Color(0xFFE65100), Color(0xFF1565C0), Color(0xFF6A1B9A)];
  static const _routeIcons = ['☀️', '🌅', '🌟'];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: city.routes.length + 1,
      itemBuilder: (context, i) {
        if (i == 0) return _SectionTitle(title: '推荐旅行路线', sub: '추천 여행 코스');
        final idx = i - 1;
        final r = city.routes[idx];
        final rc = _routeColors[idx];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Card(
            elevation: 3,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  color: rc,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    children: [
                      Text('${_routeIcons[idx]}  ${r.nameZh}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white)),
                      const Spacer(),
                      Text(r.nameKo, style: const TextStyle(fontSize: 11, color: Color(0xFFFFE0B2))),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(10)),
                        child: Text(r.duration, style: const TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: r.stops.asMap().entries.map((e) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 28, height: 28,
                            decoration: BoxDecoration(color: rc, shape: BoxShape.circle),
                            alignment: Alignment.center,
                            child: Text('${e.key + 1}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                          ),
                          const SizedBox(width: 12),
                          Expanded(child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(e.value.zh, style: const TextStyle(fontSize: 13, color: Color(0xFF4E342E))),
                              Text(e.value.ko, style: const TextStyle(fontSize: 11, color: Color(0xFF8D6E63))),
                            ],
                          )),
                        ],
                      ),
                    )).toList(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ==================== AI 使用页 ====================

class AiInfoPage extends StatelessWidget {
  final CityData city;
  const AiInfoPage({super.key, required this.city});

  @override
  Widget build(BuildContext context) {
    const items = [
      ('📝 内容生成 / 콘텐츠 생성', '景区介绍文本由AI辅助生成和润色。\n관광지 소개 텍스트는 AI가 생성 및 윤색했습니다.'),
      ('🌐 双语翻译 / 이중 언어 번역', '中韩双语翻译由AI辅助完成。\n중한 이중 언어 번역은 AI가 보조했습니다.'),
      ('🗺️ 路线规划 / 경로 계획', '旅行路线由AI根据景点距离等因素优化。\n여행 경로는 AI가 최적화했습니다.'),
      ('💻 代码框架 / 코드 프레임', '程序代码框架由AI辅助搭建。\n프로그램 코드 프레임은 AI의 보조로 구축되었습니다.'),
      ('🎨 界面设计 / UI 디자인', '配色方案和布局设计由AI辅助生成。\n색상 구성 및 레이아웃은 AI가 보조했습니다.'),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionTitle(title: 'AI 使用内容', sub: 'AI 활용 내용'),
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('🤖 AI 辅助开发说明', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: city.headerColor)),
                  const SizedBox(height: 12),
                  ...items.map((item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: const Color(0xFFFAF6F2), borderRadius: BorderRadius.circular(8)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.$1, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF5D4037))),
                          const SizedBox(height: 4),
                          Text(item.$2, style: const TextStyle(fontSize: 12, color: Color(0xFF4E342E))),
                        ],
                      ),
                    ),
                  )),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(8)),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('※ AI 사용 고지 / AI 使用声明', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFFF57F17))),
                        SizedBox(height: 4),
                        Text('본 프로그램의 텍스트 콘텐츠, 번역, 코드 및 디자인 요소는 AI 기술을 활용하여 생성되었습니다.\n本程序的文本内容、翻译、代码及设计元素均借助AI技术生成。',
                          style: TextStyle(fontSize: 11, color: Color(0xFFE65100))),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== 公用组件 ====================

class _SectionTitle extends StatelessWidget {
  final String title, sub;
  const _SectionTitle({required this.title, required this.sub});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF3E2723))),
          Text(sub, style: const TextStyle(fontSize: 12, color: Color(0xFF8D6E63))),
          const SizedBox(height: 6),
          const Divider(color: Color(0xFFD7CCC8), thickness: 1.5),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final Widget child;
  const _InfoCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(padding: const EdgeInsets.all(16), child: child),
    );
  }
}
