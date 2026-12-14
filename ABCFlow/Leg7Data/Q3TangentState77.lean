/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-34160112509 : ℚ) / 576460752303423488, (68320224815 : ℚ) / 1152921504606846976⟩, ⟨(-53962892647 : ℚ) / 1152921504606846976, (26981446325 : ℚ) / 576460752303423488⟩, ⟨(-29797066927 : ℚ) / 576460752303423488, (59594133851 : ℚ) / 1152921504606846976⟩], ![⟨(-143675217619 : ℚ) / 288230376151711744, (287350435603 : ℚ) / 576460752303423488⟩, ⟨(-415149117635 : ℚ) / 1152921504606846976, (207574558821 : ℚ) / 576460752303423488⟩, ⟨(-456164524401 : ℚ) / 1152921504606846976, (114041131103 : ℚ) / 288230376151711744⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state77, box77⟩

end ABCFlow.Leg7Tangent.Q3
