from __future__ import annotations

import uuid
from datetime import datetime
from decimal import Decimal
from typing import Any

from sqlalchemy import ForeignKey, String, UniqueConstraint, func, true
from sqlalchemy.dialects.postgresql import JSONB
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.db.base import Base
from app.models.mixins import UUIDPrimaryKeyMixin


class PlacementTest(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "placement_tests"

    language_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("languages.id", ondelete="RESTRICT"), index=True
    )
    title: Mapped[str] = mapped_column(String(200))
    is_active: Mapped[bool] = mapped_column(default=True, server_default=true())

    questions: Mapped[list[PlacementQuestion]] = relationship(
        back_populates="test", cascade="all, delete-orphan", passive_deletes=True,
        order_by="PlacementQuestion.order_index",
    )


class PlacementQuestion(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "placement_questions"

    placement_test_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("placement_tests.id", ondelete="CASCADE"), index=True
    )
    question_type: Mapped[str] = mapped_column(String(50))
    question_content: Mapped[dict[str, Any]] = mapped_column(JSONB)
    order_index: Mapped[int]
    difficulty_level: Mapped[int]

    test: Mapped[PlacementTest] = relationship(back_populates="questions")


class PlacementAttempt(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "placement_attempts"

    user_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("users.id", ondelete="CASCADE"), index=True
    )
    placement_test_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("placement_tests.id", ondelete="RESTRICT")
    )
    score: Mapped[Decimal | None]
    assigned_stage_id: Mapped[uuid.UUID | None] = mapped_column(
        ForeignKey("roadmap_stages.id", ondelete="SET NULL")
    )
    started_at: Mapped[datetime] = mapped_column(server_default=func.now())
    completed_at: Mapped[datetime | None]

    responses: Mapped[list[PlacementResponse]] = relationship(
        back_populates="attempt", cascade="all, delete-orphan", passive_deletes=True
    )


class PlacementResponse(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "placement_responses"
    __table_args__ = (UniqueConstraint("placement_attempt_id", "placement_question_id"),)

    placement_attempt_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("placement_attempts.id", ondelete="CASCADE")
    )
    placement_question_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("placement_questions.id", ondelete="RESTRICT")
    )
    response_data: Mapped[dict[str, Any]] = mapped_column(JSONB)
    is_correct: Mapped[bool | None]
    score: Mapped[Decimal | None]

    attempt: Mapped[PlacementAttempt] = relationship(back_populates="responses")
    question: Mapped[PlacementQuestion] = relationship()
