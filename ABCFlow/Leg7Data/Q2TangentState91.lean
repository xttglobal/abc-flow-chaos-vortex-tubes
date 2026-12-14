/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-298898823039 : ℚ) / 576460752303423488, (149449412435 : ℚ) / 288230376151711744⟩, ⟨(-110792165543 : ℚ) / 1152921504606846976, (55396082773 : ℚ) / 576460752303423488⟩, ⟨(-63707551573 : ℚ) / 1152921504606846976, (31853775787 : ℚ) / 576460752303423488⟩], ![⟨(-1185723333141 : ℚ) / 288230376151711744, (4742893336453 : ℚ) / 1152921504606846976⟩, ⟨(-843713538161 : ℚ) / 1152921504606846976, (421856769069 : ℚ) / 576460752303423488⟩, ⟨(-241825120151 : ℚ) / 576460752303423488, (241825120159 : ℚ) / 576460752303423488⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state91, box91⟩

end ABCFlow.Leg7Tangent.Q2
