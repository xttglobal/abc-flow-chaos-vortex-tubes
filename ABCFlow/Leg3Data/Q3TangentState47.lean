/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-47495789 : ℚ) / 288230376151711744, (23747913 : ℚ) / 144115188075855872⟩, ⟨(-38772923 : ℚ) / 1152921504606846976, (38772929 : ℚ) / 1152921504606846976⟩, ⟨(-7884881 : ℚ) / 288230376151711744, (31539523 : ℚ) / 1152921504606846976⟩], ![⟨(-5365827163 : ℚ) / 288230376151711744, (10731654149 : ℚ) / 576460752303423488⟩, ⟨(-777993657 : ℚ) / 576460752303423488, (777993647 : ℚ) / 576460752303423488⟩, ⟨(-796232087 : ℚ) / 1152921504606846976, (398116043 : ℚ) / 576460752303423488⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state47, box47⟩

end ABCFlow.Leg3Tangent.Q3
