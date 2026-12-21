from __future__ import annotations

import uuid

from sqlalchemy import CheckConstraint, ForeignKey, Index, String, Text, UniqueConstraint, false
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.db.base import Base
from app.models.enums import SentenceAudioType, string_enum
from app.models.mixins import CreatedAtMixin, UUIDPrimaryKeyMixin


class Sentence(UUIDPrimaryKeyMixin, CreatedAtMixin, Base):
    __tablename__ = "sentences"

    language_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("languages.id", ondelete="RESTRICT"), index=True
    )
    italian_text: Mapped[str] = mapped_column(Text)
    english_gloss: Mapped[str] = mapped_column(Text)
    idiom_flag: Mapped[bool] = mapped_column(default=False, server_default=false())

    tokens: Mapped[list[SentenceToken]] = relationship(
        back_populates="sentence", cascade="all, delete-orphan", passive_deletes=True,
        order_by="SentenceToken.token_index",
    )
    audio: Mapped[list[SentenceAudio]] = relationship(
        back_populates="sentence", cascade="all, delete-orphan", passive_deletes=True
    )
    lesson_links: Mapped[list[LessonSentence]] = relationship(
        back_populates="sentence", cascade="all, delete-orphan", passive_deletes=True
    )
    grammar_tag_links: Mapped[list[SentenceGrammarTag]] = relationship(
        back_populates="sentence", cascade="all, delete-orphan", passive_deletes=True
    )


class LessonSentence(Base):
    __tablename__ = "lesson_sentences"

    lesson_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("lessons.id", ondelete="CASCADE"), primary_key=True
    )
    sentence_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("sentences.id", ondelete="CASCADE"), primary_key=True, index=True
    )
    order_index: Mapped[int]

    lesson: Mapped[Lesson] = relationship(back_populates="lesson_sentences")
    sentence: Mapped[Sentence] = relationship(back_populates="lesson_links")


class SentenceToken(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "sentence_tokens"
    __table_args__ = (
        UniqueConstraint("sentence_id", "token_index"),
        CheckConstraint(
            "start_ms IS NULL OR end_ms IS NULL OR end_ms >= start_ms", name="timing_order"
        ),
    )

    sentence_id: Mapped[uuid.UUID] = mapped_column(ForeignKey("sentences.id", ondelete="CASCADE"))
    # The Word-Spotting query hits this column: "all sentences with a token of lemma X".
    lemma_id: Mapped[uuid.UUID | None] = mapped_column(
        ForeignKey("lemmas.id", ondelete="SET NULL"), index=True
    )
    token: Mapped[str] = mapped_column(String(100))
    pos_tag: Mapped[str | None] = mapped_column(String(30))
    start_ms: Mapped[int | None]
    end_ms: Mapped[int | None]
    token_index: Mapped[int]

    sentence: Mapped[Sentence] = relationship(back_populates="tokens")
    lemma: Mapped[Lemma | None] = relationship()


class SentenceAudio(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "sentence_audio"
    __table_args__ = (UniqueConstraint("sentence_id", "audio_type"),)

    sentence_id: Mapped[uuid.UUID] = mapped_column(ForeignKey("sentences.id", ondelete="CASCADE"))
    audio_type: Mapped[SentenceAudioType] = mapped_column(
        string_enum(SentenceAudioType, "sentence_audio_type")
    )
    storage_key: Mapped[str] = mapped_column(String(500))
    duration_ms: Mapped[int | None]

    sentence: Mapped[Sentence] = relationship(back_populates="audio")


class SentenceGrammarTag(Base):
    __tablename__ = "sentence_grammar_tags"

    sentence_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("sentences.id", ondelete="CASCADE"), primary_key=True
    )
    grammar_tag_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("grammar_tags.id", ondelete="CASCADE"), primary_key=True, index=True
    )

    sentence: Mapped[Sentence] = relationship(back_populates="grammar_tag_links")
    grammar_tag: Mapped[GrammarTag] = relationship()
