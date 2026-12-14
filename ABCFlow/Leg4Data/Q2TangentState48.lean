/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-220430113 : ℚ) / 1152921504606846976, (27553767 : ℚ) / 144115188075855872⟩, ⟨(-44057757 : ℚ) / 1152921504606846976, (5507219 : ℚ) / 144115188075855872⟩, ⟨(-18613821 : ℚ) / 576460752303423488, (37227641 : ℚ) / 1152921504606846976⟩], ![⟨(-12636733563 : ℚ) / 576460752303423488, (12636733591 : ℚ) / 576460752303423488⟩, ⟨(-200909915 : ℚ) / 144115188075855872, (1607279317 : ℚ) / 1152921504606846976⟩, ⟨(-217319235 : ℚ) / 288230376151711744, (217319235 : ℚ) / 288230376151711744⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state48, box48⟩

end ABCFlow.Leg4Tangent.Q2
