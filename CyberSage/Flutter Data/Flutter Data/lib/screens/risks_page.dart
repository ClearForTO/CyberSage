import 'package:flutter/material.dart';
import '../models/risk_data.dart';
import '../painters/starfield_painter.dart';
import 'detail_screen.dart';

class RisksPage extends StatefulWidget {
  const RisksPage({super.key});

  @override
  State<RisksPage> createState() => _RisksPageState();
}

class _RisksPageState extends State<RisksPage> {
  int? _tappedIndex;

  final List<RiskData> risks = [
    RiskData(
      title: 'Mental Health',
      icon: Icons.psychology,
      color: Colors.pinkAccent,
      description: 'Impact on mood and self-esteem',
      content:
          'Social media creates an environment of constant comparison. Users expose themselves to carefully curated highlight reels that present impossible standards of beauty, success, and happiness. This constant comparison triggers anxiety, depression, and low self-esteem.\n\nThe "like" and "comment" system on social platforms works similarly to gambling addiction. Variable rewards (unpredictable engagement) trigger dopamine releases that keep users coming back for more. Young people especially are vulnerable to this psychological mechanism.\n\nNegative comments, cyberbullying, and social rejection visible to audiences can cause lasting psychological harm. Studies show that every additional hour spent on social media correlates with increased rates of depression and anxiety.\n\nMindfulness-based interventions and limiting social media to 30 minutes daily have shown significant improvements in mental health scores. Taking regular digital detoxes helps reset dopamine sensitivity and improves overall wellbeing.',
    ),
    RiskData(
      title: 'Cyberbullying',
      icon: Icons.warning,
      color: Colors.redAccent,
      description: 'Online harassment and abuse',
      content:
          'Cyberbullying differs from traditional bullying in that it follows victims home. The 24/7 nature of online platforms means there\'s no escape from harassment. Bullies feel emboldened by anonymity, leading to more aggressive behavior online than they would risk in person.\n\nVictims experience severe emotional trauma, including anxiety, depression, and in extreme cases, suicidal ideation. The permanent nature of online content means hurtful comments and embarrassing photos persist indefinitely.\n\nEffective responses include documenting all harassment, blocking the perpetrator immediately, reporting to platform moderators, and seeking support from trusted adults. Many platforms now have dedicated safety teams to address cyberbullying.\n\nPrevention requires teaching digital citizenship, promoting empathy, and creating clear consequences for online abuse. Support groups and counseling are crucial for victims to process their experiences and rebuild confidence.',
    ),
    RiskData(
      title: 'Privacy & Data',
      icon: Icons.lock,
      color: Colors.yellowAccent,
      description: 'Personal information collection',
      content:
          'Social media platforms monetize user data by collecting extensive personal information: browsing history, location, interests, relationships, and shopping habits. This data is sold to advertisers who create detailed psychological profiles for targeted advertising.\n\nLocation data is particularly valuable. Even with location services disabled, platforms infer location from IP addresses, tagged photos, and check-ins. This information can be used for physical stalking or targeted crimes.\n\nData brokers aggregate information from multiple sources and sell it to third parties. This data is used not just for advertising but potentially for discrimination in hiring, lending, and insurance. Identity thieves purchase data to commit fraud and financial crimes.\n\nProtect yourself by reviewing privacy settings monthly, using strong unique passwords, enabling two-factor authentication, limiting personal information shared, and being mindful of what you post. Remember: nothing posted online is truly private or temporary.',
    ),
    RiskData(
      title: 'Addiction',
      icon: Icons.smartphone,
      color: Colors.blueAccent,
      description: 'Compulsive social media use',
      content:
          'Social media platforms are engineered to be addictive. Features like infinite scroll, push notifications, and variable rewards mimic casino gambling mechanics. The average person spends 2-4 hours daily on social media—equivalent to 1-2 full-time jobs worth of time annually.\n\nBehavioral addiction activates the same neural pathways as substance addiction. Dopamine spikes from likes, comments, and notifications create a reward cycle that the brain craves. Withdrawal symptoms include anxiety, irritability, and depression when access is restricted.\n\nAddiction leads to reduced productivity, poor academic performance, damaged relationships, and neglect of physical health. Sleep deprivation from late-night scrolling compounds these effects.\n\nBreaking the cycle requires deleting apps (using web versions instead), setting firm time limits, disabling all notifications, finding replacement activities, and possibly seeking counseling. Apps like Freedom or Cold Turkey can enforce your boundaries technologically.',
    ),
    RiskData(
      title: 'Sleep Disruption',
      icon: Icons.bedtime,
      color: Colors.deepPurple,
      description: 'Blue light and poor sleep quality',
      content:
          'Blue light from screens suppresses melatonin production, the hormone that regulates sleep. Exposure to bright screens before bed shifts the body\'s circadian rhythm, making it harder to fall asleep. People who use social media in the hour before bed take 30% longer to fall asleep.\n\nDoomscrolling—consuming negative news and posts before bed—creates psychological stress that keeps the mind racing. Anxiety prevents deep, restorative sleep, leading to fatigue, poor concentration, and weakened immunity.\n\nTeenagers need 8-10 hours of sleep for proper development. Social media use correlates with chronic sleep deprivation in this age group, leading to poor school performance, increased mental health issues, and dangerous driving.\n\nEstablish a "no phones in the bedroom" rule, stop using devices 1 hour before sleep, use blue light filters if devices must be used, maintain a consistent sleep schedule, and create a relaxing bedtime routine. Quality sleep is foundational to physical and mental health.',
    ),
    RiskData(
      title: 'Body Image Issues',
      icon: Icons.face,
      color: Colors.orange,
      description: 'Unrealistic beauty standards',
      content:
          'Instagram filters and heavily edited photos create impossible beauty standards. Professional photographers, makeup artists, and Photoshop make images bear little resemblance to reality. Yet our brains still internalize these as realistic representations.\n\nBody dysmorphia—obsessing over perceived physical flaws—is increasing, especially in teenagers exposed to filtered social media content. Research shows just 30 minutes of Instagram use can negatively impact body image perception. The Instagram algorithm often promotes unrealistic body standards, creating a feedback loop.\n\nThis drives unhealthy behaviors: excessive exercise, restrictive eating, cosmetic procedures, and in severe cases, eating disorders and self-harm. The mental health crisis among teenage girls correlates strongly with Instagram adoption.\n\nCounteractions include unfollowing accounts that trigger negative feelings, following body-positive creators, curating a diverse feed, practicing self-compassion, and reducing consumption time. Recognizing that all images are edited and filtered is the first step toward immunity to unrealistic standards.',
    ),
    RiskData(
      title: 'FOMO',
      icon: Icons.group,
      color: Colors.green,
      description: 'Fear of Missing Out',
      content:
          'Social media creates artificial scarcity and urgency. When you see others attending parties, traveling, or having fun, the algorithm is specifically designed to make you feel left out. This manufactured FOMO drives compulsive checking and comparison.\n\nParadoxically, trying to catch up with everything creates more anxiety and less actual enjoyment. People who spend more time trying to document and post about experiences enjoy them less. The constant documentation prevents presence.\n\nFOMO is manipulated by platforms because anxious, checking frequently is good for engagement metrics. Push notifications send alerts about friend activities, birthday reminders, and trending content to trigger checking behavior.\n\nManaging FOMO requires recognizing that social media shows highlights, not reality. Everyone curates their posts. Most people are home scrolling, feeling left out themselves. Strategies include limiting notifications, scheduling specific times to check rather than constantly, engaging in activities you genuinely enjoy (rather than chasing experiences to post about), and remembering that meaningful experiences are had, not performed.',
    ),
    RiskData(
      title: 'Social Skills Decline',
      icon: Icons.people,
      color: Colors.teal,
      description: 'Reduced face-to-face interaction',
      content:
          'Over-reliance on text-based communication weakens face-to-face interaction skills. Tone of voice, facial expressions, and body language account for 90% of human communication, yet text conveys none of this. Social media communication is impoverished compared to in-person interaction.\n\nGeneration Z reports higher social anxiety and phone call anxiety than previous generations. The absence of immediate feedback in text-based communication makes synchronous voice or video conversations feel intimidating.\n\nOnline arguments escalate more easily due to the absence of nonverbal cues that normally de-escalate conflict. Misunderstandings that would be easily resolved in person fester online.\n\nFurthermore, social media friendships are often shallow. The platform incentivizes performative interactions (likes, comments) rather than genuine connection. Real friendships require vulnerability, disagreement, and emotional presence—the opposite of curated online personas.\n\nBuilding stronger social skills requires prioritizing in-person time, joining clubs or groups, practicing active listening, having phone calls instead of just texting, attending social events even if uncomfortable, and developing emotional intelligence through face-to-face relationships.',
    ),
    RiskData(
      title: 'Identity Theft',
      icon: Icons.security,
      color: Colors.amber,
      description: 'Personal data vulnerability',
      content:
          'Social media profiles contain information that identity thieves need: full name, date of birth, addresses, phone numbers, family names, pet names, and security question answers. This information is often public or semi-public.\n\nCyber criminals purchase data from breaches and piece together identities. They open credit accounts, take loans, commit tax fraud, or access bank accounts using stolen information. Victims spend months or years resolving the damage.\n\nChildren are particularly vulnerable because they have long futures during which the theft can compound. Parents unknowingly aid this by posting children\'s full names, birthdates, and photos online.\n\nProtect yourself by reviewing privacy settings to restrict who can see personal information, using strong unique passwords for every account, enabling multi-factor authentication, being cautious of phishing attempts, avoiding posting sensitive information (full birthday, address, phone), and regularly monitoring credit reports for unauthorized activity. Consider placing a fraud alert with credit bureaus as additional protection.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CustomPaint(
          painter: StarfieldPainter(),
          child: Container(),
        ),
        Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  const Icon(Icons.warning_amber_rounded,
                      color: Color(0xFF00FFFF), size: 32),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Social Media Risks',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Learn about digital dangers',
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: risks.length,
                itemBuilder: (context, index) {
                  final risk = risks[index];
                  final isClicked = _tappedIndex == index;

                  return AnimatedScale(
                    scale: isClicked ? 0.95 : 1.0,
                    duration: const Duration(milliseconds: 150),
                    child: GestureDetector(
                      onTapDown: (_) {
                        setState(() => _tappedIndex = index);
                      },
                      onTapUp: (_) {
                        setState(() => _tappedIndex = null);
                        Future.delayed(const Duration(milliseconds: 150), () {
                          if (context.mounted) {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => DetailScreen(risk: risk),
                              ),
                            );
                          }
                        });
                      },
                      onTapCancel: () {
                        setState(() => _tappedIndex = null);
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            colors: [
                              risk.color.withOpacity(0.15),
                              risk.color.withOpacity(0.05),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          border: Border.all(
                            color: risk.color.withOpacity(0.4),
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: risk.color.withOpacity(0.3),
                              blurRadius: 12,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: risk.color.withOpacity(0.25),
                                  border: Border.all(color: risk.color, width: 2),
                                  boxShadow: [
                                    BoxShadow(
                                      color: risk.color.withOpacity(0.5),
                                      blurRadius: 12,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: Icon(risk.icon, color: risk.color, size: 36),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      risk.title,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      risk.description,
                                      style: TextStyle(
                                        color: Colors.grey[400],
                                        fontSize: 13,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_ios,
                                color: risk.color,
                                size: 16,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ],
    );
  }
}