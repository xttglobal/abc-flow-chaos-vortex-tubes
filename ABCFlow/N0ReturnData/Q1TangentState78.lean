/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-68123057545 : ℚ) / 1152921504606846976, (34061528935 : ℚ) / 576460752303423488⟩, ⟨(-9310064309 : ℚ) / 288230376151711744, (18620128625 : ℚ) / 576460752303423488⟩, ⟨(-54018411123 : ℚ) / 1152921504606846976, (27009205557 : ℚ) / 576460752303423488⟩], ![⟨(-283890185681 : ℚ) / 576460752303423488, (567780371785 : ℚ) / 1152921504606846976⟩, ⟨(-144776970413 : ℚ) / 576460752303423488, (289553940825 : ℚ) / 1152921504606846976⟩, ⟨(-418437101353 : ℚ) / 1152921504606846976, (418437101365 : ℚ) / 1152921504606846976⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state78, box78⟩

end ABCFlow.N0ReturnTangent.Q1
