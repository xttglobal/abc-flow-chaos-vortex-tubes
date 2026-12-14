/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-13127976709 : ℚ) / 1152921504606846976, (3281994175 : ℚ) / 288230376151711744⟩, ⟨(-19096399899 : ℚ) / 1152921504606846976, (19096399899 : ℚ) / 1152921504606846976⟩, ⟨(-8152083859 : ℚ) / 576460752303423488, (8152083861 : ℚ) / 576460752303423488⟩], ![⟨(-184290586829 : ℚ) / 1152921504606846976, (92145292959 : ℚ) / 576460752303423488⟩, ⟨(-20357462715 : ℚ) / 144115188075855872, (162859701717 : ℚ) / 1152921504606846976⟩, ⟨(-138141622499 : ℚ) / 1152921504606846976, (138141622497 : ℚ) / 1152921504606846976⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state69, box69⟩

end ABCFlow.Leg2Tangent.Q3
