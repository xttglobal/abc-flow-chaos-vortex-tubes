/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-2285672431973 : ℚ) / 576460752303423488, (285709054081 : ℚ) / 72057594037927936⟩, ⟨(-18367010455 : ℚ) / 36028797018963968, (587744334581 : ℚ) / 1152921504606846976⟩, ⟨(-79746122879 : ℚ) / 576460752303423488, (79746122883 : ℚ) / 576460752303423488⟩], ![⟨(-34274986486027 : ℚ) / 1152921504606846976, (34274986487583 : ℚ) / 1152921504606846976⟩, ⟨(-269819413229 : ℚ) / 72057594037927936, (4317110611669 : ℚ) / 1152921504606846976⟩, ⟨(-1152269387419 : ℚ) / 1152921504606846976, (1152269387423 : ℚ) / 1152921504606846976⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state128, box128⟩

end ABCFlow.Leg3Tangent.Q1
