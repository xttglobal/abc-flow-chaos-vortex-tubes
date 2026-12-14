/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-98809847 : ℚ) / 1152921504606846976, (49404811 : ℚ) / 576460752303423488⟩, ⟨(-21034089 : ℚ) / 1152921504606846976, (10517035 : ℚ) / 576460752303423488⟩, ⟨(-58987 : ℚ) / 4503599627370496, (58987 : ℚ) / 4503599627370496⟩], ![⟨(-12917125131 : ℚ) / 1152921504606846976, (12917125159 : ℚ) / 1152921504606846976⟩, ⟨(-1311821261 : ℚ) / 1152921504606846976, (163977657 : ℚ) / 144115188075855872⟩, ⟨(-554248563 : ℚ) / 1152921504606846976, (554248563 : ℚ) / 1152921504606846976⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state44, box44⟩

end ABCFlow.Leg3Tangent.Q2
