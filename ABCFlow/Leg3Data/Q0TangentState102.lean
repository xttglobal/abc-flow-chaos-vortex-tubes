/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-476260309861 : ℚ) / 1152921504606846976, (238130154537 : ℚ) / 576460752303423488⟩, ⟨(-141309364007 : ℚ) / 1152921504606846976, (70654681993 : ℚ) / 576460752303423488⟩, ⟨(-29525721599 : ℚ) / 576460752303423488, (59051443207 : ℚ) / 1152921504606846976⟩], ![⟨(-4347302415817 : ℚ) / 1152921504606846976, (2173651209331 : ℚ) / 576460752303423488⟩, ⟨(-1116807173817 : ℚ) / 1152921504606846976, (558403586911 : ℚ) / 576460752303423488⟩, ⟨(-440503037677 : ℚ) / 1152921504606846976, (220251518837 : ℚ) / 576460752303423488⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state102, box102⟩

end ABCFlow.Leg3Tangent.Q0
