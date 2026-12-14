/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-773529782265 : ℚ) / 1152921504606846976, (386764894149 : ℚ) / 576460752303423488⟩, ⟨(-1365857901 : ℚ) / 18014398509481984, (43707452835 : ℚ) / 576460752303423488⟩, ⟨(-66352145021 : ℚ) / 1152921504606846976, (66352145025 : ℚ) / 1152921504606846976⟩], ![⟨(-3283372271783 : ℚ) / 576460752303423488, (820843066993 : ℚ) / 144115188075855872⟩, ⟨(-21408468223 : ℚ) / 36028797018963968, (171267745783 : ℚ) / 288230376151711744⟩, ⟨(-510484863347 : ℚ) / 1152921504606846976, (510484863351 : ℚ) / 1152921504606846976⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state98, box98⟩

end ABCFlow.Leg4Tangent.Q1
