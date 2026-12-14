/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-42949 : ℚ) / 1152921504606846976, (42951 : ℚ) / 1152921504606846976⟩, ⟨(-8427 : ℚ) / 288230376151711744, (33707 : ℚ) / 1152921504606846976⟩, ⟨(-36299 : ℚ) / 1152921504606846976, (36299 : ℚ) / 1152921504606846976⟩], ![⟨(-5677039 : ℚ) / 576460752303423488, (11354077 : ℚ) / 1152921504606846976⟩, ⟨(-4481071 : ℚ) / 576460752303423488, (2240535 : ℚ) / 288230376151711744⟩, ⟨(-9663215 : ℚ) / 1152921504606846976, (9663215 : ℚ) / 1152921504606846976⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state6, box6⟩

end ABCFlow.Leg3Tangent.Q2
