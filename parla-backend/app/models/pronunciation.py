from __future__ import annotations

import uuid

from sqlalchemy import ForeignKey, String, Text
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.db.base import Base
from app.models.mixins import UUIDPrimaryKeyMixin


class PronunciationItem(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "pronunciation_items"

    language_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("languages.id", ondelete="RESTRICT"), index=True
    )
    stage_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("roadmap_stages.id", ondelete="RESTRICT"), index=True
    )
    grapheme: Mapped[str] = mapped_column(String(20))  # e.g. "gn", "gli", "sc"
    phonetic_description: Mapped[str | None] = mapped_column(Text)
    example_word: Mapped[str | None] = mapped_column(String(100))
    order_index: Mapped[int]

    audio: Mapped[list[PronunciationAudio]] = relationship(
        back_populates="item", cascade="all, delete-orphan", passive_deletes=True
    )


class PronunciationAudio(UUIDPrimaryKeyMixin, Base):
    __tablename__ = "pronunciation_audio"

    pronunciation_item_id: Mapped[uuid.UUID] = mapped_column(
        ForeignKey("pronunciation_items.id", ondelete="CASCADE"), index=True
    )
    storage_key: Mapped[str] = mapped_column(String(500))
    audio_type: Mapped[str] = mapped_column(String(30))
    duration_ms: Mapped[int | None]

    item: Mapped[PronunciationItem] = relationship(back_populates="audio")
