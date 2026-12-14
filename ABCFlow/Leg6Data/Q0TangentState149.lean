/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State149
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box149 : Fin 2 → JetChecker.Box := ![![⟨(-2044390475093 : ℚ) / 1152921504606846976, (511097620091 : ℚ) / 288230376151711744⟩, ⟨(-281393771681 : ℚ) / 1152921504606846976, (281393771763 : ℚ) / 1152921504606846976⟩, ⟨(-136309170237 : ℚ) / 1152921504606846976, (34077292561 : ℚ) / 288230376151711744⟩], ![⟨(-10680859984575 : ℚ) / 576460752303423488, (21361719968221 : ℚ) / 1152921504606846976⟩, ⟨(-910029277249 : ℚ) / 576460752303423488, (14219207457 : ℚ) / 9007199254740992⟩, ⟨(-211264734523 : ℚ) / 288230376151711744, (422529469045 : ℚ) / 576460752303423488⟩]]

def state149 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state149, box149⟩

end ABCFlow.Leg6Tangent.Q0
