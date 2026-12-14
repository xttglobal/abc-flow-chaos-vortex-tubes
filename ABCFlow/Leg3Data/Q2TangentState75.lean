/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-15621313009 : ℚ) / 576460752303423488, (31242625285 : ℚ) / 1152921504606846976⟩, ⟨(-3748453543 : ℚ) / 144115188075855872, (7496907081 : ℚ) / 288230376151711744⟩, ⟨(-28755658075 : ℚ) / 1152921504606846976, (14377829039 : ℚ) / 576460752303423488⟩], ![⟨(-160941652571 : ℚ) / 576460752303423488, (321883305225 : ℚ) / 1152921504606846976⟩, ⟨(-67610356975 : ℚ) / 288230376151711744, (270441427889 : ℚ) / 1152921504606846976⟩, ⟨(-128901441357 : ℚ) / 576460752303423488, (64450720679 : ℚ) / 288230376151711744⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state75, box75⟩

end ABCFlow.Leg3Tangent.Q2
