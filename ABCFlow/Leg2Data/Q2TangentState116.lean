/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-847314431785 : ℚ) / 1152921504606846976, (13239288009 : ℚ) / 18014398509481984⟩, ⟨(-635666061313 : ℚ) / 1152921504606846976, (317833030661 : ℚ) / 576460752303423488⟩, ⟨(-38528485623 : ℚ) / 144115188075855872, (308227884999 : ℚ) / 1152921504606846976⟩], ![⟨(-1528241564415 : ℚ) / 288230376151711744, (6112966257603 : ℚ) / 1152921504606846976⟩, ⟨(-2204593956537 : ℚ) / 576460752303423488, (4409187913089 : ℚ) / 1152921504606846976⟩, ⟨(-1049191883515 : ℚ) / 576460752303423488, (2098383767033 : ℚ) / 1152921504606846976⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state116, box116⟩

end ABCFlow.Leg2Tangent.Q2
