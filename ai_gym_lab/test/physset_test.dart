// 피지컬에셋 영상 반영(v1.10.0): 새 운동·논문·맨몸 다음 단계 추천
import 'package:ai_gym_lab/domain/catalog/exercise_catalog.dart';
import 'package:ai_gym_lab/domain/catalog/research.dart';
import 'package:ai_gym_lab/domain/engines/progression_engine.dart';
import 'package:ai_gym_lab/domain/models.dart';
import 'package:flutter_test/flutter_test.dart';

final now = DateTime(2026, 12, 6, 18);

ExercisePerformance bw(String id, List<int> reps) => ExercisePerformance(
  date: now.subtract(const Duration(days: 2)),
  exerciseId: id,
  sets: [for (final r in reps) SetRecord(weight: 0, reps: r, rir: 2)],
  pain: false,
  formUnstable: false,
  targetSets: 3,
  repMin: 8,
  repMax: 20,
);

ProgressionRecommendation rec(String id, List<int> reps) => const ProgressionEngine().recommend(
  exercise: exerciseById[id]!,
  targetSets: 3,
  repMin: 8,
  repMax: 20,
  history: [bw(id, reps)],
  increment: 2.5,
  now: now,
  readiness: Readiness.good,
  experience: Experience.y1to3,
);

void main() {
  test('새 운동 13개가 있고, 근거 논문 ID가 모두 라이브러리에 있다', () {
    const ids = [
      'negative_pull_up',
      'scapular_pull_up',
      'pull_up_angle_hold',
      'hollow_body_hold',
      'hip_airplane',
      'wall_press_abduction',
      'side_plank_leg_raise',
      'bench_pigeon',
      'decline_push_up',
      'hammer_preacher_curl',
      'single_arm_cable_overhead_extension',
      'cable_reverse_curl',
      'reverse_wrist_curl',
    ];
    final refIds = researchReferences.map((r) => r.id).toSet();
    for (final id in ids) {
      final e = exerciseById[id];
      expect(e, isNotNull, reason: id);
      for (final r in e!.referenceIds) {
        expect(refIds, contains(r), reason: '$id → $r');
      }
      for (final a in e.alternatives) {
        expect(exerciseById, contains(a), reason: '$id 대체 → $a');
      }
    }
    expect(refIds.length, researchReferences.length, reason: '논문 ID 중복 없음');
  });

  test('다음 단계 목록의 운동이 모두 존재한다', () {
    harderVariantOf.forEach((from, to) {
      expect(exerciseById, contains(from));
      expect(exerciseById, contains(to));
    });
  });

  test('푸시업 15회 이상이면 디클라인 푸시업을 권한다', () {
    final r = rec('push_up', [16, 15, 15]);
    expect(r.reasons.join(' '), contains('디클라인 푸시업'));
    expect(r.referenceIds, contains('lasevicius_2018_load'));
  });

  test('15회 미만이면 기존처럼 반복을 늘린다', () {
    final r = rec('push_up', [20, 20, 12]);
    expect(r.reasons.join(' '), isNot(contains('다음 단계')));
  });
}
