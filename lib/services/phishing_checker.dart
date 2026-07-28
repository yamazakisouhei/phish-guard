import '../models/diagnosis_result.dart';

class PhishingChecker {
  static DiagnosisResult analyze({
    required String url,
    required String sender,
    required String subject,
    required String body,
    required String attachment,
  }) {
    int score = 0;

    List<String> reasons = [];
    List<String> advice = [];

    // URLチェック
    if (url.startsWith("http://")) {
      score += 20;
      reasons.add("HTTPSではなくHTTP通信です。");
    }

    if (url.contains("@")) {
      score += 15;
      reasons.add("URLに @ が含まれています。");
    }

    if (url.length > 60) {
      score += 10;
      reasons.add("URLが非常に長いです。");
    }

    List<String> fakeDomains = [
  "amaz0n",
  "paypa1",
  "micr0soft",
  "g00gle",
  "rakutenn",
];

for (var domain in fakeDomains) {
  if (url.contains(domain)) {
    score += 30;
    reasons.add("公式サイトを装った偽装ドメインです。");
  }
}

if (url.contains("bit.ly") ||
    url.contains("tinyurl")) {
  score += 20;
  reasons.add("短縮URLが使用されています。");
}

    // メール本文
    List<String> dangerWords = [
  "至急",
  "緊急",
  "停止",
  "本人確認",
  "24時間",
  "ログイン",
  "パスワード",
  "クレジットカード",
  "不正アクセス",
  "セキュリティ",
  "認証",
  "今すぐ",
  "重要",
  "更新してください",
  "ロックされました",
];

    for (var word in dangerWords) {
      if (body.contains(word) || subject.contains(word)) {
        score += 10;
        reasons.add("危険キーワード「$word」が含まれています。");
      }
    }

    // 差出人
    if (sender.contains("gmail.com")) {
      score += 15;
      reasons.add("企業を装ったフリーメールの可能性があります。");
    }

    // 添付ファイル
    List<String> dangerousExtensions = [
      ".exe",
      ".js",
      ".bat",
      ".zip",
      ".scr",
      ".xlsm",
      ".docm"
    ];

    for (var ext in dangerousExtensions) {
      if (attachment.endsWith(ext)) {
        score += 20;
        reasons.add("危険な添付ファイルです。（$ext）");
      }
    }

    if (score > 100) score = 100;

    String level;

    if (score >= 80) {
      level = "非常に危険";
    } else if (score >= 50) {
      level = "危険";
    } else if (score >= 20) {
      level = "注意";
    } else {
      level = "比較的安全";
    }

    advice.add("公式サイトへはブックマークからアクセスしてください。");
    advice.add("メール内のリンクを直接開かないでください。");
    advice.add("差出人のドメインを確認してください。");

    return DiagnosisResult(
      score: score,
         level: level,
      reasons: reasons,
      advice: advice,
    );
  }
}