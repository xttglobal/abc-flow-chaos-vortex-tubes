/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-55398049215 : ℚ) / 144115188075855872, (443184394107 : ℚ) / 1152921504606846976⟩, ⟨(-128705955935 : ℚ) / 288230376151711744, (514823823725 : ℚ) / 1152921504606846976⟩, ⟨(-166631916333 : ℚ) / 576460752303423488, (83315958159 : ℚ) / 288230376151711744⟩], ![⟨(-1767864590943 : ℚ) / 576460752303423488, (1767864590467 : ℚ) / 576460752303423488⟩, ⟨(-3834886827951 : ℚ) / 1152921504606846976, (1917443413967 : ℚ) / 576460752303423488⟩, ⟨(-2425389455739 : ℚ) / 1152921504606846976, (1212694727843 : ℚ) / 576460752303423488⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state114, box114⟩

end ABCFlow.Leg3Tangent.Q3
