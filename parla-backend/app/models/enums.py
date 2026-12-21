import enum

from sqlalchemy import Enum


class StageStatus(enum.StrEnum):
    LOCKED = "locked"
    AVAILABLE = "available"
    IN_PROGRESS = "in_progress"
    COMPLETED = "completed"
    TESTED_OUT = "tested_out"


class SentenceAudioType(enum.StrEnum):
    SLOW_CONNECTED = "slow_connected"
    NATIVE_NORMAL = "native_normal"
    AMBIENT_NOISE = "ambient_noise"


class LemmaProgressSource(enum.StrEnum):
    LESSON = "lesson"
    PLACEMENT = "placement"


def string_enum(enum_cls: type[enum.Enum], name: str) -> Enum:
    """Store the enum's *value* in a plain VARCHAR (no native Postgres ENUM type).

    Native enums are painful to alter in migrations; VARCHAR + Python-side validation is simpler.
    """
    return Enum(
        enum_cls,
        name=name,
        native_enum=False,
        length=32,
        validate_strings=True,
        values_callable=lambda e: [m.value for m in e],
    )
