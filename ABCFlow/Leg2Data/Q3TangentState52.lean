/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-654967177 : ℚ) / 1152921504606846976, (654967173 : ℚ) / 1152921504606846976⟩, ⟨(-171902665 : ℚ) / 1152921504606846976, (171902669 : ℚ) / 1152921504606846976⟩, ⟨(-37407637 : ℚ) / 288230376151711744, (74815273 : ℚ) / 576460752303423488⟩], ![⟨(-25066450395 : ℚ) / 576460752303423488, (12533225057 : ℚ) / 288230376151711744⟩, ⟨(-3005626735 : ℚ) / 1152921504606846976, (375703341 : ℚ) / 144115188075855872⟩, ⟨(-2092082537 : ℚ) / 1152921504606846976, (261510317 : ℚ) / 144115188075855872⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state52, box52⟩

end ABCFlow.Leg2Tangent.Q3
