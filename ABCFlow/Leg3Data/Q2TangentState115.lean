/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-567578328757 : ℚ) / 1152921504606846976, (567578327847 : ℚ) / 1152921504606846976⟩, ⟨(-276055304525 : ℚ) / 576460752303423488, (552110609045 : ℚ) / 1152921504606846976⟩, ⟨(-313917248829 : ℚ) / 1152921504606846976, (156958624417 : ℚ) / 576460752303423488⟩], ![⟨(-4439944795883 : ℚ) / 1152921504606846976, (1109986198997 : ℚ) / 288230376151711744⟩, ⟨(-1023518142445 : ℚ) / 288230376151711744, (4094072569773 : ℚ) / 1152921504606846976⟩, ⟨(-1140104959753 : ℚ) / 576460752303423488, (1140104959753 : ℚ) / 576460752303423488⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state115, box115⟩

end ABCFlow.Leg3Tangent.Q2
