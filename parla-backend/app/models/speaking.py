from __future__ import annotations

import uuid
from datetime import datetime
from typing import Any

from sqlalchemy import ForeignKey, String, Text, func
from sqlalchemy.dialects.postgresql import JSONB
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.db.base import Base
from app.models.mixins import UUIDPrimaryKeyMixin


class SpeakingSession(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "speaking_sessions"

    user_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("users.id", ondelete="CASCADE"), index=True
    )
    exercise_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("exercises.id", ondelete="RESTRICT"), index=True
    )
    started_at: Mapped[datetime] = mapped_column(server_default=func.now())
    completed_at: Mapped[datetime | None]

    submissions: Mapped[list[SpeechSubmission]] = relationship(
        back_populates="session", cascade="all, delete-orphan", passive_deletes=True
    )


class SpeechSubmission(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "speech_submissions"

    speaking_session_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("speaking_sessions.id", ondelete="CASCADE"), index=True
    )
    audio_storage_key: Mapped[str] = mapped_column(String(500))
    transcript: Mapped[str | None] = mapped_column(Text)
    submitted_at: Mapped[datetime] = mapped_column(server_default=func.now())

    session: Mapped[SpeakingSession] = relationship(back_populates="submissions")
    evaluation: Mapped[SpeechEvaluation | None] = relationship(
        back_populates="submission", uselist=False, cascade="all, delete-orphan", passive_deletes=True
    )


class SpeechEvaluation(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "speech_evaluations"

    speech_submission_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("speech_submissions.id", ondelete="CASCADE"), unique=True
    )
    valid: Mapped[bool]
    intent_achieved: Mapped[bool]
    corrected_natural_italian: Mapped[str | None] = mapped_column(Text)
    brief_feedback: Mapped[str | None] = mapped_column(Text)
    provider_metadata: Mapped[dict[str, Any] | None] = mapped_column(JSONB)
    evaluated_at: Mapped[datetime] = mapped_column(server_default=func.now())

    submission: Mapped[SpeechSubmission] = relationship(back_populates="evaluation")
