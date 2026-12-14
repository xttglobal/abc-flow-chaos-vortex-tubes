/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-2245325351 : ℚ) / 288230376151711744, (1122662699 : ℚ) / 144115188075855872⟩, ⟨(-1342714331 : ℚ) / 288230376151711744, (1342714331 : ℚ) / 288230376151711744⟩, ⟨(-6314550871 : ℚ) / 1152921504606846976, (6314550873 : ℚ) / 1152921504606846976⟩], ![⟨(-49962673317 : ℚ) / 288230376151711744, (99925347277 : ℚ) / 576460752303423488⟩, ⟨(-21889212139 : ℚ) / 576460752303423488, (43778424281 : ℚ) / 1152921504606846976⟩, ⟨(-50758324891 : ℚ) / 1152921504606846976, (25379162447 : ℚ) / 576460752303423488⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state62, box62⟩

end ABCFlow.Leg8Tangent.Q1
