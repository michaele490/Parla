"""Seed a tiny slice of Italian content and prove the Word-Spotting relationships work.

Run from the backend folder:  python -m scripts.seed
"""
from sqlalchemy import select

from app.db.session import SessionLocal
from app.models import (
    Language, Lemma, LemmaForm, LemmaTopic, Lesson, LessonSentence, RoadmapStage,
    Sentence, SentenceAudio, SentenceToken, Topic,
)
from app.models.enums import SentenceAudioType


def main() -> None:
    with SessionLocal() as db:
        if db.scalar(select(Language).where(Language.code == "it")):
            print("Seed data already present, nothing to do.")
            return

        it = Language(name="Italian", code="it")
        stage = RoadmapStage(
            language=it, stage_number=1, title="Foundations",
            description="Alphabet, first words and simple sentences.",
        )
        food = Topic(stage=stage, title="Food", description="Everyday food vocabulary.")
        lesson = Lesson(
            stage=stage, topic=food, title="Eating at home", order_index=1,
            description="Basic food verbs and nouns.", is_published=True,
        )

        db.add_all([it, stage, food, lesson])
        db.flush()

        mangiare = Lemma(language_id=it.id, lemma="mangiare", translation="to eat", part_of_speech="verb")
        mela = Lemma(language_id=it.id, lemma="mela", translation="apple",
                     part_of_speech="noun", gender="feminine")
        mangiare.forms = [
            LemmaForm(form=f, form_type="conjugation", grammatical_features=feat)
            for f, feat in [
                ("mangio", {"tense": "present", "person": 1, "number": "singular"}),
                ("mangi", {"tense": "present", "person": 2, "number": "singular"}),
                ("mangia", {"tense": "present", "person": 3, "number": "singular"}),
                ("mangiamo", {"tense": "present", "person": 1, "number": "plural"}),
                ("mangiano", {"tense": "present", "person": 3, "number": "plural"}),
                ("mangiato", {"tense": "past_participle"}),
            ]
        ]
        mela.forms = [
            LemmaForm(form="mela", form_type="singular", grammatical_features={"number": "singular"}),
            LemmaForm(form="mele", form_type="plural", grammatical_features={"number": "plural"}),
        ]
        db.add_all([mangiare, mela])
        db.flush()
        db.add(LemmaTopic(lemma_id=mangiare.id, topic_id=food.id))
        db.add(LemmaTopic(lemma_id=mela.id, topic_id=food.id))

        # (sentence, english, [(token, lemma or None), ...])
        content = [
            ("Mangio una mela.", "I eat an apple.", [("Mangio", mangiare), ("una", None), ("mela", mela)]),
            ("Loro mangiano le mele.", "They eat the apples.",
             [("Loro", None), ("mangiano", mangiare), ("le", None), ("mele", mela)]),
            ("Ho mangiato troppo.", "I ate too much.",
             [("Ho", None), ("mangiato", mangiare), ("troppo", None)]),
            ("Mi piace il gelato.", "I like ice cream.",
             [("Mi", None), ("piace", None), ("il", None), ("gelato", None)]),
        ]
        for i, (text, gloss, toks) in enumerate(content, start=1):
            s = Sentence(language_id=it.id, italian_text=text, english_gloss=gloss)
            s.tokens = [
                SentenceToken(token=t, lemma_id=l.id if l else None, token_index=n)
                for n, (t, l) in enumerate(toks)
            ]
            s.audio = [SentenceAudio(
                audio_type=SentenceAudioType.NATIVE_NORMAL,
                storage_key=f"sentences/seed-{i}/native_normal.mp3",
            )]
            s.lesson_links = [LessonSentence(lesson_id=lesson.id, order_index=i)]
            db.add(s)
        db.commit()

        # The Word-Spotting query: every sentence containing ANY form of "mangiare".
        rows = db.execute(
            select(Sentence.italian_text, SentenceToken.token)
            .join(SentenceToken, SentenceToken.sentence_id == Sentence.id)
            .where(SentenceToken.lemma_id == mangiare.id)
            .order_by(Sentence.italian_text)
        ).all()
        print("Seeded. Word-Spotting check for lemma 'mangiare':")
        for sentence_text, token in rows:
            print(f"  {sentence_text!r:30} -> spot: {token}")


if __name__ == "__main__":
    main()
