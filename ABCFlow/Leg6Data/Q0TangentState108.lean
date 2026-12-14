/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-59097615351 : ℚ) / 576460752303423488, (59097615807 : ℚ) / 576460752303423488⟩, ⟨(-17018088861 : ℚ) / 576460752303423488, (34036178079 : ℚ) / 1152921504606846976⟩, ⟨(-87859117 : ℚ) / 288230376151711744, (351436467 : ℚ) / 1152921504606846976⟩], ![⟨(-1927868522809 : ℚ) / 1152921504606846976, (963934261329 : ℚ) / 576460752303423488⟩, ⟨(-541796820919 : ℚ) / 1152921504606846976, (541796820915 : ℚ) / 1152921504606846976⟩, ⟨(-260103163 : ℚ) / 72057594037927936, (4161650607 : ℚ) / 1152921504606846976⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state108, box108⟩

end ABCFlow.Leg6Tangent.Q0
