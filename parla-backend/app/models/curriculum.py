from __future__ import annotations

import uuid

from sqlalchemy import ForeignKey, Index, String, Text, UniqueConstraint, false, true
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.db.base import Base
from app.models.mixins import CreatedAtMixin, UUIDPrimaryKeyMixin


class Language(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "languages"

    name: Mapped[str] = mapped_column(String(100))
    code: Mapped[str] = mapped_column(String(10), unique=True)  # e.g. "it"
    is_active: Mapped[bool] = mapped_column(default=True, server_default=true())

    stages: Mapped[list[RoadmapStage]] = relationship(back_populates="language")


class RoadmapStage(UUIDPrimaryKeyMixin, CreatedAtMixin, Base):
    __tablename__ = "roadmap_stages"
    __table_args__ = (UniqueConstraint("language_id", "stage_number"),)

    language_id: Mapped[uuid.UUID] = mapped_column(ForeignKey("languages.id", ondelete="RESTRICT"))
    stage_number: Mapped[int]
    title: Mapped[str] = mapped_column(String(200))
    description: Mapped[str] = mapped_column(Text)

    language: Mapped[Language] = relationship(back_populates="stages")
    topics: Mapped[list[Topic]] = relationship(back_populates="stage")
    lessons: Mapped[list[Lesson]] = relationship(back_populates="stage")


class Topic(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "topics"

    stage_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("roadmap_stages.id", ondelete="RESTRICT"), index=True
    )
    title: Mapped[str] = mapped_column(String(200))
    description: Mapped[str] = mapped_column(Text)

    stage: Mapped[RoadmapStage] = relationship(back_populates="topics")
    lessons: Mapped[list[Lesson]] = relationship(back_populates="topic")


class Lesson(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "lessons"
    __table_args__ = (Index("ix_lessons_stage_id_order_index", "stage_id", "order_index"),)

    stage_id: Mapped[uuid.UUID] = mapped_column(ForeignKey("roadmap_stages.id", ondelete="RESTRICT"))
    topic_id: Mapped[uuid.UUID | None] = mapped_column(
        ForeignKey("topics.id", ondelete="SET NULL"), index=True
    )
    title: Mapped[str] = mapped_column(String(200))
    description: Mapped[str] = mapped_column(Text)
    order_index: Mapped[int]
    is_published: Mapped[bool] = mapped_column(default=False, server_default=false())

    stage: Mapped[RoadmapStage] = relationship(back_populates="lessons")
    topic: Mapped[Topic | None] = relationship(back_populates="lessons")
    exercises: Mapped[list[Exercise]] = relationship(back_populates="lesson")
    lesson_sentences: Mapped[list[LessonSentence]] = relationship(
        back_populates="lesson", cascade="all, delete-orphan", passive_deletes=True,
        order_by="LessonSentence.order_index",
    )
