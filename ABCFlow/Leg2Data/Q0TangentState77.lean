/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-50719822553 : ℚ) / 1152921504606846976, (50719822347 : ℚ) / 1152921504606846976⟩, ⟨(-32439353247 : ℚ) / 1152921504606846976, (16219676619 : ℚ) / 576460752303423488⟩, ⟨(-42223749133 : ℚ) / 1152921504606846976, (42223749139 : ℚ) / 1152921504606846976⟩], ![⟨(-232123146039 : ℚ) / 576460752303423488, (464246292215 : ℚ) / 1152921504606846976⟩, ⟨(-68260581337 : ℚ) / 288230376151711744, (34130290667 : ℚ) / 144115188075855872⟩, ⟨(-176885273591 : ℚ) / 576460752303423488, (176885273597 : ℚ) / 576460752303423488⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state77, box77⟩

end ABCFlow.Leg2Tangent.Q0
