/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-426070514165 : ℚ) / 1152921504606846976, (53258814421 : ℚ) / 144115188075855872⟩, ⟨(-64620633747 : ℚ) / 1152921504606846976, (64620633759 : ℚ) / 1152921504606846976⟩, ⟨(-4811223229 : ℚ) / 144115188075855872, (9622446455 : ℚ) / 288230376151711744⟩], ![⟨(-1994893611605 : ℚ) / 576460752303423488, (3989787220117 : ℚ) / 1152921504606846976⟩, ⟨(-575464568675 : ℚ) / 1152921504606846976, (287732284347 : ℚ) / 576460752303423488⟩, ⟨(-170387529805 : ℚ) / 576460752303423488, (340775059591 : ℚ) / 1152921504606846976⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state92, box92⟩

end ABCFlow.Leg3Tangent.Q3
