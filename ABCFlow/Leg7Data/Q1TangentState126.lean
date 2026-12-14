/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-207963942859 : ℚ) / 36028797018963968, (3327423083699 : ℚ) / 576460752303423488⟩, ⟨(-587774721785 : ℚ) / 576460752303423488, (146943680443 : ℚ) / 144115188075855872⟩, ⟨(-98578138197 : ℚ) / 288230376151711744, (394312552777 : ℚ) / 1152921504606846976⟩], ![⟨(-21229324780829 : ℚ) / 576460752303423488, (42458649562021 : ℚ) / 1152921504606846976⟩, ⟨(-3679543761389 : ℚ) / 576460752303423488, (7359087522797 : ℚ) / 1152921504606846976⟩, ⟨(-607752738255 : ℚ) / 288230376151711744, (303876369129 : ℚ) / 144115188075855872⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state126, box126⟩

end ABCFlow.Leg7Tangent.Q1
