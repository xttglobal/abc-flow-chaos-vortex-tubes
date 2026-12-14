/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-70885197301 : ℚ) / 576460752303423488, (141770395613 : ℚ) / 1152921504606846976⟩, ⟨(-4064704647 : ℚ) / 144115188075855872, (32517637455 : ℚ) / 1152921504606846976⟩, ⟨(-207243993 : ℚ) / 576460752303423488, (207243993 : ℚ) / 576460752303423488⟩], ![⟨(-288784622369 : ℚ) / 144115188075855872, (2310276977933 : ℚ) / 1152921504606846976⟩, ⟨(-516935748873 : ℚ) / 1152921504606846976, (516935748687 : ℚ) / 1152921504606846976⟩, ⟨(-4595048647 : ℚ) / 1152921504606846976, (2297524323 : ℚ) / 576460752303423488⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state109, box109⟩

end ABCFlow.Leg6Tangent.Q1
