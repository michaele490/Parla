from __future__ import annotations

import uuid
from typing import Any

from sqlalchemy import ForeignKey, String, false, text
from sqlalchemy.dialects.postgresql import JSONB
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.db.base import Base
from app.models.mixins import UUIDPrimaryKeyMixin


class Exercise(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "exercises"

    # Nullable: standalone drills (e.g. a 60-second "mi piace" sprint) aren't tied to a lesson.
    lesson_id: Mapped[uuid.UUID | None] = mapped_column(
        ForeignKey("lessons.id", ondelete="CASCADE"), index=True
    )
    title: Mapped[str] = mapped_column(String(200))
    exercise_type: Mapped[str] = mapped_column(String(50), index=True)
    configuration: Mapped[dict[str, Any]] = mapped_column(
        JSONB, default=dict, server_default=text("'{}'::jsonb")
    )
    order_index: Mapped[int]
    is_published: Mapped[bool] = mapped_column(default=False, server_default=false())

    lesson: Mapped[Lesson | None] = relationship(back_populates="exercises")
