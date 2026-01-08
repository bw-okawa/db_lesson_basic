-- Q1: departmentsテーブルを作成
CREATE TABLE departments (
  department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(20) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP
);

-- Q2: peopleテーブルにdepartment_idカラムを追加
ALTER TABLE people
ADD COLUMN department_id INT UNSIGNED NULL AFTER email;

-- Q3:departmentsに部署を追加
INSERT INTO departments(name) VALUES
('営業'),
('開発'),
('経理'),
('人事'),
('情報システム');

-- Q3 people に10人追加
INSERT INTO people (name, email, department_id, age, gender) VALUES
('山田太郎', 'yamada1@test.com', 1, 28, 1),
('佐藤花子', 'sato2@test.com', 1, 32, 2),
('高橋健',   'takahashi3@test.com', 1, 41, 1),

('鈴木一郎', 'suzuki4@test.com', 2, 26, 1),
('田中美咲', 'tanaka5@test.com', 2, 29, 2),
('伊藤直樹', 'ito6@test.com', 2, 35, 1),
('加藤彩',   'kato7@test.com', 2, 31, 2),

('中村誠',   'nakamura8@test.com', 3, 45, 1),
('小林優子', 'kobayashi9@test.com', 4, 38, 2),
('松本亮',   'matsumoto10@test.com', 5, 34, 1);

-- Q3 reports に10件追加
INSERT INTO reports (person_id, content) VALUES
(1, '本日は営業資料の作成と顧客対応を行いました'),
(2, '既存顧客へのフォロー連絡を中心に対応しました'),
(3, '新規案件の見積作成と社内共有を行いました'),
(4, '新機能の設計についてレビューを実施しました'),
(5, '開発中機能のバグ修正を行いました'),
(6, 'テスト工程を進め、結果をまとめました'),
(7, 'コードレビュー対応と修正作業を行いました'),
(8, '月次決算の資料作成と数値確認をしました'),
(9, '採用面接の準備と応募者対応を行いました'),
(10,'社内システムの設定変更と動作確認を行いました');

-- Q6
SELECT
  `name`, `email`, `age`
FROM
  `people`
WHERE
  `department_id` = 1
ORDER BY
  `created_at`;
-- peopleテーブルから、
-- department_id が 1 のレコードを対象に、
-- name、email、age という3つのカラムを取得している。
-- 取得したレコードは created_at カラムの昇順で並び替えている。

--Q11まで完了

