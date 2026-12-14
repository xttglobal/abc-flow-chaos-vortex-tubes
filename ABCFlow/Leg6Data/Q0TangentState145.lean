/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State145
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box145 : Fin 2 → JetChecker.Box := ![![⟨(-610328876695 : ℚ) / 576460752303423488, (76291109795 : ℚ) / 72057594037927936⟩, ⟨(-268480117039 : ℚ) / 1152921504606846976, (134240058571 : ℚ) / 576460752303423488⟩, ⟨(-181399314711 : ℚ) / 1152921504606846976, (5668728585 : ℚ) / 36028797018963968⟩], ![⟨(-13069481468125 : ℚ) / 1152921504606846976, (13069481467537 : ℚ) / 1152921504606846976⟩, ⟨(-885514507921 : ℚ) / 576460752303423488, (1771029015837 : ℚ) / 1152921504606846976⟩, ⟨(-1136411515405 : ℚ) / 1152921504606846976, (1136411515403 : ℚ) / 1152921504606846976⟩]]

def state145 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state145, box145⟩

end ABCFlow.Leg6Tangent.Q0
