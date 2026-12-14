/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-27953529987 : ℚ) / 1152921504606846976, (27953530171 : ℚ) / 1152921504606846976⟩, ⟨(-13433060765 : ℚ) / 576460752303423488, (26866121865 : ℚ) / 1152921504606846976⟩, ⟨(-128345901 : ℚ) / 576460752303423488, (128345899 : ℚ) / 576460752303423488⟩], ![⟨(-29343088839 : ℚ) / 72057594037927936, (469489421561 : ℚ) / 1152921504606846976⟩, ⟨(-429230056489 : ℚ) / 1152921504606846976, (214615028335 : ℚ) / 576460752303423488⟩, ⟨(-979494877 : ℚ) / 288230376151711744, (1958989753 : ℚ) / 576460752303423488⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state100, box100⟩

end ABCFlow.Leg6Tangent.Q2
