/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-2013717703101 : ℚ) / 1152921504606846976, (1006858851393 : ℚ) / 576460752303423488⟩, ⟨(-447905362887 : ℚ) / 576460752303423488, (55988170361 : ℚ) / 72057594037927936⟩, ⟨(-311986404021 : ℚ) / 1152921504606846976, (155993202015 : ℚ) / 576460752303423488⟩], ![⟨(-14179478467335 : ℚ) / 1152921504606846976, (886217404221 : ℚ) / 72057594037927936⟩, ⟨(-6174101104891 : ℚ) / 1152921504606846976, (6174101104907 : ℚ) / 1152921504606846976⟩, ⟨(-2115360153709 : ℚ) / 1152921504606846976, (2115360153735 : ℚ) / 1152921504606846976⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state120, box120⟩

end ABCFlow.Leg2Tangent.Q0
