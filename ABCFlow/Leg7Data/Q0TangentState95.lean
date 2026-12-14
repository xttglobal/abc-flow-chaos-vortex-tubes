/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-451915493713 : ℚ) / 576460752303423488, (903830982333 : ℚ) / 1152921504606846976⟩, ⟨(-55980333673 : ℚ) / 576460752303423488, (6997541709 : ℚ) / 72057594037927936⟩, ⟨(-75473410613 : ℚ) / 1152921504606846976, (37736705305 : ℚ) / 576460752303423488⟩], ![⟨(-7132518260945 : ℚ) / 1152921504606846976, (3566259130629 : ℚ) / 576460752303423488⟩, ⟨(-419783766907 : ℚ) / 576460752303423488, (419783766899 : ℚ) / 576460752303423488⟩, ⟨(-559608671357 : ℚ) / 1152921504606846976, (559608671367 : ℚ) / 1152921504606846976⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state95, box95⟩

end ABCFlow.Leg7Tangent.Q0
