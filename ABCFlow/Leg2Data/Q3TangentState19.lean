/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-553757 : ℚ) / 1152921504606846976, (276877 : ℚ) / 576460752303423488⟩, ⟨(-110991 : ℚ) / 288230376151711744, (221983 : ℚ) / 576460752303423488⟩, ⟨(-13217 : ℚ) / 144115188075855872, (13217 : ℚ) / 144115188075855872⟩], ![⟨(-69117273 : ℚ) / 576460752303423488, (69117271 : ℚ) / 576460752303423488⟩, ⟨(-110878347 : ℚ) / 1152921504606846976, (110878343 : ℚ) / 1152921504606846976⟩, ⟨(-12827073 : ℚ) / 576460752303423488, (25654147 : ℚ) / 1152921504606846976⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state19, box19⟩

end ABCFlow.Leg2Tangent.Q3
