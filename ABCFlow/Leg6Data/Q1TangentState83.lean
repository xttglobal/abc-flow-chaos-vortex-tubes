/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-1167410763 : ℚ) / 288230376151711744, (2334821519 : ℚ) / 576460752303423488⟩, ⟨(-3285586583 : ℚ) / 1152921504606846976, (3285586607 : ℚ) / 1152921504606846976⟩, ⟨(-766584271 : ℚ) / 576460752303423488, (383292131 : ℚ) / 288230376151711744⟩], ![⟨(-44603453817 : ℚ) / 576460752303423488, (44603453771 : ℚ) / 576460752303423488⟩, ⟨(-52437888379 : ℚ) / 1152921504606846976, (52437888369 : ℚ) / 1152921504606846976⟩, ⟨(-24490180915 : ℚ) / 1152921504606846976, (6122545233 : ℚ) / 288230376151711744⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state83, box83⟩

end ABCFlow.Leg6Tangent.Q1
