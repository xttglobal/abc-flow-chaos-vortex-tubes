/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-5076408595591 : ℚ) / 1152921504606846976, (634551074435 : ℚ) / 144115188075855872⟩, ⟨(-327944519487 : ℚ) / 576460752303423488, (327944519495 : ℚ) / 576460752303423488⟩, ⟨(-44599631359 : ℚ) / 288230376151711744, (178398525445 : ℚ) / 1152921504606846976⟩], ![⟨(-17889969351485 : ℚ) / 576460752303423488, (35779938701543 : ℚ) / 1152921504606846976⟩, ⟨(-4531347318117 : ℚ) / 1152921504606846976, (1132836829523 : ℚ) / 288230376151711744⟩, ⟨(-606316036715 : ℚ) / 576460752303423488, (151579009177 : ℚ) / 144115188075855872⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state128, box128⟩

end ABCFlow.Leg2Tangent.Q3
