/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-3199764236437 : ℚ) / 1152921504606846976, (3199764235955 : ℚ) / 1152921504606846976⟩, ⟨(-342416055971 : ℚ) / 576460752303423488, (684832111963 : ℚ) / 1152921504606846976⟩, ⟨(-53718431901 : ℚ) / 288230376151711744, (214873727623 : ℚ) / 1152921504606846976⟩], ![⟨(-23968029902797 : ℚ) / 1152921504606846976, (5992007476085 : ℚ) / 288230376151711744⟩, ⟨(-628458081621 : ℚ) / 144115188075855872, (628458081619 : ℚ) / 144115188075855872⟩, ⟨(-776160818621 : ℚ) / 576460752303423488, (776160818615 : ℚ) / 576460752303423488⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state124, box124⟩

end ABCFlow.Leg3Tangent.Q0
