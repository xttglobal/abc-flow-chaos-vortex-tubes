/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State129
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box129 : Fin 2 → JetChecker.Box := ![![⟨(-5899164352371 : ℚ) / 1152921504606846976, (1474791088925 : ℚ) / 288230376151711744⟩, ⟨(-94963179449 : ℚ) / 144115188075855872, (759705435611 : ℚ) / 1152921504606846976⟩, ⟨(-212575329487 : ℚ) / 1152921504606846976, (212575329493 : ℚ) / 1152921504606846976⟩], ![⟨(-40102355255029 : ℚ) / 1152921504606846976, (20051177625351 : ℚ) / 576460752303423488⟩, ⟨(-5049000130929 : ℚ) / 1152921504606846976, (2524500065465 : ℚ) / 576460752303423488⟩, ⟨(-1387853328147 : ℚ) / 1152921504606846976, (693926664075 : ℚ) / 576460752303423488⟩]]

def state129 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state129, box129⟩

end ABCFlow.Leg4Tangent.Q1
