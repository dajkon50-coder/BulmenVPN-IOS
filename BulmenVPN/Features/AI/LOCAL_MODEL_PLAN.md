# Bulmen AI — on-device only

Cloud inference is explicitly out of scope.

The app UI is currently a shell. Real responses require an embedded or downloaded
on-device model runtime. Candidate architecture: llama.cpp with a quantized GGUF
model, invoked locally on the iPhone. The model must be selected by measured RAM,
latency and thermal behavior across iPhone 12–15 Pro Max; the base iPhone 12 has
less memory headroom than Pro Max models.

Do not bundle a large model until its license, download size, memory use and
performance have been checked. Keep inference offline and do not send prompts to
a remote API. Add a clear model download/install state and report when no model is
available instead of generating placeholder replies.
