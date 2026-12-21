"""Import every model so Base.metadata knows about all tables (Alembic relies on this)."""
from app.models.curriculum import Language, Lesson, RoadmapStage, Topic
from app.models.exercises import Exercise
from app.models.placement import (
    PlacementAttempt,
    PlacementQuestion,
    PlacementResponse,
    PlacementTest,
)
from app.models.progress import ExerciseAttempt, UserLemmaProgress, UserStageProgress
from app.models.pronunciation import PronunciationAudio, PronunciationItem
from app.models.sentences import (
    LessonSentence,
    Sentence,
    SentenceAudio,
    SentenceGrammarTag,
    SentenceToken,
)
from app.models.speaking import SpeakingSession, SpeechEvaluation, SpeechSubmission
from app.models.users import User, UserProfile
from app.models.vocabulary import GrammarTag, Lemma, LemmaAudio, LemmaForm, LemmaTopic

__all__ = [
    "Language", "Lesson", "RoadmapStage", "Topic", "Exercise",
    "PlacementAttempt", "PlacementQuestion", "PlacementResponse", "PlacementTest",
    "ExerciseAttempt", "UserLemmaProgress", "UserStageProgress",
    "PronunciationAudio", "PronunciationItem",
    "LessonSentence", "Sentence", "SentenceAudio", "SentenceGrammarTag", "SentenceToken",
    "SpeakingSession", "SpeechEvaluation", "SpeechSubmission",
    "User", "UserProfile",
    "GrammarTag", "Lemma", "LemmaAudio", "LemmaForm", "LemmaTopic",
]
