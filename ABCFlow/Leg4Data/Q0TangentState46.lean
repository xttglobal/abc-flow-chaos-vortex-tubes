/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-17763073 : ℚ) / 144115188075855872, (71052179 : ℚ) / 576460752303423488⟩, ⟨(-28173473 : ℚ) / 1152921504606846976, (1760841 : ℚ) / 72057594037927936⟩, ⟨(-22333347 : ℚ) / 1152921504606846976, (22333347 : ℚ) / 1152921504606846976⟩], ![⟨(-18015814417 : ℚ) / 1152921504606846976, (2251976789 : ℚ) / 144115188075855872⟩, ⟨(-1400446013 : ℚ) / 1152921504606846976, (1400446007 : ℚ) / 1152921504606846976⟩, ⟨(-334151771 : ℚ) / 576460752303423488, (334151771 : ℚ) / 576460752303423488⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state46, box46⟩

end ABCFlow.Leg4Tangent.Q0
