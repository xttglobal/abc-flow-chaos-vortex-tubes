/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-581774970241 : ℚ) / 1152921504606846976, (72721870673 : ℚ) / 144115188075855872⟩, ⟨(-83497479491 : ℚ) / 1152921504606846976, (10437184937 : ℚ) / 144115188075855872⟩, ⟨(-51390262435 : ℚ) / 1152921504606846976, (1605945701 : ℚ) / 36028797018963968⟩], ![⟨(-4975130983659 : ℚ) / 1152921504606846976, (2487565493387 : ℚ) / 576460752303423488⟩, ⟨(-677857169737 : ℚ) / 1152921504606846976, (338928584871 : ℚ) / 576460752303423488⟩, ⟨(-25908187879 : ℚ) / 72057594037927936, (414531006059 : ℚ) / 1152921504606846976⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state94, box94⟩

end ABCFlow.Leg4Tangent.Q3
