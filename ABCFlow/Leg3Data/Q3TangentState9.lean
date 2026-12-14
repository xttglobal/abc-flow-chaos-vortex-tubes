/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State9
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box9 : Fin 2 → JetChecker.Box := ![![⟨(-82461 : ℚ) / 1152921504606846976, (20615 : ℚ) / 288230376151711744⟩, ⟨(-76493 : ℚ) / 1152921504606846976, (4781 : ℚ) / 72057594037927936⟩, ⟨(-28059 : ℚ) / 576460752303423488, (28059 : ℚ) / 576460752303423488⟩], ![⟨(-2769635 : ℚ) / 144115188075855872, (2769635 : ℚ) / 144115188075855872⟩, ⟨(-20654881 : ℚ) / 1152921504606846976, (20654877 : ℚ) / 1152921504606846976⟩, ⟨(-15189859 : ℚ) / 1152921504606846976, (7594929 : ℚ) / 576460752303423488⟩]]

def state9 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state9, box9⟩

end ABCFlow.Leg3Tangent.Q3
