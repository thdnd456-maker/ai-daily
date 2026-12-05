import 'package:ai_gym_lab/data/db/database.dart';
import 'package:ai_gym_lab/data/repository.dart';
import 'package:ai_gym_lab/domain/catalog/exercise_catalog.dart';
import 'package:ai_gym_lab/domain/catalog/research.dart';
import 'package:ai_gym_lab/domain/engines/program_generator.dart';
import 'package:ai_gym_lab/domain/models.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const profile = UserProfile(daysPerWeek: 4, experience: Experience.y1to3, sessionMinutes: 90, environment: GymEnvironment.fullGym);

  test('새 프로그램: 날마다 마지막에 힘줄 버티기 20~30초가 들어간다', () {
    final plan = ProgramGenerator(exerciseCatalog).generate(profile);
    for (final d in plan.days) {
      final last = d.exercises.last;
      expect(ProgramGenerator.tendonHolds, contains(last.exerciseId), reason: d.name);
      expect((last.repMin, last.repMax, last.sets), (20, 30, 3));
    }
    expect(plan.days.map((d) => d.exercises.last.exerciseId).toSet(), {'dead_hang', 'wall_sit', 'calf_raise_hold'});
    for (final id in ProgramGenerator.tendonHolds) {
      final ex = exerciseCatalog.firstWhere((e) => e.id == id);
      expect(ex.timed, isTrue);
      for (final r in ex.referenceIds) {
        expect(researchById[r], isNotNull, reason: r);
      }
    }
  });

  test('철봉이 없으면 상체 날엔 넣지 않는다', () {
    final home = profile.copyWith(environment: GymEnvironment.home, equipment: {Equipment.dumbbell, Equipment.bench});
    final plan = ProgramGenerator(exerciseCatalog).generate(home);
    expect(plan.days.expand((d) => d.exercises).any((x) => x.exerciseId == 'dead_hang'), isFalse);
  });

  test('이미 쓰던 프로그램에도 한 번만 추가된다', () async {
    final repo = GymRepository(AppDatabase(NativeDatabase.memory()));
    await repo.init();
    await repo.saveProfile(profile);
    final old = ProgramGenerator(exerciseCatalog).generate(profile);
    final stripped = ProgramPlan(
      name: old.name,
      split: old.split,
      days: [for (final d in old.days) d.copyWith(exercises: d.exercises.where((x) => !ProgramGenerator.tendonHolds.contains(x.exerciseId)).toList())],
    );
    await repo.saveProgram(stripped, source: 'ai');
    expect(await repo.addTendonHoldsToActiveProgram(), 4);
    expect(await repo.addTendonHoldsToActiveProgram(), 0); // 두 번째는 그대로
    final p = (await repo.getActiveProgram())!;
    for (final d in p.days) {
      expect(ProgramGenerator.tendonHolds, contains(d.exercises.last.exerciseId));
    }
    await repo.db.close();
  });
}
