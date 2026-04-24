import 'package:flutter/material.dart';

void main() {
  runApp(InvestLinkApp());
}

class InvestLinkApp extends StatefulWidget {
  @override
  _InvestLinkAppState createState() => _InvestLinkAppState();
}

class _InvestLinkAppState extends State<InvestLinkApp> {
  ThemeData _themeData = ThemeData(
    primarySwatch: Colors.deepPurple,
    brightness: Brightness.light,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    cardTheme: CardTheme(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    appBarTheme: AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: Colors.deepPurple,
      foregroundColor: Colors.white,
    ),
  );

  void _changeTheme(ThemeData theme) {
    setState(() {
      _themeData = theme;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'InvestLink',
      theme: _themeData,
      home: MainNavigation(onThemeChanged: _changeTheme),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainNavigation extends StatefulWidget {
  final ValueChanged<ThemeData> onThemeChanged;

  MainNavigation({required this.onThemeChanged});

  @override
  _MainNavigationState createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      HomePage(),
      MarketInfoPage(),
      SettingsPage(onThemeChanged: widget.onThemeChanged),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            label: 'Market Info',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _formKey = GlobalKey<FormState>();
  final _ageController = TextEditingController();
  final Map<String, bool> _riskPreferences = {
    'Low (e.g. Bonds, FDs)': false,
    'Moderate (e.g. Mutual Funds)': false,
    'High (e.g. Stocks, Crypto)': false,
  };
  String? _selectedPlan;

  @override
  void dispose() {
    _ageController.dispose();
    super.dispose();
  }

  void _submitDetails() {
    if (_formKey.currentState?.validate() ?? false) {
      String selectedRisk = _riskPreferences.entries
          .where((element) => element.value)
          .map((e) => e.key.split(' ').first)
          .join(", ");

      if (selectedRisk.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Please select at least one risk preference.'),
            behavior: SnackBarBehavior.floating,
          ),
        );
        return;
      }

      if (_selectedPlan == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Please select an investment timeline.'),
            behavior: SnackBarBehavior.floating,
          ),
        );
        return;
      }

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => RecommendationPage(
            age: _ageController.text,
            riskPreference: selectedRisk,
            plan: _selectedPlan!,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('InvestLink Dashboard'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Personal Details',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 16),
                      TextFormField(
                        controller: _ageController,
                        decoration: InputDecoration(
                          labelText: 'Enter your age',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          prefixIcon: Icon(Icons.person),
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your age';
                          }
                          if (int.tryParse(value) == null) {
                            return 'Please enter a valid number';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Risk Capacity',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      ..._riskPreferences.keys.map((String key) {
                        return CheckboxListTile(
                          title: Text(key),
                          value: _riskPreferences[key],
                          activeColor: Theme.of(context).primaryColor,
                          onChanged: (bool? value) {
                            setState(() {
                              _riskPreferences[key] = value ?? false;
                            });
                          },
                        );
                      }).toList(),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Investment Timeline',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      ...['Upto 6 months', '6 months to 2 years', '2 years to 5 years', 'Above 5 years']
                          .map((plan) => RadioListTile<String>(
                                title: Text(plan),
                                value: plan,
                                groupValue: _selectedPlan,
                                activeColor: Theme.of(context).primaryColor,
                                onChanged: (String? value) {
                                  setState(() {
                                    _selectedPlan = value;
                                  });
                                },
                              ))
                          .toList(),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: _submitDetails,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: Colors.white,
                ),
                child: Text(
                  'Get Recommendations',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class RecommendationPage extends StatefulWidget {
  final String age;
  final String riskPreference;
  final String plan;

  RecommendationPage({
    required this.age,
    required this.riskPreference,
    required this.plan,
  });

  @override
  _RecommendationPageState createState() => _RecommendationPageState();
}

class _RecommendationPageState extends State<RecommendationPage> {
  final _amountController = TextEditingController();
  double? _roi;
  double? _investment;
  List<String> _recommendations = [];

  @override
  void initState() {
    super.initState();
    _generateRecommendations();
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _calculateROI() {
    double amount = double.tryParse(_amountController.text) ?? 0.0;
    if (amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enter a valid investment amount')),
      );
      return;
    }

    double roiPercentage;
    if (widget.riskPreference.contains('High')) {
      roiPercentage = 12.0;
    } else if (widget.riskPreference.contains('Moderate')) {
      roiPercentage = 9.0;
    } else if (widget.riskPreference.contains('Low')) {
      roiPercentage = 6.0;
    } else {
      roiPercentage = 0.0;
    }

    setState(() {
      _investment = amount;
      _roi = amount + (amount * roiPercentage / 100);
    });
  }

  void _generateRecommendations() {
    List<String> recommendations = [];
    int parsedAge = int.tryParse(widget.age) ?? 30; // Fallback if parsing fails

    if (parsedAge < 30) {
      recommendations.add("Consider allocating a higher percentage to high-growth options like stocks or ETFs, as you have a longer time horizon to recover from market volatility.");
    } else if (parsedAge >= 30 && parsedAge < 50) {
      recommendations.add("A balanced portfolio with a mix of equities (for growth) and debt (for stability) is recommended.");
    } else {
      recommendations.add("Focus on capital preservation. Low-risk investments like bonds, fixed deposits, or senior citizen savings schemes are preferable.");
    }

    if (widget.riskPreference.contains('High')) {
      recommendations.add("Aggressive options: Direct Equity, Sectoral Mutual Funds, Small-Cap Funds, or Cryptocurrency.");
    } else if (widget.riskPreference.contains('Moderate')) {
      recommendations.add("Balanced options: Index Funds, Large/Mid-Cap Mutual Funds, or Corporate Bonds.");
    } else if (widget.riskPreference.contains('Low')) {
      recommendations.add("Conservative options: Government Bonds, Bank FDs, Post Office Schemes, Gold, or Liquid Funds.");
    }

    if (widget.plan.contains('Above')) {
      recommendations.add("Long-term horizon: Real Estate, PPF, or long-term equity funds.");
    } else {
      recommendations.add("Short-term horizon: Liquid funds, short-term debt funds, or high-yield savings accounts.");
    }

    setState(() {
      _recommendations = recommendations;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Your Recommendations'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: Theme.of(context).primaryColor.withOpacity(0.1),
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Profile Summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text('Age: ${widget.age}', style: TextStyle(fontSize: 16)),
                    Text('Risk: ${widget.riskPreference}', style: TextStyle(fontSize: 16)),
                    Text('Timeline: ${widget.plan}', style: TextStyle(fontSize: 16)),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Strategy Recommendations',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 16),
                    ..._recommendations.map((rec) => Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.check_circle, color: Theme.of(context).primaryColor, size: 20),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(rec, style: TextStyle(fontSize: 15, height: 1.4)),
                              ),
                            ],
                          ),
                        )),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ROI Calculator',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 16),
                    TextField(
                      controller: _amountController,
                      decoration: InputDecoration(
                        labelText: 'Investment Amount (\$) ',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.attach_money),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _calculateROI,
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(double.infinity, 50),
                      ),
                      child: Text('Calculate Expected Return'),
                    ),
                    if (_roi != null && _investment != null) ...[
                      SizedBox(height: 20),
                      Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.green),
                        ),
                        child: Column(
                          children: [
                            Text(
                              'Estimated Return (1 Year)',
                              style: TextStyle(color: Colors.green[800], fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 8),
                            Text(
                              '\$${_roi!.toStringAsFixed(2)}',
                              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green[900]),
                            ),
                          ],
                        ),
                      ),
                    ],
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

class MarketInfoPage extends StatelessWidget {
  final List<Map<String, String>> _assets = [
    {
      'title': 'Mutual Funds',
      'desc': 'Professionally managed investment funds that pool money from many investors to purchase securities.',
      'risk': 'Low to High',
      'icon': 'pie_chart'
    },
    {
      'title': 'Stocks (Equities)',
      'desc': 'Shares representing ownership in a company. High potential returns but subject to market volatility.',
      'risk': 'High',
      'icon': 'trending_up'
    },
    {
      'title': 'Fixed Deposits (FDs)',
      'desc': 'A financial instrument provided by banks offering a higher rate of interest than a regular savings account until the given maturity date.',
      'risk': 'Very Low',
      'icon': 'account_balance'
    },
    {
      'title': 'Cryptocurrency',
      'desc': 'Digital or virtual currency secured by cryptography. Highly volatile and speculative.',
      'risk': 'Very High',
      'icon': 'currency_bitcoin'
    },
  ];

  IconData _getIcon(String iconName) {
    switch (iconName) {
      case 'pie_chart': return Icons.pie_chart;
      case 'trending_up': return Icons.trending_up;
      case 'account_balance': return Icons.account_balance;
      case 'currency_bitcoin': return Icons.currency_bitcoin;
      default: return Icons.attach_money;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Market Information'),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16.0),
        itemCount: _assets.length,
        itemBuilder: (context, index) {
          final asset = _assets[index];
          return Card(
            margin: EdgeInsets.only(bottom: 16),
            child: ExpansionTile(
              leading: CircleAvatar(
                backgroundColor: Theme.of(context).primaryColor.withOpacity(0.2),
                child: Icon(_getIcon(asset['icon']!), color: Theme.of(context).primaryColor),
              ),
              title: Text(asset['title']!, style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Risk Level: ${asset['risk']}'),
              children: [
                Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text(
                    asset['desc']!,
                    style: TextStyle(fontSize: 15, height: 1.4),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  final ValueChanged<ThemeData> onThemeChanged;

  SettingsPage({required this.onThemeChanged});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.light_mode),
                  title: Text('Light Theme'),
                  onTap: () {
                    onThemeChanged(ThemeData.light().copyWith(
                      primaryColor: Colors.deepPurple,
                      appBarTheme: AppBarTheme(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        centerTitle: true,
                        elevation: 0,
                      ),
                      cardTheme: CardTheme(
                        elevation: 4,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      )
                    ));
                  },
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.dark_mode),
                  title: Text('Dark Theme'),
                  onTap: () {
                    onThemeChanged(ThemeData.dark().copyWith(
                      primaryColor: Colors.deepPurpleAccent,
                      appBarTheme: AppBarTheme(
                        backgroundColor: Colors.grey[900],
                        centerTitle: true,
                        elevation: 0,
                      ),
                      cardTheme: CardTheme(
                        elevation: 4,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      )
                    ));
                  },
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.color_lens),
                  title: Text('Teal Theme'),
                  onTap: () {
                    onThemeChanged(ThemeData(
                      primarySwatch: Colors.teal,
                      brightness: Brightness.light,
                      appBarTheme: AppBarTheme(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                        centerTitle: true,
                        elevation: 0,
                      ),
                      cardTheme: CardTheme(
                        elevation: 4,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      )
                    ));
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: Icon(Icons.info),
              title: Text('About InvestLink'),
              subtitle: Text('Version 1.0.0'),
              onTap: () {
                showAboutDialog(
                  context: context,
                  applicationName: 'InvestLink',
                  applicationVersion: '1.0.0',
                  applicationIcon: Icon(Icons.account_balance_wallet, size: 40, color: Theme.of(context).primaryColor),
                  children: [
                    Text('InvestLink helps you calculate and visualize your investment returns based on your selected risk preferences and plans.'),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
