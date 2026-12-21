from __future__ import annotations

import uuid
from datetime import datetime
from decimal import Decimal
from typing import Any

from sqlalchemy import ForeignKey, Index, String, UniqueConstraint, false, func, text
from sqlalchemy.dialects.postgresql import JSONB
from sqlalchemy.orm import Mapped, mapped_column

from app.db.base import Base
from app.models.enums import LemmaProgressSource, StageStatus, string_enum
from app.models.mixins import UUIDPrimaryKeyMixin


class UserStageProgress(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "user_stage_progress"
    __table_args__ = (UniqueConstraint("user_id", "stage_id"),)

    user_id: Mapped[uuid.UUID] = mapped_column(ForeignKey("users.id", ondelete="CASCADE"))
    stage_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("roadmap_stages.id", ondelete="RESTRICT"), index=True
    )
    status: Mapped[StageStatus] = mapped_column(
        string_enum(StageStatus, "stage_status"),
        default=StageStatus.LOCKED,
        server_default=StageStatus.LOCKED.value,
    )
    completed_at: Mapped[datetime | None]


class UserLemmaProgress(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "user_lemma_progress"
    __table_args__ = (
        UniqueConstraint("user_id", "lemma_id"),
        # Powers "what's due for review for this user right now?"
        Index("ix_user_lemma_progress_user_id_next_review_at", "user_id", "next_review_at"),
    )

    user_id: Mapped[uuid.UUID] = mapped_column(ForeignKey("users.id", ondelete="CASCADE"))
    lemma_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("lemmas.id", ondelete="CASCADE"), index=True
    )
    learning_status: Mapped[str] = mapped_column(
        String(30), default="new", server_default="new"
    )
    source: Mapped[LemmaProgressSource] = mapped_column(
        string_enum(LemmaProgressSource, "lemma_progress_source")
    )
    correct_attempts: Mapped[int] = mapped_column(default=0, server_default="0")
    incorrect_attempts: Mapped[int] = mapped_column(default=0, server_default="0")
    last_reviewed_at: Mapped[datetime | None]
    next_review_at: Mapped[datetime | None]


class ExerciseAttempt(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "exercise_attempts"
    __table_args__ = (Index("ix_exercise_attempts_user_id_exercise_id", "user_id", "exercise_id"),)

    user_id: Mapped[uuid.UUID] = mapped_column(ForeignKey("users.id", ondelete="CASCADE"))
    exercise_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("exercises.id", ondelete="RESTRICT")
    )
    response_data: Mapped[dict[str, Any]] = mapped_column(
        JSONB, default=dict, server_default=text("'{}'::jsonb")
    )
    score: Mapped[Decimal | None]
    is_completed: Mapped[bool] = mapped_column(default=False, server_default=false())
    started_at: Mapped[datetime] = mapped_column(server_default=func.now())
    completed_at: Mapped[datetime | None]
