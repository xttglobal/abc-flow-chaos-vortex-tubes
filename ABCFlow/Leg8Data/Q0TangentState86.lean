/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-278346894643 : ℚ) / 1152921504606846976, (139173447075 : ℚ) / 576460752303423488⟩, ⟨(-43342859933 : ℚ) / 576460752303423488, (86685719869 : ℚ) / 1152921504606846976⟩, ⟨(-63383926157 : ℚ) / 1152921504606846976, (7922990769 : ℚ) / 144115188075855872⟩], ![⟨(-1049844940577 : ℚ) / 576460752303423488, (2099689883835 : ℚ) / 1152921504606846976⟩, ⟨(-625426770971 : ℚ) / 1152921504606846976, (625426770971 : ℚ) / 1152921504606846976⟩, ⟨(-456864031949 : ℚ) / 1152921504606846976, (228432015975 : ℚ) / 576460752303423488⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state86, box86⟩

end ABCFlow.Leg8Tangent.Q0
