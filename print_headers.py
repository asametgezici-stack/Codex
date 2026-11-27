import edge_tts.communicate
import edge_tts.constants
import edge_tts.drm

headers = edge_tts.drm.DRM.headers_with_muid(edge_tts.constants.WSS_HEADERS)
print(headers)
