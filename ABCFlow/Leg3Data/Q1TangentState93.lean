/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-233926568677 : ℚ) / 576460752303423488, (467853139575 : ℚ) / 1152921504606846976⟩, ⟨(-63796232175 : ℚ) / 1152921504606846976, (63796232171 : ℚ) / 1152921504606846976⟩, ⟨(-10072575751 : ℚ) / 288230376151711744, (40290303009 : ℚ) / 1152921504606846976⟩], ![⟨(-2184421020689 : ℚ) / 576460752303423488, (4368842043673 : ℚ) / 1152921504606846976⟩, ⟨(-282435377513 : ℚ) / 576460752303423488, (564870755027 : ℚ) / 1152921504606846976⟩, ⟨(-353940628377 : ℚ) / 1152921504606846976, (353940628377 : ℚ) / 1152921504606846976⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state93, box93⟩

end ABCFlow.Leg3Tangent.Q1
