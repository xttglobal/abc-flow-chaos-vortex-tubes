/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-199425438031 : ℚ) / 1152921504606846976, (199425439457 : ℚ) / 1152921504606846976⟩, ⟨(-14589018331 : ℚ) / 576460752303423488, (14589018455 : ℚ) / 576460752303423488⟩, ⟨(-636686739 : ℚ) / 1152921504606846976, (636686739 : ℚ) / 1152921504606846976⟩], ![⟨(-1622307661003 : ℚ) / 576460752303423488, (3244615320583 : ℚ) / 1152921504606846976⟩, ⟨(-461412114203 : ℚ) / 1152921504606846976, (57676514255 : ℚ) / 144115188075855872⟩, ⟨(-6051834551 : ℚ) / 1152921504606846976, (3025917275 : ℚ) / 576460752303423488⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state111, box111⟩

end ABCFlow.Leg6Tangent.Q1
