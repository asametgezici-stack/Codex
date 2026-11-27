import edge_tts.drm
from edge_tts.constants import *
import uuid
print("URL:", f"wss://{BASE_URL}/edge/v1?TrustedClientToken={TRUSTED_CLIENT_TOKEN}&ConnectionId={uuid.uuid4().hex}&Sec-MS-GEC={edge_tts.drm.DRM.generate_sec_ms_gec()}&Sec-MS-GEC-Version={SEC_MS_GEC_VERSION}")
