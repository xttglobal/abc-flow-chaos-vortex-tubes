/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-64738489877 : ℚ) / 288230376151711744, (258953957567 : ℚ) / 1152921504606846976⟩, ⟨(-31502940737 : ℚ) / 576460752303423488, (15751470367 : ℚ) / 288230376151711744⟩, ⟨(-40008399667 : ℚ) / 1152921504606846976, (10002099917 : ℚ) / 288230376151711744⟩], ![⟨(-1215021044603 : ℚ) / 576460752303423488, (1215021044707 : ℚ) / 576460752303423488⟩, ⟨(-563532218683 : ℚ) / 1152921504606846976, (563532218675 : ℚ) / 1152921504606846976⟩, ⟨(-357342327025 : ℚ) / 1152921504606846976, (89335581757 : ℚ) / 288230376151711744⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state88, box88⟩

end ABCFlow.Leg3Tangent.Q2
