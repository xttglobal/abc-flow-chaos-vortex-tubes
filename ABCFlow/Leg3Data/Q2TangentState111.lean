/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State111
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box111 : Fin 2 → JetChecker.Box := ![![⟨(-282352994209 : ℚ) / 1152921504606846976, (8823531033 : ℚ) / 36028797018963968⟩, ⟨(-158763130905 : ℚ) / 576460752303423488, (317526261799 : ℚ) / 1152921504606846976⟩, ⟨(-140727565875 : ℚ) / 576460752303423488, (70363782939 : ℚ) / 288230376151711744⟩], ![⟨(-2395062530739 : ℚ) / 1152921504606846976, (2395062530865 : ℚ) / 1152921504606846976⟩, ⟨(-1200421893549 : ℚ) / 576460752303423488, (2400843787093 : ℚ) / 1152921504606846976⟩, ⟨(-2046405012437 : ℚ) / 1152921504606846976, (2046405012437 : ℚ) / 1152921504606846976⟩]]

def state111 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state111, box111⟩

end ABCFlow.Leg3Tangent.Q2
