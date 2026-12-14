/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-7191658469 : ℚ) / 1152921504606846976, (7191657815 : ℚ) / 1152921504606846976⟩, ⟨(-8393175 : ℚ) / 2251799813685248, (1074326399 : ℚ) / 288230376151711744⟩, ⟨(-2502214891 : ℚ) / 576460752303423488, (625553723 : ℚ) / 144115188075855872⟩], ![⟨(-95248038679 : ℚ) / 576460752303423488, (47624019457 : ℚ) / 288230376151711744⟩, ⟨(-20264114993 : ℚ) / 576460752303423488, (40528229981 : ℚ) / 1152921504606846976⟩, ⟨(-46536461989 : ℚ) / 1152921504606846976, (46536461989 : ℚ) / 1152921504606846976⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state62, box62⟩

end ABCFlow.Leg2Tangent.Q0
