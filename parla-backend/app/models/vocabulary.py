from __future__ import annotations

import uuid
from typing import Any

from sqlalchemy import ForeignKey, Index, String, Text, UniqueConstraint, text
from sqlalchemy.dialects.postgresql import JSONB
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.db.base import Base
from app.models.mixins import UUIDPrimaryKeyMixin


class Lemma(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "lemmas"
    # Not unique on purpose: homographs exist (e.g. "calcio" = calcium / football / kick).
    __table_args__ = (Index("ix_lemmas_language_id_lemma", "language_id", "lemma"),)

    language_id: Mapped[uuid.UUID] = mapped_column(ForeignKey("languages.id", ondelete="RESTRICT"))
    lemma: Mapped[str] = mapped_column(String(100))
    translation: Mapped[str] = mapped_column(String(255))
    part_of_speech: Mapped[str] = mapped_column(String(30))
    gender: Mapped[str | None] = mapped_column(String(20))
    definition: Mapped[str | None] = mapped_column(Text)

    forms: Mapped[list[LemmaForm]] = relationship(
        back_populates="lemma", cascade="all, delete-orphan", passive_deletes=True
    )
    audio: Mapped[list[LemmaAudio]] = relationship(
        back_populates="lemma", cascade="all, delete-orphan", passive_deletes=True
    )
    topic_links: Mapped[list[LemmaTopic]] = relationship(
        back_populates="lemma", cascade="all, delete-orphan", passive_deletes=True
    )


class LemmaForm(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "lemma_forms"

    lemma_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("lemmas.id", ondelete="CASCADE"), index=True
    )
    form: Mapped[str] = mapped_column(String(100), index=True)
    form_type: Mapped[str] = mapped_column(String(50))  # conjugation, plural, feminine, ...
    grammatical_features: Mapped[dict[str, Any]] = mapped_column(
        JSONB, default=dict, server_default=text("'{}'::jsonb")
    )

    lemma: Mapped[Lemma] = relationship(back_populates="forms")


class LemmaTopic(Base):
    __tablename__ = "lemma_topics"

    lemma_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("lemmas.id", ondelete="CASCADE"), primary_key=True
    )
    topic_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("topics.id", ondelete="CASCADE"), primary_key=True, index=True
    )

    lemma: Mapped[Lemma] = relationship(back_populates="topic_links")
    topic: Mapped[Topic] = relationship()


class GrammarTag(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "grammar_tags"
    __table_args__ = (UniqueConstraint("language_id", "name"),)

    language_id: Mapped[uuid.UUID] = mapped_column(ForeignKey("languages.id", ondelete="RESTRICT"))
    name: Mapped[str] = mapped_column(String(100))
    description: Mapped[str | None] = mapped_column(Text)


class LemmaAudio(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "lemma_audio"
    __table_args__ = (UniqueConstraint("lemma_id", "audio_type"),)

    lemma_id: Mapped[uuid.UUID] = mapped_column(ForeignKey("lemmas.id", ondelete="CASCADE"))
    storage_key: Mapped[str] = mapped_column(String(500))
    audio_type: Mapped[str] = mapped_column(String(30))  # normal, slow
    duration_ms: Mapped[int | None]

    lemma: Mapped[Lemma] = relationship(back_populates="audio")
