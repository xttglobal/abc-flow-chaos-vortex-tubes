/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-202885603635 : ℚ) / 72057594037927936, (3246169658951 : ℚ) / 1152921504606846976⟩, ⟨(-698268837201 : ℚ) / 1152921504606846976, (174567209291 : ℚ) / 288230376151711744⟩, ⟨(-219970828373 : ℚ) / 1152921504606846976, (219970828351 : ℚ) / 1152921504606846976⟩], ![⟨(-12215250568241 : ℚ) / 576460752303423488, (3053812641877 : ℚ) / 144115188075855872⟩, ⟨(-5151591171563 : ℚ) / 1152921504606846976, (2575795585753 : ℚ) / 576460752303423488⟩, ⟨(-1597244835319 : ℚ) / 1152921504606846976, (1597244835283 : ℚ) / 1152921504606846976⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state124, box124⟩

end ABCFlow.Leg3Tangent.Q3
