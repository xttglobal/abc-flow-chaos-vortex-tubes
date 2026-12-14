/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-791807113259 : ℚ) / 1152921504606846976, (791807114051 : ℚ) / 1152921504606846976⟩, ⟨(-140092732943 : ℚ) / 1152921504606846976, (17511591619 : ℚ) / 144115188075855872⟩, ⟨(-40819914013 : ℚ) / 576460752303423488, (20409957005 : ℚ) / 288230376151711744⟩], ![⟨(-2935167707557 : ℚ) / 576460752303423488, (5870335416413 : ℚ) / 1152921504606846976⟩, ⟨(-459556908861 : ℚ) / 576460752303423488, (459556908859 : ℚ) / 576460752303423488⟩, ⟨(-509969957691 : ℚ) / 1152921504606846976, (509969957695 : ℚ) / 1152921504606846976⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state100, box100⟩

end ABCFlow.Leg8Tangent.Q3
