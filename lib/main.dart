import 'package:flutter/material.dart';

void main() {
  runApp(const BookReportApp());
}

class BookReportApp extends StatelessWidget {
  const BookReportApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '1984 Book Report',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF050505),
        primaryColor: const Color(0xFFD32F2F),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFD32F2F),
          secondary: Color(0xFFE0E0E0),
        ),
        fontFamily: 'Roboto',
      ),
      home: const MainScreen(),
    );
  }
}

class ContentElement {
  final String title;
  final IconData icon;
  final String tweetText; // 트위터 스타일로 보여줄 핵심 문장

  ContentElement({
    required this.title,
    required this.icon,
    required this.tweetText,
  });
}

class TabData {
  final String tabTitle;
  final IconData tabIcon;
  final List<ContentElement> elements;

  TabData({
    required this.tabTitle,
    required this.tabIcon,
    required this.elements,
  });
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  late final List<TabData> _tabs = [
    TabData(
      tabTitle: '세계관',
      tabIcon: Icons.public,
      elements: [
        ContentElement(
          title: '3개의 거대 국가',
          icon: Icons.map,
          tweetText: '세계는 큰 핵전쟁 이후로 오세아니아, 유라시아, 동아시아라는 3개의 큰 국가로 나뉘었다.',
        ),
        ContentElement(
          title: '빅 브라더',
          icon: Icons.person_remove,
          tweetText: '오세아니아는 당의 독재 체제이며, 그 위에는 절대 권력자인 빅 브라더가 존재한다.',
        ),
        ContentElement(
          title: '텔레스크린',
          icon: Icons.camera_alt,
          tweetText: '집안과 거리에는 텔레스크린이라고 불리는 감시 장치가 설치되어 24시간 사람들을 감시한다.',
        ),
        ContentElement(
          title: '사상경찰',
          icon: Icons.local_police,
          tweetText: '당에 반하는 조금의 생각이라도 가진 사람은 어김없이 사상경찰이 잡아간다.',
        ),
      ],
    ),
    TabData(
      tabTitle: '인물 & 줄거리',
      tabIcon: Icons.menu_book,
      elements: [
        ContentElement(
          title: '윈스턴 스미스',
          icon: Icons.edit_document,
          tweetText:
              '주인공 윈스턴은 당의 과거 기록을 조작하는 당원이지만, 독재 체제에 회의감을 품고 일기를 쓰며 저항한다.',
        ),
        ContentElement(
          title: '줄리아와의 사랑',
          icon: Icons.favorite,
          tweetText: '줄리아 역시 당원이었지만, 윈스턴과 사랑에 빠지며 당이 철저히 금지한 개인의 감정과 사랑을 추구한다.',
        ),
        ContentElement(
          title: '함정과 고문',
          icon: Icons.warning,
          tweetText: '당의 스파이 오브라이언의 함정에 빠져 규칙을 깬 것이 발각되고, 끔찍한 고문을 받으며 세뇌당한다.',
        ),
        ContentElement(
          title: '비극적 결말',
          icon: Icons.heart_broken,
          tweetText: '결국 그는 자신의 모든 자아를 잃고 빅 브라더를 진심으로 사랑했다고 말하며 이야기가 끝난다.',
        ),
      ],
    ),
    TabData(
      tabTitle: '지배 체제',
      tabIcon: Icons.psychology,
      elements: [
        ContentElement(
          title: '신어 (Newspeak)',
          icon: Icons.translate,
          tweetText:
              '오세아니아의 당은 인간의 사유 능력을 마비시키고 반란을 막기 위해 새로운 언어인 신어를 제정하고 구어를 말살한다.',
        ),
        ContentElement(
          title: '개념의 소거',
          icon: Icons.speaker_notes_off,
          tweetText:
              '어려운 단어들을 단순한 말로 고쳐버림으로써, 단어가 가진 부가적인 개념과 감정 자체를 지워버려 생각을 통제한다.',
        ),
        ContentElement(
          title: '이중 사고 (Doublethink)',
          icon: Icons.sync_problem,
          tweetText:
              '서로 상반된 개념이더라도 둘이 동시에 존재한다고 믿게 하여 거짓과 진실을 모두 받아들이고 당에 충성하게 선전한다.',
        ),
        ContentElement(
          title: '과거 조작',
          icon: Icons.history_toggle_off,
          tweetText: '당의 무결성을 증명하기 위해 과거의 기록을 현재 당이 원하는 대로 끊임없이 조작한다.',
        ),
      ],
    ),
    TabData(
      tabTitle: '현대 사회',
      tabIcon: Icons.smartphone,
      elements: [
        ContentElement(
          title: '확증 편향과 가짜 뉴스',
          icon: Icons.filter_alt,
          tweetText:
              '현대는 인터넷에 AI 가짜 뉴스가 판치고, 알고리즘이 짜놓은 확증 편향 속에서 믿고 싶은 정보만 수용하여 서로 싸운다.',
        ),
        ContentElement(
          title: '일차원적 사고',
          icon: Icons.bolt,
          tweetText:
              '본질을 분석하기보다는 알고리즘이 띄워주는 자극적인 숏폼과 밈을 보며 무의식적이고 일차원적으로 사고하게 된다.',
        ),
        ContentElement(
          title: '언어의 파괴',
          icon: Icons.gavel,
          tweetText:
              '대상을 ~혐, ~충 같은 자극적인 단어로 표현하며 스스로 언어를 파괴하고 사유의 영역을 자발적으로 좁혀간다.',
        ),
        ContentElement(
          title: '자발적 텔레스크린',
          icon: Icons.visibility,
          tweetText:
              '우리는 편의를 위해 대기업에 위기의식 없이 개인정보를 넘기며 스스로 텔레스크린을 주머니에 넣고 다닌다. 사생활이 발가벗겨지는 것에 큰 위기의식을 가져야 한다.',
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildCurrentTabContent(context),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Color(0xFF222222), width: 1.5)),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          backgroundColor: const Color(0xFF111111),
          selectedItemColor: Theme.of(context).primaryColor,
          unselectedItemColor: Colors.grey[700],
          type: BottomNavigationBarType.fixed,
          iconSize: 28,
          selectedFontSize: 14,
          unselectedFontSize: 12,
          items: _tabs.map((tab) {
            return BottomNavigationBarItem(
              icon: Padding(
                padding: const EdgeInsets.only(bottom: 6.0),
                child: Icon(tab.tabIcon),
              ),
              label: tab.tabTitle,
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildCurrentTabContent(BuildContext context) {
    final currentTab = _tabs[_currentIndex];
    final screenHeight = MediaQuery.of(context).size.height;

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverAppBar(
          expandedHeight: screenHeight,
          floating: false,
          pinned: true,
          stretch: true,
          backgroundColor: const Color(0xFF050505),
          elevation: 0,
          flexibleSpace: FlexibleSpaceBar(
            title: Text(
              currentTab.tabTitle,
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                letterSpacing: 2.0,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            centerTitle: true,
            stretchModes: const [
              StretchMode.zoomBackground,
              StretchMode.fadeTitle,
            ],
            background: Stack(
              fit: StackFit.expand,
              children: [
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFF3A0000), Color(0xFF050505)],
                      stops: [0.0, 0.8],
                    ),
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.remove_red_eye,
                      size: 160,
                      color: Colors.white.withOpacity(0.08),
                    ),
                    const SizedBox(height: 30),
                    Text(
                      '1984',
                      style: TextStyle(
                        fontSize: 80,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 24.0,
                        color: Colors.white.withOpacity(0.08),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  bottom: 30,
                  right: 30,
                  child: Text(
                    '10108 박유건',
                    style: TextStyle(
                      fontSize: 20, // 글씨 크기 약간 확대
                      fontWeight: FontWeight.w800, // 글씨 두께 더 두껍게
                      letterSpacing: 4.0,
                      color: Colors.white.withOpacity(
                        0.8,
                      ), // 투명도를 줄여서 훨씬 선명하게 보이도록 수정
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final element = currentTab.elements[index];
              return _buildElementCard(context, element);
            }, childCount: currentTab.elements.length),
          ),
        ),
      ],
    );
  }

  Widget _buildElementCard(BuildContext context, ContentElement element) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF2A2A2A), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(element: element),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 28.0,
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    element.icon,
                    color: Theme.of(context).primaryColor,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Text(
                    element.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: 1.0,
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.grey[700],
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  final ContentElement element;

  const DetailScreen({super.key, required this.element});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF050505),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Post',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 게시글 컨테이너
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF111111),
                border: Border.all(color: const Color(0xFF2A2A2A), width: 1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).primaryColor.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          element.icon,
                          color: Theme.of(context).primaryColor,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        element.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  Text(
                    element.tweetText,
                    style: const TextStyle(
                      fontSize: 22,
                      height: 1.6,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFFEFEFEF),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
