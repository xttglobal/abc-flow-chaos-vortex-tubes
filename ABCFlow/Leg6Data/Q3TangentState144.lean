/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State144
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box144 : Fin 2 → JetChecker.Box := ![![⟨(-1073224462335 : ℚ) / 1152921504606846976, (268306115287 : ℚ) / 288230376151711744⟩, ⟨(-128061063569 : ℚ) / 576460752303423488, (256122127137 : ℚ) / 1152921504606846976⟩, ⟨(-98615742913 : ℚ) / 576460752303423488, (197231485833 : ℚ) / 1152921504606846976⟩], ![⟨(-1450419139219 : ℚ) / 144115188075855872, (11603353113495 : ℚ) / 1152921504606846976⟩, ⟨(-1708657064899 : ℚ) / 1152921504606846976, (1708657064875 : ℚ) / 1152921504606846976⟩, ⟨(-1241519866139 : ℚ) / 1152921504606846976, (310379966533 : ℚ) / 288230376151711744⟩]]

def state144 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state144, box144⟩

end ABCFlow.Leg6Tangent.Q3
