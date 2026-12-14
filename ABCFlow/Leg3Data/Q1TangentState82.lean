/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-106793561295 : ℚ) / 1152921504606846976, (6674597621 : ℚ) / 72057594037927936⟩, ⟨(-44882415667 : ℚ) / 1152921504606846976, (22441207833 : ℚ) / 576460752303423488⟩, ⟨(-6801910175 : ℚ) / 144115188075855872, (54415281403 : ℚ) / 1152921504606846976⟩], ![⟨(-505396649381 : ℚ) / 576460752303423488, (31587290607 : ℚ) / 36028797018963968⟩, ⟨(-50250492277 : ℚ) / 144115188075855872, (402003938215 : ℚ) / 1152921504606846976⟩, ⟨(-486607471899 : ℚ) / 1152921504606846976, (243303735949 : ℚ) / 576460752303423488⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state82, box82⟩

end ABCFlow.Leg3Tangent.Q1
