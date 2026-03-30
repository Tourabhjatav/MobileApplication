import '../models/models.dart';

class ExerciseData {
  static final Map<String, Exercise> exercises = {
    // ===== CHEST =====
    'pushups': Exercise(
      id: 'pushups', name: 'Push-ups', category: 'Chest', equipment: 'Bodyweight', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Chest'), const MuscleGroup('Triceps', isPrimary: false), const MuscleGroup('Shoulders', isPrimary: false)],
      sets: 3, reps: '8-12', restSeconds: 60,
      tips: 'Keep your body in a straight line from head to heels.',
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Place hands shoulder-width apart on the floor, arms straight.', breathingCue: ''),
        const ExerciseStep(stepNumber: 2, instruction: 'Extend legs back so body forms a straight line.', breathingCue: ''),
        const ExerciseStep(stepNumber: 3, instruction: 'Lower chest toward floor by bending elbows to 90 degrees.', breathingCue: 'INHALE'),
        const ExerciseStep(stepNumber: 4, instruction: 'Push back up to starting position, fully extending arms.', breathingCue: 'EXHALE'),
      ],
      commonMistakes: [
        const CommonMistake(mistake: 'Hips sagging down', correction: 'Tighten core and glutes to keep body straight'),
        const CommonMistake(mistake: 'Elbows flaring out to 90°', correction: 'Keep elbows at 45° angle to your body'),
        const CommonMistake(mistake: 'Not going low enough', correction: 'Lower until chest nearly touches the floor'),
      ],
      startPose: const StickFigurePose(head: PosePoint(0.5,0.15), neck: PosePoint(0.5,0.20), leftShoulder: PosePoint(0.38,0.22), rightShoulder: PosePoint(0.62,0.22), leftElbow: PosePoint(0.30,0.28), rightElbow: PosePoint(0.70,0.28), leftHand: PosePoint(0.25,0.42), rightHand: PosePoint(0.75,0.42), hip: PosePoint(0.5,0.38), leftKnee: PosePoint(0.5,0.58), rightKnee: PosePoint(0.5,0.58), leftFoot: PosePoint(0.5,0.78), rightFoot: PosePoint(0.5,0.78)),
      endPose: const StickFigurePose(head: PosePoint(0.5,0.25), neck: PosePoint(0.5,0.30), leftShoulder: PosePoint(0.38,0.32), rightShoulder: PosePoint(0.62,0.32), leftElbow: PosePoint(0.25,0.32), rightElbow: PosePoint(0.75,0.32), leftHand: PosePoint(0.25,0.42), rightHand: PosePoint(0.75,0.42), hip: PosePoint(0.5,0.45), leftKnee: PosePoint(0.5,0.62), rightKnee: PosePoint(0.5,0.62), leftFoot: PosePoint(0.5,0.78), rightFoot: PosePoint(0.5,0.78)),
    ),
    'knee_pushups': Exercise(
      id: 'knee_pushups', name: 'Knee Push-ups', category: 'Chest', equipment: 'Bodyweight', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Chest'), const MuscleGroup('Triceps', isPrimary: false)],
      sets: 3, reps: '10-15', restSeconds: 60,
      tips: 'Great modification if regular push-ups are too hard.',
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Start on all fours with hands shoulder-width apart.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Walk hands forward and drop hips so body is straight from knees to head.'),
        const ExerciseStep(stepNumber: 3, instruction: 'Lower chest to floor bending elbows.', breathingCue: 'INHALE'),
        const ExerciseStep(stepNumber: 4, instruction: 'Push back up to start.', breathingCue: 'EXHALE'),
      ],
      commonMistakes: [
        const CommonMistake(mistake: 'Bending at hips', correction: 'Keep a straight line from knees to shoulders'),
      ],
      startPose: const StickFigurePose(head: PosePoint(0.35,0.18), neck: PosePoint(0.38,0.23), leftShoulder: PosePoint(0.33,0.26), rightShoulder: PosePoint(0.43,0.26), leftElbow: PosePoint(0.25,0.32), rightElbow: PosePoint(0.50,0.32), leftHand: PosePoint(0.22,0.45), rightHand: PosePoint(0.53,0.45), hip: PosePoint(0.55,0.40), leftKnee: PosePoint(0.70,0.65), rightKnee: PosePoint(0.70,0.65), leftFoot: PosePoint(0.78,0.72), rightFoot: PosePoint(0.78,0.72)),
      endPose: const StickFigurePose(head: PosePoint(0.35,0.30), neck: PosePoint(0.38,0.35), leftShoulder: PosePoint(0.33,0.37), rightShoulder: PosePoint(0.43,0.37), leftElbow: PosePoint(0.22,0.37), rightElbow: PosePoint(0.53,0.37), leftHand: PosePoint(0.22,0.45), rightHand: PosePoint(0.53,0.45), hip: PosePoint(0.55,0.48), leftKnee: PosePoint(0.70,0.65), rightKnee: PosePoint(0.70,0.65), leftFoot: PosePoint(0.78,0.72), rightFoot: PosePoint(0.78,0.72)),
    ),
    'bench_press': Exercise(
      id: 'bench_press', name: 'Bench Press', category: 'Chest', equipment: 'Barbell', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Chest'), const MuscleGroup('Triceps', isPrimary: false), const MuscleGroup('Front Delts', isPrimary: false)],
      sets: 4, reps: '8-10', restSeconds: 90,
      tips: 'Start with just the bar (20kg) to learn the movement.',
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Lie flat on bench, eyes under the bar. Grip bar slightly wider than shoulder width.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Plant feet flat on floor. Squeeze shoulder blades together.'),
        const ExerciseStep(stepNumber: 3, instruction: 'Unrack bar and hold directly over chest with arms extended.'),
        const ExerciseStep(stepNumber: 4, instruction: 'Lower bar slowly to mid-chest level.', breathingCue: 'INHALE'),
        const ExerciseStep(stepNumber: 5, instruction: 'Press bar back up to starting position.', breathingCue: 'EXHALE'),
      ],
      commonMistakes: [
        const CommonMistake(mistake: 'Bouncing bar off chest', correction: 'Control the descent, pause briefly at chest'),
        const CommonMistake(mistake: 'Lifting butt off bench', correction: 'Keep glutes planted on the bench at all times'),
        const CommonMistake(mistake: 'Flaring elbows 90°', correction: 'Tuck elbows to about 45° angle'),
      ],
      startPose: const StickFigurePose(head: PosePoint(0.2,0.35), neck: PosePoint(0.28,0.35), leftShoulder: PosePoint(0.32,0.30), rightShoulder: PosePoint(0.32,0.40), leftElbow: PosePoint(0.45,0.22), rightElbow: PosePoint(0.45,0.48), leftHand: PosePoint(0.58,0.22), rightHand: PosePoint(0.58,0.48), hip: PosePoint(0.55,0.35), leftKnee: PosePoint(0.72,0.50), rightKnee: PosePoint(0.72,0.50), leftFoot: PosePoint(0.80,0.65), rightFoot: PosePoint(0.80,0.65)),
      endPose: const StickFigurePose(head: PosePoint(0.2,0.35), neck: PosePoint(0.28,0.35), leftShoulder: PosePoint(0.32,0.30), rightShoulder: PosePoint(0.32,0.40), leftElbow: PosePoint(0.38,0.18), rightElbow: PosePoint(0.38,0.52), leftHand: PosePoint(0.42,0.22), rightHand: PosePoint(0.42,0.48), hip: PosePoint(0.55,0.35), leftKnee: PosePoint(0.72,0.50), rightKnee: PosePoint(0.72,0.50), leftFoot: PosePoint(0.80,0.65), rightFoot: PosePoint(0.80,0.65)),
    ),
    'db_chest_press': Exercise(
      id: 'db_chest_press', name: 'Dumbbell Chest Press', category: 'Chest', equipment: 'Dumbbells', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Chest'), const MuscleGroup('Triceps', isPrimary: false)],
      sets: 3, reps: '10-12', restSeconds: 60,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Lie on bench holding dumbbells at chest level, palms facing feet.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Press dumbbells up until arms are extended.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 3, instruction: 'Lower dumbbells slowly back to chest.', breathingCue: 'INHALE'),
      ],
      commonMistakes: [
        const CommonMistake(mistake: 'Dumbbells too far apart at top', correction: 'Bring dumbbells together at the top for full contraction'),
      ],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'incline_pushups': Exercise(
      id: 'incline_pushups', name: 'Incline Push-ups', category: 'Chest', equipment: 'Bodyweight', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Lower Chest'), const MuscleGroup('Triceps', isPrimary: false)],
      sets: 3, reps: '10-15', restSeconds: 60,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Place hands on a bench or elevated surface, shoulder-width apart.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Walk feet back so body is at an angle.'),
        const ExerciseStep(stepNumber: 3, instruction: 'Lower chest toward the bench by bending elbows.', breathingCue: 'INHALE'),
        const ExerciseStep(stepNumber: 4, instruction: 'Push back up to starting position.', breathingCue: 'EXHALE'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Hips sagging', correction: 'Keep core tight and body in a straight line')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'chest_press_machine': Exercise(
      id: 'chest_press_machine', name: 'Chest Press Machine', category: 'Chest', equipment: 'Machine', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Chest'), const MuscleGroup('Triceps', isPrimary: false)],
      sets: 3, reps: '10-12', restSeconds: 60,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Adjust seat so handles are at chest height. Sit with back flat against pad.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Grab handles with palms facing down.'),
        const ExerciseStep(stepNumber: 3, instruction: 'Push handles forward until arms nearly straight.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 4, instruction: 'Slowly return to start.', breathingCue: 'INHALE'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Locking elbows', correction: 'Keep a slight bend at full extension')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),

    // ===== BACK =====
    'bent_over_rows': Exercise(
      id: 'bent_over_rows', name: 'Bent-over Dumbbell Rows', category: 'Back', equipment: 'Dumbbells', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Lats'), const MuscleGroup('Rhomboids'), const MuscleGroup('Biceps', isPrimary: false)],
      sets: 3, reps: '10-12', restSeconds: 60,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Stand with feet hip-width, hinge forward at hips to about 45°. Hold dumbbells with arms hanging.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Pull dumbbells up toward your ribcage, squeezing shoulder blades together.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 3, instruction: 'Lower dumbbells slowly back down.', breathingCue: 'INHALE'),
      ],
      commonMistakes: [
        const CommonMistake(mistake: 'Rounding the back', correction: 'Keep chest up and back flat throughout'),
        const CommonMistake(mistake: 'Using momentum to swing weights', correction: 'Use slow controlled motion, squeeze at top'),
      ],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'lat_pulldown': Exercise(
      id: 'lat_pulldown', name: 'Lat Pulldown', category: 'Back', equipment: 'Machine', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Lats'), const MuscleGroup('Biceps', isPrimary: false)],
      sets: 3, reps: '10-12', restSeconds: 60,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Sit at lat pulldown machine. Grab bar with wide overhand grip.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Lean back slightly for correct angle.'),
        const ExerciseStep(stepNumber: 3, instruction: 'Pull bar down to upper chest, squeezing lats.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 4, instruction: 'Slowly release bar back up with control.', breathingCue: 'INHALE'),
      ],
      commonMistakes: [
        const CommonMistake(mistake: 'Pulling bar behind the neck', correction: 'Always pull to front of chest'),
        const CommonMistake(mistake: 'Leaning too far back', correction: 'Slight lean is fine, but don\'t turn it into a row'),
      ],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'cable_rows': Exercise(
      id: 'cable_rows', name: 'Seated Cable Rows', category: 'Back', equipment: 'Cable', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Mid Back'), const MuscleGroup('Lats'), const MuscleGroup('Biceps', isPrimary: false)],
      sets: 3, reps: '10-12', restSeconds: 60,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Sit at cable row machine with feet on platform, knees slightly bent.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Grab handle with arms extended, back straight.'),
        const ExerciseStep(stepNumber: 3, instruction: 'Pull handle toward your stomach, squeezing shoulder blades.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 4, instruction: 'Slowly extend arms back to start.', breathingCue: 'INHALE'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Swinging torso back and forth', correction: 'Keep torso stationary, only arms move')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'face_pulls': Exercise(
      id: 'face_pulls', name: 'Face Pulls', category: 'Back', equipment: 'Cable', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Rear Delts'), const MuscleGroup('Upper Back')],
      sets: 3, reps: '12-15', restSeconds: 45,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Set cable pulley to upper chest height with rope attachment.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Grab rope with overhand grip, step back.'),
        const ExerciseStep(stepNumber: 3, instruction: 'Pull rope toward face, splitting hands apart at the end.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 4, instruction: 'Slowly return.', breathingCue: 'INHALE'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Using too much weight', correction: 'This is a light weight, high rep exercise')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),

    // ===== SHOULDERS =====
    'overhead_press': Exercise(
      id: 'overhead_press', name: 'Dumbbell Shoulder Press', category: 'Shoulders', equipment: 'Dumbbells', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Front Delts'), const MuscleGroup('Side Delts'), const MuscleGroup('Triceps', isPrimary: false)],
      sets: 3, reps: '10-12', restSeconds: 60,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Sit on bench with back support. Hold dumbbells at shoulder height, palms forward.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Press dumbbells overhead until arms are straight.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 3, instruction: 'Lower dumbbells back to shoulder height with control.', breathingCue: 'INHALE'),
      ],
      commonMistakes: [
        const CommonMistake(mistake: 'Arching the lower back', correction: 'Keep core tight and back pressed against pad'),
        const CommonMistake(mistake: 'Locking elbows at top', correction: 'Keep slight bend at full extension'),
      ],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'lateral_raises': Exercise(
      id: 'lateral_raises', name: 'Lateral Raises', category: 'Shoulders', equipment: 'Dumbbells', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Side Delts')],
      sets: 3, reps: '12-15', restSeconds: 45,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Stand with dumbbells at sides, palms facing in.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Raise both arms out to sides until parallel to floor.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 3, instruction: 'Lower slowly back to sides.', breathingCue: 'INHALE'),
      ],
      commonMistakes: [
        const CommonMistake(mistake: 'Swinging weights up', correction: 'Use light weight with strict form'),
        const CommonMistake(mistake: 'Raising above shoulder', correction: 'Stop at shoulder height to protect joints'),
      ],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'arnold_press': Exercise(
      id: 'arnold_press', name: 'Arnold Press', category: 'Shoulders', equipment: 'Dumbbells', difficulty: 'Intermediate',
      targetMuscles: [const MuscleGroup('All Delts')],
      sets: 3, reps: '10-12', restSeconds: 60,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Hold dumbbells in front of shoulders, palms facing you.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Press up while rotating palms to face forward.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 3, instruction: 'Reverse the motion back down.', breathingCue: 'INHALE'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Rushing the rotation', correction: 'Smooth, controlled rotation throughout')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),

    // ===== ARMS =====
    'bicep_curls': Exercise(
      id: 'bicep_curls', name: 'Dumbbell Bicep Curls', category: 'Arms', equipment: 'Dumbbells', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Biceps')],
      sets: 3, reps: '10-12', restSeconds: 45,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Stand with dumbbells at sides, palms facing forward.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Curl dumbbells up toward shoulders, keeping elbows pinned to sides.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 3, instruction: 'Lower slowly back to start.', breathingCue: 'INHALE'),
      ],
      commonMistakes: [
        const CommonMistake(mistake: 'Swinging body for momentum', correction: 'Keep torso still, only forearms move'),
        const CommonMistake(mistake: 'Moving elbows forward', correction: 'Keep elbows pinned at your sides'),
      ],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'hammer_curls': Exercise(
      id: 'hammer_curls', name: 'Hammer Curls', category: 'Arms', equipment: 'Dumbbells', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Biceps'), const MuscleGroup('Forearms')],
      sets: 3, reps: '10-12', restSeconds: 45,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Stand with dumbbells at sides, palms facing each other (neutral grip).'),
        const ExerciseStep(stepNumber: 2, instruction: 'Curl dumbbells up keeping palms facing each other.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 3, instruction: 'Lower with control.', breathingCue: 'INHALE'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Rotating wrists during curl', correction: 'Keep palms facing inward the entire time')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'tricep_pushdowns': Exercise(
      id: 'tricep_pushdowns', name: 'Tricep Pushdowns', category: 'Arms', equipment: 'Cable', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Triceps')],
      sets: 3, reps: '10-12', restSeconds: 45,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Stand at cable machine with rope or bar attachment set high.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Grab handle, elbows tucked at sides at 90°.'),
        const ExerciseStep(stepNumber: 3, instruction: 'Push handle down until arms are straight.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 4, instruction: 'Slowly let handle return to 90° bend.', breathingCue: 'INHALE'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Flaring elbows out', correction: 'Keep elbows pinned at your sides throughout')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'overhead_tricep': Exercise(
      id: 'overhead_tricep', name: 'Overhead Tricep Extension', category: 'Arms', equipment: 'Dumbbells', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Triceps')],
      sets: 3, reps: '10-12', restSeconds: 45,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Hold one dumbbell with both hands behind your head, elbows pointing up.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Extend arms upward, straightening elbows.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 3, instruction: 'Lower dumbbell back behind head.', breathingCue: 'INHALE'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Elbows moving outward', correction: 'Keep elbows close to head, pointing forward')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),

    // ===== LEGS =====
    'bodyweight_squats': Exercise(
      id: 'bodyweight_squats', name: 'Bodyweight Squats', category: 'Legs', equipment: 'Bodyweight', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Quads'), const MuscleGroup('Glutes'), const MuscleGroup('Hamstrings', isPrimary: false)],
      sets: 3, reps: '12-15', restSeconds: 60,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Stand with feet shoulder-width apart, toes slightly outward.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Extend arms in front for balance.'),
        const ExerciseStep(stepNumber: 3, instruction: 'Lower hips down and back as if sitting in a chair. Go until thighs are parallel to floor.', breathingCue: 'INHALE'),
        const ExerciseStep(stepNumber: 4, instruction: 'Drive through heels to stand back up.', breathingCue: 'EXHALE'),
      ],
      commonMistakes: [
        const CommonMistake(mistake: 'Knees caving inward', correction: 'Push knees out over toes'),
        const CommonMistake(mistake: 'Heels coming off floor', correction: 'Keep weight on heels, push through them'),
        const CommonMistake(mistake: 'Leaning too far forward', correction: 'Keep chest up and back straight'),
      ],
      startPose: const StickFigurePose(head: PosePoint(0.5,0.08), neck: PosePoint(0.5,0.14), leftShoulder: PosePoint(0.38,0.18), rightShoulder: PosePoint(0.62,0.18), leftElbow: PosePoint(0.30,0.28), rightElbow: PosePoint(0.70,0.28), leftHand: PosePoint(0.30,0.18), rightHand: PosePoint(0.70,0.18), hip: PosePoint(0.5,0.42), leftKnee: PosePoint(0.38,0.62), rightKnee: PosePoint(0.62,0.62), leftFoot: PosePoint(0.35,0.88), rightFoot: PosePoint(0.65,0.88)),
      endPose: const StickFigurePose(head: PosePoint(0.5,0.22), neck: PosePoint(0.5,0.28), leftShoulder: PosePoint(0.38,0.32), rightShoulder: PosePoint(0.62,0.32), leftElbow: PosePoint(0.28,0.38), rightElbow: PosePoint(0.72,0.38), leftHand: PosePoint(0.28,0.28), rightHand: PosePoint(0.72,0.28), hip: PosePoint(0.5,0.55), leftKnee: PosePoint(0.32,0.65), rightKnee: PosePoint(0.68,0.65), leftFoot: PosePoint(0.35,0.88), rightFoot: PosePoint(0.65,0.88)),
    ),
    'goblet_squats': Exercise(
      id: 'goblet_squats', name: 'Goblet Squats', category: 'Legs', equipment: 'Dumbbells', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Quads'), const MuscleGroup('Glutes')],
      sets: 3, reps: '10-12', restSeconds: 60,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Hold a dumbbell vertically at chest level with both hands.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Stand with feet shoulder-width apart.'),
        const ExerciseStep(stepNumber: 3, instruction: 'Squat down keeping the dumbbell close to your chest.', breathingCue: 'INHALE'),
        const ExerciseStep(stepNumber: 4, instruction: 'Push through heels to stand up.', breathingCue: 'EXHALE'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Letting dumbbell drift forward', correction: 'Keep dumbbell pinned to chest')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'lunges': Exercise(
      id: 'lunges', name: 'Lunges', category: 'Legs', equipment: 'Bodyweight', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Quads'), const MuscleGroup('Glutes'), const MuscleGroup('Hamstrings', isPrimary: false)],
      sets: 3, reps: '10 each leg', restSeconds: 60,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Stand tall with feet hip-width apart.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Step forward with one leg, lowering until both knees are at 90°.', breathingCue: 'INHALE'),
        const ExerciseStep(stepNumber: 3, instruction: 'Push back to standing through front heel.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 4, instruction: 'Alternate legs.'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Front knee going past toes', correction: 'Take a bigger step forward')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'leg_press': Exercise(
      id: 'leg_press', name: 'Leg Press', category: 'Legs', equipment: 'Machine', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Quads'), const MuscleGroup('Glutes'), const MuscleGroup('Hamstrings', isPrimary: false)],
      sets: 3, reps: '10-12', restSeconds: 90,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Sit in leg press machine with back flat against pad.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Place feet shoulder-width apart on platform.'),
        const ExerciseStep(stepNumber: 3, instruction: 'Release safety handles and lower platform by bending knees toward chest.', breathingCue: 'INHALE'),
        const ExerciseStep(stepNumber: 4, instruction: 'Press platform back up without locking knees.', breathingCue: 'EXHALE'),
      ],
      commonMistakes: [
        const CommonMistake(mistake: 'Locking knees at top', correction: 'Keep slight bend to protect joints'),
        const CommonMistake(mistake: 'Going too heavy too fast', correction: 'Start light, focus on form first'),
      ],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'romanian_deadlift': Exercise(
      id: 'romanian_deadlift', name: 'Romanian Deadlift', category: 'Legs', equipment: 'Dumbbells', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Hamstrings'), const MuscleGroup('Glutes'), const MuscleGroup('Lower Back', isPrimary: false)],
      sets: 3, reps: '10-12', restSeconds: 60,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Stand with feet hip-width, holding dumbbells in front of thighs.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Hinge at hips pushing them back. Slide dumbbells down the front of your legs.', breathingCue: 'INHALE'),
        const ExerciseStep(stepNumber: 3, instruction: 'Lower until you feel a stretch in hamstrings (around mid-shin).'),
        const ExerciseStep(stepNumber: 4, instruction: 'Drive hips forward to stand back up, squeezing glutes at top.', breathingCue: 'EXHALE'),
      ],
      commonMistakes: [
        const CommonMistake(mistake: 'Rounding the back', correction: 'Keep back flat, chest up throughout'),
        const CommonMistake(mistake: 'Bending knees too much', correction: 'Keep legs mostly straight with very slight bend'),
      ],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'calf_raises': Exercise(
      id: 'calf_raises', name: 'Standing Calf Raises', category: 'Legs', equipment: 'Bodyweight', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Calves')],
      sets: 3, reps: '15-20', restSeconds: 30,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Stand on edge of a step with heels hanging off.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Rise up on toes as high as possible.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 3, instruction: 'Lower heels below step level for full stretch.', breathingCue: 'INHALE'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Bouncing at bottom', correction: 'Pause at each end for full range of motion')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'leg_curls': Exercise(
      id: 'leg_curls', name: 'Leg Curls (Machine)', category: 'Legs', equipment: 'Machine', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Hamstrings')],
      sets: 3, reps: '10-12', restSeconds: 45,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Lie face down on leg curl machine, pad against back of ankles.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Curl legs up toward glutes.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 3, instruction: 'Lower slowly.', breathingCue: 'INHALE'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Lifting hips off pad', correction: 'Keep hips pressed into the pad')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'leg_extensions': Exercise(
      id: 'leg_extensions', name: 'Leg Extensions', category: 'Legs', equipment: 'Machine', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Quads')],
      sets: 3, reps: '10-12', restSeconds: 45,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Sit on machine with pad against front of ankles, back against seat.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Extend legs until straight.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 3, instruction: 'Lower slowly.', breathingCue: 'INHALE'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Using too much weight', correction: 'Start light to protect your knees')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'hip_thrusts': Exercise(
      id: 'hip_thrusts', name: 'Hip Thrusts', category: 'Legs', equipment: 'Bodyweight', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Glutes'), const MuscleGroup('Hamstrings', isPrimary: false)],
      sets: 3, reps: '12-15', restSeconds: 60,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Sit on floor with upper back against a bench, knees bent, feet flat.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Drive through heels to lift hips until body is straight from shoulders to knees.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 3, instruction: 'Squeeze glutes at top, hold 1 second.'),
        const ExerciseStep(stepNumber: 4, instruction: 'Lower hips back down.', breathingCue: 'INHALE'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Not going high enough', correction: 'Drive hips up until torso is parallel to floor')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),

    // ===== CORE =====
    'plank': Exercise(
      id: 'plank', name: 'Plank', category: 'Core', equipment: 'Bodyweight', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Core'), const MuscleGroup('Shoulders', isPrimary: false)],
      sets: 3, reps: '20-30 sec', restSeconds: 30,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Get into push-up position but rest on forearms.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Keep body in a straight line from head to heels.'),
        const ExerciseStep(stepNumber: 3, instruction: 'Hold the position, breathing steadily.', breathingCue: 'INHALE'),
        const ExerciseStep(stepNumber: 4, instruction: 'Tighten abs and glutes throughout.', breathingCue: 'EXHALE'),
      ],
      commonMistakes: [
        const CommonMistake(mistake: 'Hips too high (piking up)', correction: 'Drop hips to form straight line'),
        const CommonMistake(mistake: 'Hips sagging', correction: 'Squeeze glutes and abs to keep hips level'),
      ],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'crunches': Exercise(
      id: 'crunches', name: 'Crunches', category: 'Core', equipment: 'Bodyweight', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Upper Abs')],
      sets: 3, reps: '15-20', restSeconds: 30,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Lie on back with knees bent, feet flat on floor.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Place hands behind head (don\'t pull on neck).'),
        const ExerciseStep(stepNumber: 3, instruction: 'Curl shoulders off floor by contracting abs.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 4, instruction: 'Lower back down with control.', breathingCue: 'INHALE'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Pulling on neck with hands', correction: 'Hands lightly touch head, don\'t pull')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'leg_raises': Exercise(
      id: 'leg_raises', name: 'Leg Raises', category: 'Core', equipment: 'Bodyweight', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Lower Abs')],
      sets: 3, reps: '10-12', restSeconds: 30,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Lie flat on back with legs straight, hands under glutes.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Raise legs to 90° keeping them straight.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 3, instruction: 'Lower legs slowly back toward floor without touching.', breathingCue: 'INHALE'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Lower back arching off floor', correction: 'Press lower back into the floor throughout')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'russian_twists': Exercise(
      id: 'russian_twists', name: 'Russian Twists', category: 'Core', equipment: 'Bodyweight', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Obliques'), const MuscleGroup('Core')],
      sets: 3, reps: '20 total', restSeconds: 30,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Sit on floor with knees bent, feet slightly off ground.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Lean back to about 45 degrees, hands together at chest.'),
        const ExerciseStep(stepNumber: 3, instruction: 'Rotate torso to one side, touching hands to floor.', breathingCue: 'EXHALE'),
        const ExerciseStep(stepNumber: 4, instruction: 'Rotate to other side. That\'s 2 reps.'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Moving only the arms', correction: 'Rotate your entire torso, not just your arms')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'bicycle_crunches': Exercise(
      id: 'bicycle_crunches', name: 'Bicycle Crunches', category: 'Core', equipment: 'Bodyweight', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Obliques'), const MuscleGroup('Core')],
      sets: 3, reps: '20 total', restSeconds: 30,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Lie on back, hands behind head, legs raised with knees bent.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Bring right elbow toward left knee while extending right leg.'),
        const ExerciseStep(stepNumber: 3, instruction: 'Switch sides in a pedaling motion.'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Going too fast', correction: 'Slow, controlled movements for maximum engagement')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),

    // ===== STRETCHING =====
    'stretch_hamstring': Exercise(
      id: 'stretch_hamstring', name: 'Hamstring Stretch', category: 'Stretching', equipment: 'Bodyweight', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Hamstrings')],
      sets: 1, reps: '30 sec each', restSeconds: 0,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Sit on floor with one leg extended, other bent with foot against inner thigh.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Reach toward toes of extended leg, keeping back straight.'),
        const ExerciseStep(stepNumber: 3, instruction: 'Hold for 30 seconds, then switch legs.'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Bouncing to reach further', correction: 'Hold steady, no bouncing')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'stretch_quad': Exercise(
      id: 'stretch_quad', name: 'Quad Stretch', category: 'Stretching', equipment: 'Bodyweight', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Quads')],
      sets: 1, reps: '30 sec each', restSeconds: 0,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Stand on one foot, grab other ankle behind you.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Pull heel toward glutes until stretch is felt in front of thigh.'),
        const ExerciseStep(stepNumber: 3, instruction: 'Hold for 30 seconds, switch legs.'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Arching the back', correction: 'Keep torso upright and core tight')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'stretch_chest': Exercise(
      id: 'stretch_chest', name: 'Chest Stretch', category: 'Stretching', equipment: 'Bodyweight', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Chest')],
      sets: 1, reps: '30 sec', restSeconds: 0,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Stand in doorway, place forearms on frame at 90°.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Step one foot forward and lean until stretch in chest.'),
        const ExerciseStep(stepNumber: 3, instruction: 'Hold 30 seconds.'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Going too deep too fast', correction: 'Ease into the stretch gradually')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
    'stretch_shoulder': Exercise(
      id: 'stretch_shoulder', name: 'Shoulder Stretch', category: 'Stretching', equipment: 'Bodyweight', difficulty: 'Beginner',
      targetMuscles: [const MuscleGroup('Shoulders')],
      sets: 1, reps: '30 sec each', restSeconds: 0,
      steps: [
        const ExerciseStep(stepNumber: 1, instruction: 'Bring one arm across your chest.'),
        const ExerciseStep(stepNumber: 2, instruction: 'Use other hand to gently press arm toward chest.'),
        const ExerciseStep(stepNumber: 3, instruction: 'Hold 30 seconds, switch arms.'),
      ],
      commonMistakes: [const CommonMistake(mistake: 'Raising the shoulder', correction: 'Keep shoulders down and relaxed')],
      startPose: const StickFigurePose(), endPose: const StickFigurePose(),
    ),
  };

  static Exercise? getExercise(String id) => exercises[id];
  static List<Exercise> getAllExercises() => exercises.values.toList();
  static List<Exercise> getByCategory(String category) =>
      exercises.values.where((e) => e.category == category).toList();
}
