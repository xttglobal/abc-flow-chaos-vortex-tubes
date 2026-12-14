/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-1648427255 : ℚ) / 144115188075855872, (13187414953 : ℚ) / 1152921504606846976⟩, ⟨(-9444830595 : ℚ) / 1152921504606846976, (4722415291 : ℚ) / 576460752303423488⟩, ⟨(-10024331679 : ℚ) / 1152921504606846976, (5012165839 : ℚ) / 576460752303423488⟩], ![⟨(-33319314435 : ℚ) / 144115188075855872, (266554515603 : ℚ) / 1152921504606846976⟩, ⟨(-78793902221 : ℚ) / 1152921504606846976, (39396951113 : ℚ) / 576460752303423488⟩, ⟨(-82832920921 : ℚ) / 1152921504606846976, (82832920923 : ℚ) / 1152921504606846976⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state64, box64⟩

end ABCFlow.Leg7Tangent.Q0
