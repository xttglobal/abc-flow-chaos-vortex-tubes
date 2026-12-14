/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-9932636567 : ℚ) / 72057594037927936, (158922186341 : ℚ) / 1152921504606846976⟩, ⟨(-35243992851 : ℚ) / 576460752303423488, (70487985709 : ℚ) / 1152921504606846976⟩, ⟨(-47250687447 : ℚ) / 576460752303423488, (94501374895 : ℚ) / 1152921504606846976⟩], ![⟨(-1276450067093 : ℚ) / 1152921504606846976, (638225034213 : ℚ) / 576460752303423488⟩, ⟨(-269675426943 : ℚ) / 576460752303423488, (539350853879 : ℚ) / 1152921504606846976⟩, ⟨(-360862818021 : ℚ) / 576460752303423488, (360862818035 : ℚ) / 576460752303423488⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state82, box82⟩

end ABCFlow.Leg7Tangent.Q2
