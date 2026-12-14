/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-17201398595 : ℚ) / 1152921504606846976, (17201397685 : ℚ) / 1152921504606846976⟩, ⟨(-14080199165 : ℚ) / 576460752303423488, (28160398317 : ℚ) / 1152921504606846976⟩, ⟨(-11356495295 : ℚ) / 576460752303423488, (11356495297 : ℚ) / 576460752303423488⟩], ![⟨(-211213356257 : ℚ) / 1152921504606846976, (3300208685 : ℚ) / 18014398509481984⟩, ⟨(-231901310625 : ℚ) / 1152921504606846976, (231901310619 : ℚ) / 1152921504606846976⟩, ⟨(-185809603025 : ℚ) / 1152921504606846976, (92904801507 : ℚ) / 576460752303423488⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state72, box72⟩

end ABCFlow.Leg4Tangent.Q0
