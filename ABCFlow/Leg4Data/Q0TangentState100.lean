/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-195360559157 : ℚ) / 288230376151711744, (781442233015 : ℚ) / 1152921504606846976⟩, ⟨(-99254207611 : ℚ) / 1152921504606846976, (99254207601 : ℚ) / 1152921504606846976⟩, ⟨(-35221566161 : ℚ) / 576460752303423488, (35221566165 : ℚ) / 576460752303423488⟩], ![⟨(-6592242614107 : ℚ) / 1152921504606846976, (6592242612259 : ℚ) / 1152921504606846976⟩, ⟨(-375093110455 : ℚ) / 576460752303423488, (750186220937 : ℚ) / 1152921504606846976⟩, ⟨(-64293207989 : ℚ) / 144115188075855872, (128586415973 : ℚ) / 288230376151711744⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state100, box100⟩

end ABCFlow.Leg4Tangent.Q0
