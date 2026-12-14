/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-344724240917 : ℚ) / 1152921504606846976, (43090530115 : ℚ) / 144115188075855872⟩, ⟨(-428787822103 : ℚ) / 1152921504606846976, (214393911055 : ℚ) / 576460752303423488⟩, ⟨(-350531466689 : ℚ) / 1152921504606846976, (21908216669 : ℚ) / 72057594037927936⟩], ![⟨(-1339072956893 : ℚ) / 576460752303423488, (1339072956529 : ℚ) / 576460752303423488⟩, ⟨(-3020853925029 : ℚ) / 1152921504606846976, (3020853925033 : ℚ) / 1152921504606846976⟩, ⟨(-2392655979767 : ℚ) / 1152921504606846976, (1196327989869 : ℚ) / 576460752303423488⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state112, box112⟩

end ABCFlow.Leg2Tangent.Q3
