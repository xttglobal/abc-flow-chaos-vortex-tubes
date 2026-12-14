/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-236120272337 : ℚ) / 576460752303423488, (236120272999 : ℚ) / 576460752303423488⟩, ⟨(-64524722743 : ℚ) / 1152921504606846976, (64524722755 : ℚ) / 1152921504606846976⟩, ⟨(-40674638589 : ℚ) / 1152921504606846976, (40674638577 : ℚ) / 1152921504606846976⟩], ![⟨(-276184379313 : ℚ) / 72057594037927936, (4418950065603 : ℚ) / 1152921504606846976⟩, ⟨(-572804819961 : ℚ) / 1152921504606846976, (572804819979 : ℚ) / 1152921504606846976⟩, ⟨(-44783929227 : ℚ) / 144115188075855872, (358271433797 : ℚ) / 1152921504606846976⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state93, box93⟩

end ABCFlow.Leg3Tangent.Q3
