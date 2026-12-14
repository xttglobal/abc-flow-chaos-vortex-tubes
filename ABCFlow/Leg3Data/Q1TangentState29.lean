/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-823783 : ℚ) / 288230376151711744, (1647577 : ℚ) / 576460752303423488⟩, ⟨(-583907 : ℚ) / 288230376151711744, (2335625 : ℚ) / 1152921504606846976⟩, ⟨(-542365 : ℚ) / 1152921504606846976, (135591 : ℚ) / 288230376151711744⟩], ![⟨(-784044901 : ℚ) / 1152921504606846976, (784044913 : ℚ) / 1152921504606846976⟩, ⟨(-534846177 : ℚ) / 1152921504606846976, (534846185 : ℚ) / 1152921504606846976⟩, ⟨(-97106855 : ℚ) / 1152921504606846976, (97106853 : ℚ) / 1152921504606846976⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state29, box29⟩

end ABCFlow.Leg3Tangent.Q1
