/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State106
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box106 : Fin 2 → JetChecker.Box := ![![⟨(-82935919069 : ℚ) / 1152921504606846976, (82935919863 : ℚ) / 1152921504606846976⟩, ⟨(-36929456865 : ℚ) / 1152921504606846976, (36929457325 : ℚ) / 1152921504606846976⟩, ⟨(-284350185 : ℚ) / 1152921504606846976, (35543773 : ℚ) / 144115188075855872⟩], ![⟨(-1356076090687 : ℚ) / 1152921504606846976, (678038045585 : ℚ) / 576460752303423488⟩, ⟨(-73607895041 : ℚ) / 144115188075855872, (588863160579 : ℚ) / 1152921504606846976⟩, ⟨(-3714392299 : ℚ) / 1152921504606846976, (3714392299 : ℚ) / 1152921504606846976⟩]]

def state106 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state106, box106⟩

end ABCFlow.Leg6Tangent.Q2
