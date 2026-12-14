/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-1734030293 : ℚ) / 576460752303423488, (3468061397 : ℚ) / 1152921504606846976⟩, ⟨(-833837755 : ℚ) / 576460752303423488, (833837757 : ℚ) / 576460752303423488⟩, ⟨(-1553864635 : ℚ) / 1152921504606846976, (194233079 : ℚ) / 144115188075855872⟩], ![⟨(-146009793779 : ℚ) / 1152921504606846976, (4562805995 : ℚ) / 36028797018963968⟩, ⟨(-9433928409 : ℚ) / 576460752303423488, (18867856805 : ℚ) / 1152921504606846976⟩, ⟨(-17156819467 : ℚ) / 1152921504606846976, (2144602433 : ℚ) / 144115188075855872⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state59, box59⟩

end ABCFlow.Leg3Tangent.Q3
