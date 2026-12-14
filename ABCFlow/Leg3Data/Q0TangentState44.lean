/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-49367035 : ℚ) / 576460752303423488, (49367007 : ℚ) / 576460752303423488⟩, ⟨(-10496377 : ℚ) / 576460752303423488, (20992745 : ℚ) / 1152921504606846976⟩, ⟨(-15084037 : ℚ) / 1152921504606846976, (15084039 : ℚ) / 1152921504606846976⟩], ![⟨(-12906326247 : ℚ) / 1152921504606846976, (806645403 : ℚ) / 72057594037927936⟩, ⟨(-1307132531 : ℚ) / 1152921504606846976, (1307132547 : ℚ) / 1152921504606846976⟩, ⟨(-276289403 : ℚ) / 576460752303423488, (552578807 : ℚ) / 1152921504606846976⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state44, box44⟩

end ABCFlow.Leg3Tangent.Q0
