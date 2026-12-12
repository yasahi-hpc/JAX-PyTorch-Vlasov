HloModule jit_run_chunk, entry_computation_layout={(f64[128]{0}, f64[128]{0}, f64[65]{0}, s32[6]{0}, f64[128]{0}, /*index=5*/f64[128]{0}, f64[128,128]{1,0}, f64[128]{0}, f64[], s64[])->(f64[128]{0}, f64[128]{0}, f64[65]{0}, s32[6]{0}, f64[128]{0}, /*index=5*/f64[128]{0}, f64[128,128]{1,0}, f64[128]{0}, f64[], s64[])}

_where.1 {
  Arg_0.4 = pred[] parameter(0)
  Arg_1.4 = s32[] parameter(1)
  Arg_2.3 = s32[] parameter(2)
  ROOT select_n.1 = s32[] select(Arg_0.4, Arg_1.4, Arg_2.3)
}

remainder.2 {
  Arg_0.5 = s32[128,128,6]{2,1,0} parameter(0)
  Arg_1.5 = s64[] parameter(1)
  convert_element_type.2 = s32[] convert(Arg_1.5)
  constant.33 = s32[] constant(0)
  eq.1 = pred[] compare(convert_element_type.2, constant.33), direction=EQ
  constant.32 = s32[] constant(1)
  jit__where_.1 = s32[] call(eq.1, constant.32, convert_element_type.2), to_apply=_where.1
  rem.2 = s32[128,128,6]{2,1,0} broadcast(jit__where_.1), dimensions={}
  rem.3 = s32[128,128,6]{2,1,0} remainder(Arg_0.5, rem.2)
  constant.31 = s32[] constant(0)
  broadcast.11 = s32[128,128,6]{2,1,0} broadcast(constant.31), dimensions={}
  lt.3 = pred[128,128,6]{2,1,0} compare(rem.3, broadcast.11), direction=LT
  lt.4 = pred[] compare(jit__where_.1, constant.33), direction=LT
  ne.4 = pred[128,128,6]{2,1,0} broadcast(lt.4), dimensions={}
  ne.5 = pred[128,128,6]{2,1,0} compare(lt.3, ne.4), direction=NE
  ne.3 = pred[128,128,6]{2,1,0} compare(rem.3, broadcast.11), direction=NE
  and.1 = pred[128,128,6]{2,1,0} and(ne.5, ne.3)
  add.10 = s32[128,128,6]{2,1,0} broadcast(jit__where_.1), dimensions={}
  add.11 = s32[128,128,6]{2,1,0} add(rem.3, add.10)
  ROOT select_n.3 = s32[128,128,6]{2,1,0} select(and.1, add.11, rem.3)
}

advect_1d_vectorized.3 {
  constant.49 = f64[] constant(1)
  broadcast.21 = f64[128,1]{1,0} broadcast(constant.49), dimensions={}
  Arg_1.6 = f64[128]{0} parameter(1)
  broadcast_in_dim.6 = f64[128,1]{1,0} reshape(Arg_1.6)
  Arg_2.4 = f64[] parameter(2)
  mul.39 = f64[128,1]{1,0} broadcast(Arg_2.4), dimensions={}
  mul.40 = f64[128,1]{1,0} multiply(broadcast_in_dim.6, mul.39)
  Arg_3.2 = f64[] parameter(3)
  div.33 = f64[128,1]{1,0} broadcast(Arg_3.2), dimensions={}
  div.34 = f64[128,1]{1,0} divide(mul.40, div.33)
  floor.1 = f64[128,1]{1,0} floor(div.34)
  sub.25 = f64[128,1]{1,0} subtract(div.34, floor.1)
  sub.26 = f64[128,1]{1,0} subtract(broadcast.21, sub.25)
  constant.44 = f64[] constant(20)
  div.32 = f64[128,1]{1,0} broadcast(constant.44), dimensions={}
  div.35 = f64[128,1]{1,0} divide(sub.26, div.32)
  mul.42 = f64[128,1]{1,0} multiply(sub.26, sub.26)
  constant.43 = f64[] constant(24)
  broadcast.20 = f64[128,1]{1,0} broadcast(constant.43), dimensions={}
  div.36 = f64[128,1]{1,0} divide(mul.42, broadcast.20)
  sub.35 = f64[128,1]{1,0} subtract(div.35, div.36)
  mul.43 = f64[128,1]{1,0} multiply(mul.42, sub.26)
  div.37 = f64[128,1]{1,0} divide(mul.43, broadcast.20)
  sub.36 = f64[128,1]{1,0} subtract(sub.35, div.37)
  mul.44 = f64[128,1]{1,0} multiply(mul.43, sub.26)
  div.38 = f64[128,1]{1,0} divide(mul.44, broadcast.20)
  add.45 = f64[128,1]{1,0} add(sub.36, div.38)
  mul.45 = f64[128,1]{1,0} multiply(mul.44, sub.26)
  constant.42 = f64[] constant(120)
  broadcast.19 = f64[128,1]{1,0} broadcast(constant.42), dimensions={}
  div.39 = f64[128,1]{1,0} divide(mul.45, broadcast.19)
  sub.37 = f64[128,1]{1,0} subtract(add.45, div.39)
  mul.52 = f64[128,1]{1,0} broadcast(sub.37), dimensions={0,1}
  mul.53 = f64[128]{0} reshape(mul.52)
  mul.54 = f64[128,128]{1,0} broadcast(mul.53), dimensions={0}
  Arg_0.6 = f64[128,128]{1,0} parameter(0)
  reshape.3 = f64[16384]{0} reshape(Arg_0.6)
  iota.3 = s64[128]{0} iota(), iota_dimension=0
  broadcast_in_dim.10 = s64[128,1,1]{2,1,0} reshape(iota.3)
  constant.47 = s64[] constant(128)
  mul.38 = s64[128,1,1]{2,1,0} broadcast(constant.47), dimensions={}
  mul.41 = s64[128,1,1]{2,1,0} multiply(broadcast_in_dim.10, mul.38)
  add.40 = s64[128,1,1]{2,1,0} broadcast(mul.41), dimensions={0,1,2}
  add.41 = s64[128]{0} reshape(add.40)
  add.42 = s64[128,128,6]{2,1,0} broadcast(add.41), dimensions={0}
  iota.2 = s32[128]{0} iota(), iota_dimension=0
  broadcast_in_dim.7 = s32[1,128]{1,0} reshape(iota.2)
  sub.27 = s32[1,128]{1,0} broadcast(broadcast_in_dim.7), dimensions={0,1}
  sub.28 = s32[128]{0} reshape(sub.27)
  sub.29 = s32[128,128]{1,0} broadcast(sub.28), dimensions={1}
  convert_element_type.5 = s32[128,1]{1,0} convert(floor.1)
  sub.30 = s32[128,1]{1,0} broadcast(convert_element_type.5), dimensions={0,1}
  sub.31 = s32[128]{0} reshape(sub.30)
  sub.32 = s32[128,128]{1,0} broadcast(sub.31), dimensions={0}
  sub.33 = s32[128,128]{1,0} subtract(sub.29, sub.32)
  constant.48 = s32[] constant(1)
  sub.24 = s32[128,128]{1,0} broadcast(constant.48), dimensions={}
  sub.34 = s32[128,128]{1,0} subtract(sub.33, sub.24)
  broadcast_in_dim.8 = s32[128,128,1]{2,1,0} reshape(sub.34)
  add.33 = s32[128,128,1]{2,1,0} broadcast(broadcast_in_dim.8), dimensions={0,1,2}
  add.34 = s32[128,128]{1,0} reshape(add.33)
  add.35 = s32[128,128,6]{2,1,0} broadcast(add.34), dimensions={0,1}
  Arg_4.2 = s32[6]{0} parameter(4)
  broadcast_in_dim.9 = s32[1,1,6]{2,1,0} reshape(Arg_4.2)
  add.36 = s32[1,1,6]{2,1,0} broadcast(broadcast_in_dim.9), dimensions={0,1,2}
  add.37 = s32[6]{0} reshape(add.36)
  add.38 = s32[128,128,6]{2,1,0} broadcast(add.37), dimensions={2}
  add.39 = s32[128,128,6]{2,1,0} add(add.35, add.38)
  constant.50 = s64[] constant(128)
  jit_remainder_.1 = s32[128,128,6]{2,1,0} call(add.39, constant.50), to_apply=remainder.2
  convert_element_type.6 = s64[128,128,6]{2,1,0} convert(jit_remainder_.1)
  add.43 = s64[128,128,6]{2,1,0} add(add.42, convert_element_type.6)
  reshape.4 = s64[98304]{0} reshape(add.43)
  constant.46 = s64[] constant(0)
  lt.6 = s64[98304]{0} broadcast(constant.46), dimensions={}
  lt.7 = pred[98304]{0} compare(reshape.4, lt.6), direction=LT
  constant.45 = s64[] constant(16384)
  add.32 = s64[98304]{0} broadcast(constant.45), dimensions={}
  add.44 = s64[98304]{0} add(reshape.4, add.32)
  select_n.5 = s64[98304]{0} select(lt.7, add.44, reshape.4)
  convert_element_type.7 = s32[98304]{0} convert(select_n.5)
  broadcast_in_dim.11 = s32[98304,1]{1,0} reshape(convert_element_type.7)
  gather.1 = f64[98304]{0} gather(reshape.3, broadcast_in_dim.11), offset_dims={}, collapsed_slice_dims={0}, start_index_map={0}, index_vector_dim=1, slice_sizes={1}
  reshape.5 = f64[128,128,6]{2,1,0} reshape(gather.1)
  slice.6 = f64[128,128,1]{2,1,0} slice(reshape.5), slice={[0:128], [0:128], [0:1]}
  squeeze.6 = f64[128,128]{1,0} reshape(slice.6)
  mul.55 = f64[128,128]{1,0} multiply(mul.54, squeeze.6)
  constant.41 = f64[] constant(2)
  broadcast.18 = f64[128,1]{1,0} broadcast(constant.41), dimensions={}
  div.40 = f64[128,1]{1,0} divide(sub.26, broadcast.18)
  neg.2 = f64[128,1]{1,0} negate(div.40)
  mul.46 = f64[128,1]{1,0} multiply(mul.42, broadcast.18)
  constant.40 = f64[] constant(3)
  broadcast.17 = f64[128,1]{1,0} broadcast(constant.40), dimensions={}
  div.41 = f64[128,1]{1,0} divide(mul.46, broadcast.17)
  add.46 = f64[128,1]{1,0} add(neg.2, div.41)
  div.42 = f64[128,1]{1,0} divide(mul.43, broadcast.20)
  sub.38 = f64[128,1]{1,0} subtract(add.46, div.42)
  constant.39 = f64[] constant(6)
  broadcast.16 = f64[128,1]{1,0} broadcast(constant.39), dimensions={}
  div.43 = f64[128,1]{1,0} divide(mul.44, broadcast.16)
  sub.39 = f64[128,1]{1,0} subtract(sub.38, div.43)
  div.44 = f64[128,1]{1,0} divide(mul.45, broadcast.20)
  add.47 = f64[128,1]{1,0} add(sub.39, div.44)
  mul.56 = f64[128,1]{1,0} broadcast(add.47), dimensions={0,1}
  mul.57 = f64[128]{0} reshape(mul.56)
  mul.58 = f64[128,128]{1,0} broadcast(mul.57), dimensions={0}
  slice.7 = f64[128,128,1]{2,1,0} slice(reshape.5), slice={[0:128], [0:128], [1:2]}
  squeeze.7 = f64[128,128]{1,0} reshape(slice.7)
  mul.59 = f64[128,128]{1,0} multiply(mul.58, squeeze.7)
  add.55 = f64[128,128]{1,0} add(mul.55, mul.59)
  div.45 = f64[128,1]{1,0} divide(sub.26, broadcast.17)
  sub.40 = f64[128,1]{1,0} subtract(broadcast.21, div.45)
  constant.38 = f64[] constant(5)
  broadcast.15 = f64[128,1]{1,0} broadcast(constant.38), dimensions={}
  mul.47 = f64[128,1]{1,0} multiply(mul.42, broadcast.15)
  constant.37 = f64[] constant(4)
  broadcast.14 = f64[128,1]{1,0} broadcast(constant.37), dimensions={}
  div.46 = f64[128,1]{1,0} divide(mul.47, broadcast.14)
  sub.41 = f64[128,1]{1,0} subtract(sub.40, div.46)
  mul.48 = f64[128,1]{1,0} multiply(mul.43, broadcast.15)
  constant.36 = f64[] constant(12)
  broadcast.13 = f64[128,1]{1,0} broadcast(constant.36), dimensions={}
  div.47 = f64[128,1]{1,0} divide(mul.48, broadcast.13)
  add.48 = f64[128,1]{1,0} add(sub.41, div.47)
  div.48 = f64[128,1]{1,0} divide(mul.44, broadcast.14)
  add.49 = f64[128,1]{1,0} add(add.48, div.48)
  div.49 = f64[128,1]{1,0} divide(mul.45, broadcast.13)
  sub.42 = f64[128,1]{1,0} subtract(add.49, div.49)
  mul.60 = f64[128,1]{1,0} broadcast(sub.42), dimensions={0,1}
  mul.61 = f64[128]{0} reshape(mul.60)
  mul.62 = f64[128,128]{1,0} broadcast(mul.61), dimensions={0}
  slice.8 = f64[128,128,1]{2,1,0} slice(reshape.5), slice={[0:128], [0:128], [2:3]}
  squeeze.8 = f64[128,128]{1,0} reshape(slice.8)
  mul.63 = f64[128,128]{1,0} multiply(mul.62, squeeze.8)
  add.56 = f64[128,128]{1,0} add(add.55, mul.63)
  mul.49 = f64[128,1]{1,0} multiply(mul.42, broadcast.18)
  div.50 = f64[128,1]{1,0} divide(mul.49, broadcast.17)
  add.50 = f64[128,1]{1,0} add(sub.26, div.50)
  constant.35 = f64[] constant(7)
  broadcast.12 = f64[128,1]{1,0} broadcast(constant.35), dimensions={}
  mul.50 = f64[128,1]{1,0} multiply(mul.43, broadcast.12)
  div.51 = f64[128,1]{1,0} divide(mul.50, broadcast.13)
  sub.43 = f64[128,1]{1,0} subtract(add.50, div.51)
  div.52 = f64[128,1]{1,0} divide(mul.44, broadcast.16)
  sub.44 = f64[128,1]{1,0} subtract(sub.43, div.52)
  div.53 = f64[128,1]{1,0} divide(mul.45, broadcast.13)
  add.51 = f64[128,1]{1,0} add(sub.44, div.53)
  mul.64 = f64[128,1]{1,0} broadcast(add.51), dimensions={0,1}
  mul.65 = f64[128]{0} reshape(mul.64)
  mul.66 = f64[128,128]{1,0} broadcast(mul.65), dimensions={0}
  slice.9 = f64[128,128,1]{2,1,0} slice(reshape.5), slice={[0:128], [0:128], [3:4]}
  squeeze.9 = f64[128,128]{1,0} reshape(slice.9)
  mul.67 = f64[128,128]{1,0} multiply(mul.66, squeeze.9)
  add.57 = f64[128,128]{1,0} add(add.56, mul.67)
  div.54 = f64[128,1]{1,0} divide(sub.26, broadcast.14)
  neg.3 = f64[128,1]{1,0} negate(div.54)
  div.55 = f64[128,1]{1,0} divide(mul.42, broadcast.20)
  sub.45 = f64[128,1]{1,0} subtract(neg.3, div.55)
  mul.51 = f64[128,1]{1,0} multiply(mul.43, broadcast.12)
  div.56 = f64[128,1]{1,0} divide(mul.51, broadcast.20)
  add.52 = f64[128,1]{1,0} add(sub.45, div.56)
  div.57 = f64[128,1]{1,0} divide(mul.44, broadcast.20)
  add.53 = f64[128,1]{1,0} add(add.52, div.57)
  div.58 = f64[128,1]{1,0} divide(mul.45, broadcast.20)
  sub.46 = f64[128,1]{1,0} subtract(add.53, div.58)
  mul.68 = f64[128,1]{1,0} broadcast(sub.46), dimensions={0,1}
  mul.69 = f64[128]{0} reshape(mul.68)
  mul.70 = f64[128,128]{1,0} broadcast(mul.69), dimensions={0}
  slice.10 = f64[128,128,1]{2,1,0} slice(reshape.5), slice={[0:128], [0:128], [4:5]}
  squeeze.10 = f64[128,128]{1,0} reshape(slice.10)
  mul.71 = f64[128,128]{1,0} multiply(mul.70, squeeze.10)
  add.58 = f64[128,128]{1,0} add(add.57, mul.71)
  constant.34 = f64[] constant(30)
  div.31 = f64[128,1]{1,0} broadcast(constant.34), dimensions={}
  div.59 = f64[128,1]{1,0} divide(sub.26, div.31)
  div.60 = f64[128,1]{1,0} divide(mul.43, broadcast.20)
  sub.47 = f64[128,1]{1,0} subtract(div.59, div.60)
  div.61 = f64[128,1]{1,0} divide(mul.45, broadcast.19)
  add.54 = f64[128,1]{1,0} add(sub.47, div.61)
  mul.72 = f64[128,1]{1,0} broadcast(add.54), dimensions={0,1}
  mul.73 = f64[128]{0} reshape(mul.72)
  mul.74 = f64[128,128]{1,0} broadcast(mul.73), dimensions={0}
  slice.11 = f64[128,128,1]{2,1,0} slice(reshape.5), slice={[0:128], [0:128], [5:6]}
  squeeze.11 = f64[128,128]{1,0} reshape(slice.11)
  mul.75 = f64[128,128]{1,0} multiply(mul.74, squeeze.11)
  ROOT add.59 = f64[128,128]{1,0} add(add.58, mul.75)
}

region_1.4 {
  reduce_sum.3 = f64[] parameter(0)
  reduce_sum.4 = f64[] parameter(1)
  ROOT reduce_sum.5 = f64[] add(reduce_sum.3, reduce_sum.4)
}

fft.5 {
  Arg_0.9 = f64[128]{0} parameter(0)
  ROOT fft.1 = c128[65]{0} fft(Arg_0.9), fft_type=RFFT, fft_length={128}
}

fft_41.6 {
  Arg_0.11 = c128[65]{0} parameter(0)
  ROOT fft.3 = f64[128]{0} fft(Arg_0.11), fft_type=IRFFT, fft_length={128}
}

solve_poisson.7 {
  Arg_0.12 = f64[128,128]{1,0} parameter(0)
  constant.56 = f64[] constant(0)
  reduce_sum.7 = f64[128]{0} reduce(Arg_0.12, constant.56), dimensions={1}, to_apply=region_1.4
  Arg_2.6 = f64[] parameter(2)
  mul.83 = f64[128]{0} broadcast(Arg_2.6), dimensions={}
  mul.84 = f64[128]{0} multiply(reduce_sum.7, mul.83)
  constant.55 = f64[] constant(1)
  sub.50 = f64[128]{0} broadcast(constant.55), dimensions={}
  sub.51 = f64[128]{0} subtract(mul.84, sub.50)
  jit_fft_.3 = c128[65]{0} call(sub.51), to_apply=fft.5
  constant.54 = c128[] constant((-0, -1))
  mul.82 = c128[65]{0} broadcast(constant.54), dimensions={}
  mul.85 = c128[65]{0} multiply(jit_fft_.3, mul.82)
  Arg_1.8 = f64[65]{0} parameter(1)
  convert_element_type.10 = c128[65]{0} convert(Arg_1.8)
  mul.86 = c128[65]{0} multiply(mul.85, convert_element_type.10)
  jit_fft_.4 = f64[128]{0} call(mul.86), to_apply=fft_41.6
  integer_pow.1 = f64[65]{0} multiply(Arg_1.8, Arg_1.8)
  convert_element_type.11 = c128[65]{0} convert(integer_pow.1)
  mul.87 = c128[65]{0} multiply(jit_fft_.3, convert_element_type.11)
  jit_fft_.5 = f64[128]{0} call(mul.87), to_apply=fft_41.6
  ROOT tuple.1 = (f64[128]{0}, f64[128]{0}, f64[128]{0}) tuple(jit_fft_.4, sub.51, jit_fft_.5)
}

clip.8 {
  Arg_2.9 = s64[] parameter(2)
  convert_element_type.16 = s32[] convert(Arg_2.9)
  min.2 = s32[128,128,6]{2,1,0} broadcast(convert_element_type.16), dimensions={}
  Arg_1.11 = s64[] parameter(1)
  convert_element_type.15 = s32[] convert(Arg_1.11)
  max.2 = s32[128,128,6]{2,1,0} broadcast(convert_element_type.15), dimensions={}
  Arg_0.15 = s32[128,128,6]{2,1,0} parameter(0)
  max.3 = s32[128,128,6]{2,1,0} maximum(max.2, Arg_0.15)
  ROOT min.3 = s32[128,128,6]{2,1,0} minimum(min.2, max.3)
}

_where_44.9 {
  Arg_0.17 = pred[128,128,6]{2,1,0} parameter(0)
  Arg_1.13 = f64[128,128,6]{2,1,0} parameter(1)
  Arg_2.11 = f64[] parameter(2)
  broadcast_in_dim.19 = f64[128,128,6]{2,1,0} broadcast(Arg_2.11), dimensions={}
  ROOT select_n.8 = f64[128,128,6]{2,1,0} select(Arg_0.17, Arg_1.13, broadcast_in_dim.19)
}

advect_1d_vectorized_43.10 {
  constant.95 = f64[] constant(1)
  broadcast.41 = f64[128,1]{1,0} broadcast(constant.95), dimensions={}
  Arg_1.14 = f64[128]{0} parameter(1)
  broadcast_in_dim.20 = f64[128,1]{1,0} reshape(Arg_1.14)
  Arg_2.12 = f64[] parameter(2)
  mul.127 = f64[128,1]{1,0} broadcast(Arg_2.12), dimensions={}
  mul.128 = f64[128,1]{1,0} multiply(broadcast_in_dim.20, mul.127)
  Arg_3.4 = f64[] parameter(3)
  div.95 = f64[128,1]{1,0} broadcast(Arg_3.4), dimensions={}
  div.96 = f64[128,1]{1,0} divide(mul.128, div.95)
  floor.3 = f64[128,1]{1,0} floor(div.96)
  sub.77 = f64[128,1]{1,0} subtract(div.96, floor.3)
  sub.78 = f64[128,1]{1,0} subtract(broadcast.41, sub.77)
  constant.88 = f64[] constant(20)
  div.94 = f64[128,1]{1,0} broadcast(constant.88), dimensions={}
  div.97 = f64[128,1]{1,0} divide(sub.78, div.94)
  mul.130 = f64[128,1]{1,0} multiply(sub.78, sub.78)
  constant.87 = f64[] constant(24)
  broadcast.40 = f64[128,1]{1,0} broadcast(constant.87), dimensions={}
  div.98 = f64[128,1]{1,0} divide(mul.130, broadcast.40)
  sub.87 = f64[128,1]{1,0} subtract(div.97, div.98)
  mul.131 = f64[128,1]{1,0} multiply(mul.130, sub.78)
  div.99 = f64[128,1]{1,0} divide(mul.131, broadcast.40)
  sub.88 = f64[128,1]{1,0} subtract(sub.87, div.99)
  mul.132 = f64[128,1]{1,0} multiply(mul.131, sub.78)
  div.100 = f64[128,1]{1,0} divide(mul.132, broadcast.40)
  add.101 = f64[128,1]{1,0} add(sub.88, div.100)
  mul.133 = f64[128,1]{1,0} multiply(mul.132, sub.78)
  constant.86 = f64[] constant(120)
  broadcast.39 = f64[128,1]{1,0} broadcast(constant.86), dimensions={}
  div.101 = f64[128,1]{1,0} divide(mul.133, broadcast.39)
  sub.89 = f64[128,1]{1,0} subtract(add.101, div.101)
  mul.140 = f64[128,1]{1,0} broadcast(sub.89), dimensions={0,1}
  mul.141 = f64[128]{0} reshape(mul.140)
  mul.142 = f64[128,128]{1,0} broadcast(mul.141), dimensions={0}
  iota.6 = s32[128]{0} iota(), iota_dimension=0
  broadcast_in_dim.21 = s32[1,128]{1,0} reshape(iota.6)
  sub.79 = s32[1,128]{1,0} broadcast(broadcast_in_dim.21), dimensions={0,1}
  sub.80 = s32[128]{0} reshape(sub.79)
  sub.81 = s32[128,128]{1,0} broadcast(sub.80), dimensions={1}
  convert_element_type.19 = s32[128,1]{1,0} convert(floor.3)
  sub.82 = s32[128,1]{1,0} broadcast(convert_element_type.19), dimensions={0,1}
  sub.83 = s32[128]{0} reshape(sub.82)
  sub.84 = s32[128,128]{1,0} broadcast(sub.83), dimensions={0}
  sub.85 = s32[128,128]{1,0} subtract(sub.81, sub.84)
  constant.94 = s32[] constant(1)
  sub.76 = s32[128,128]{1,0} broadcast(constant.94), dimensions={}
  sub.86 = s32[128,128]{1,0} subtract(sub.85, sub.76)
  broadcast_in_dim.22 = s32[128,128,1]{2,1,0} reshape(sub.86)
  add.89 = s32[128,128,1]{2,1,0} broadcast(broadcast_in_dim.22), dimensions={0,1,2}
  add.90 = s32[128,128]{1,0} reshape(add.89)
  add.91 = s32[128,128,6]{2,1,0} broadcast(add.90), dimensions={0,1}
  Arg_4.4 = s32[6]{0} parameter(4)
  broadcast_in_dim.23 = s32[1,1,6]{2,1,0} reshape(Arg_4.4)
  add.92 = s32[1,1,6]{2,1,0} broadcast(broadcast_in_dim.23), dimensions={0,1,2}
  add.93 = s32[6]{0} reshape(add.92)
  add.94 = s32[128,128,6]{2,1,0} broadcast(add.93), dimensions={2}
  add.95 = s32[128,128,6]{2,1,0} add(add.91, add.94)
  constant.93 = s32[] constant(0)
  ge.2 = s32[128,128,6]{2,1,0} broadcast(constant.93), dimensions={}
  ge.3 = pred[128,128,6]{2,1,0} compare(add.95, ge.2), direction=GE
  constant.92 = s32[] constant(128)
  lt.13 = s32[128,128,6]{2,1,0} broadcast(constant.92), dimensions={}
  lt.14 = pred[128,128,6]{2,1,0} compare(add.95, lt.13), direction=LT
  and.3 = pred[128,128,6]{2,1,0} and(ge.3, lt.14)
  Arg_0.18 = f64[128,128]{1,0} parameter(0)
  reshape.9 = f64[16384]{0} reshape(Arg_0.18)
  iota.7 = s64[128]{0} iota(), iota_dimension=0
  broadcast_in_dim.24 = s64[128,1,1]{2,1,0} reshape(iota.7)
  constant.91 = s64[] constant(128)
  mul.126 = s64[128,1,1]{2,1,0} broadcast(constant.91), dimensions={}
  mul.129 = s64[128,1,1]{2,1,0} multiply(broadcast_in_dim.24, mul.126)
  add.96 = s64[128,1,1]{2,1,0} broadcast(mul.129), dimensions={0,1,2}
  add.97 = s64[128]{0} reshape(add.96)
  add.98 = s64[128,128,6]{2,1,0} broadcast(add.97), dimensions={0}
  constant.98 = s64[] constant(0)
  constant.97 = s64[] constant(127)
  jit_clip_.1 = s32[128,128,6]{2,1,0} call(add.95, constant.98, constant.97), to_apply=clip.8
  convert_element_type.20 = s64[128,128,6]{2,1,0} convert(jit_clip_.1)
  add.99 = s64[128,128,6]{2,1,0} add(add.98, convert_element_type.20)
  reshape.10 = s64[98304]{0} reshape(add.99)
  constant.90 = s64[] constant(0)
  lt.12 = s64[98304]{0} broadcast(constant.90), dimensions={}
  lt.15 = pred[98304]{0} compare(reshape.10, lt.12), direction=LT
  constant.89 = s64[] constant(16384)
  add.88 = s64[98304]{0} broadcast(constant.89), dimensions={}
  add.100 = s64[98304]{0} add(reshape.10, add.88)
  select_n.9 = s64[98304]{0} select(lt.15, add.100, reshape.10)
  convert_element_type.21 = s32[98304]{0} convert(select_n.9)
  broadcast_in_dim.25 = s32[98304,1]{1,0} reshape(convert_element_type.21)
  gather.3 = f64[98304]{0} gather(reshape.9, broadcast_in_dim.25), offset_dims={}, collapsed_slice_dims={0}, start_index_map={0}, index_vector_dim=1, slice_sizes={1}
  reshape.11 = f64[128,128,6]{2,1,0} reshape(gather.3)
  constant.96 = f64[] constant(0)
  jit__where_.3 = f64[128,128,6]{2,1,0} call(and.3, reshape.11, constant.96), to_apply=_where_44.9
  slice.18 = f64[128,128,1]{2,1,0} slice(jit__where_.3), slice={[0:128], [0:128], [0:1]}
  squeeze.18 = f64[128,128]{1,0} reshape(slice.18)
  mul.143 = f64[128,128]{1,0} multiply(mul.142, squeeze.18)
  constant.85 = f64[] constant(2)
  broadcast.38 = f64[128,1]{1,0} broadcast(constant.85), dimensions={}
  div.102 = f64[128,1]{1,0} divide(sub.78, broadcast.38)
  neg.6 = f64[128,1]{1,0} negate(div.102)
  mul.134 = f64[128,1]{1,0} multiply(mul.130, broadcast.38)
  constant.84 = f64[] constant(3)
  broadcast.37 = f64[128,1]{1,0} broadcast(constant.84), dimensions={}
  div.103 = f64[128,1]{1,0} divide(mul.134, broadcast.37)
  add.102 = f64[128,1]{1,0} add(neg.6, div.103)
  div.104 = f64[128,1]{1,0} divide(mul.131, broadcast.40)
  sub.90 = f64[128,1]{1,0} subtract(add.102, div.104)
  constant.83 = f64[] constant(6)
  broadcast.36 = f64[128,1]{1,0} broadcast(constant.83), dimensions={}
  div.105 = f64[128,1]{1,0} divide(mul.132, broadcast.36)
  sub.91 = f64[128,1]{1,0} subtract(sub.90, div.105)
  div.106 = f64[128,1]{1,0} divide(mul.133, broadcast.40)
  add.103 = f64[128,1]{1,0} add(sub.91, div.106)
  mul.144 = f64[128,1]{1,0} broadcast(add.103), dimensions={0,1}
  mul.145 = f64[128]{0} reshape(mul.144)
  mul.146 = f64[128,128]{1,0} broadcast(mul.145), dimensions={0}
  slice.19 = f64[128,128,1]{2,1,0} slice(jit__where_.3), slice={[0:128], [0:128], [1:2]}
  squeeze.19 = f64[128,128]{1,0} reshape(slice.19)
  mul.147 = f64[128,128]{1,0} multiply(mul.146, squeeze.19)
  add.111 = f64[128,128]{1,0} add(mul.143, mul.147)
  div.107 = f64[128,1]{1,0} divide(sub.78, broadcast.37)
  sub.92 = f64[128,1]{1,0} subtract(broadcast.41, div.107)
  constant.82 = f64[] constant(5)
  broadcast.35 = f64[128,1]{1,0} broadcast(constant.82), dimensions={}
  mul.135 = f64[128,1]{1,0} multiply(mul.130, broadcast.35)
  constant.81 = f64[] constant(4)
  broadcast.34 = f64[128,1]{1,0} broadcast(constant.81), dimensions={}
  div.108 = f64[128,1]{1,0} divide(mul.135, broadcast.34)
  sub.93 = f64[128,1]{1,0} subtract(sub.92, div.108)
  mul.136 = f64[128,1]{1,0} multiply(mul.131, broadcast.35)
  constant.80 = f64[] constant(12)
  broadcast.33 = f64[128,1]{1,0} broadcast(constant.80), dimensions={}
  div.109 = f64[128,1]{1,0} divide(mul.136, broadcast.33)
  add.104 = f64[128,1]{1,0} add(sub.93, div.109)
  div.110 = f64[128,1]{1,0} divide(mul.132, broadcast.34)
  add.105 = f64[128,1]{1,0} add(add.104, div.110)
  div.111 = f64[128,1]{1,0} divide(mul.133, broadcast.33)
  sub.94 = f64[128,1]{1,0} subtract(add.105, div.111)
  mul.148 = f64[128,1]{1,0} broadcast(sub.94), dimensions={0,1}
  mul.149 = f64[128]{0} reshape(mul.148)
  mul.150 = f64[128,128]{1,0} broadcast(mul.149), dimensions={0}
  slice.20 = f64[128,128,1]{2,1,0} slice(jit__where_.3), slice={[0:128], [0:128], [2:3]}
  squeeze.20 = f64[128,128]{1,0} reshape(slice.20)
  mul.151 = f64[128,128]{1,0} multiply(mul.150, squeeze.20)
  add.112 = f64[128,128]{1,0} add(add.111, mul.151)
  mul.137 = f64[128,1]{1,0} multiply(mul.130, broadcast.38)
  div.112 = f64[128,1]{1,0} divide(mul.137, broadcast.37)
  add.106 = f64[128,1]{1,0} add(sub.78, div.112)
  constant.79 = f64[] constant(7)
  broadcast.32 = f64[128,1]{1,0} broadcast(constant.79), dimensions={}
  mul.138 = f64[128,1]{1,0} multiply(mul.131, broadcast.32)
  div.113 = f64[128,1]{1,0} divide(mul.138, broadcast.33)
  sub.95 = f64[128,1]{1,0} subtract(add.106, div.113)
  div.114 = f64[128,1]{1,0} divide(mul.132, broadcast.36)
  sub.96 = f64[128,1]{1,0} subtract(sub.95, div.114)
  div.115 = f64[128,1]{1,0} divide(mul.133, broadcast.33)
  add.107 = f64[128,1]{1,0} add(sub.96, div.115)
  mul.152 = f64[128,1]{1,0} broadcast(add.107), dimensions={0,1}
  mul.153 = f64[128]{0} reshape(mul.152)
  mul.154 = f64[128,128]{1,0} broadcast(mul.153), dimensions={0}
  slice.21 = f64[128,128,1]{2,1,0} slice(jit__where_.3), slice={[0:128], [0:128], [3:4]}
  squeeze.21 = f64[128,128]{1,0} reshape(slice.21)
  mul.155 = f64[128,128]{1,0} multiply(mul.154, squeeze.21)
  add.113 = f64[128,128]{1,0} add(add.112, mul.155)
  div.116 = f64[128,1]{1,0} divide(sub.78, broadcast.34)
  neg.7 = f64[128,1]{1,0} negate(div.116)
  div.117 = f64[128,1]{1,0} divide(mul.130, broadcast.40)
  sub.97 = f64[128,1]{1,0} subtract(neg.7, div.117)
  mul.139 = f64[128,1]{1,0} multiply(mul.131, broadcast.32)
  div.118 = f64[128,1]{1,0} divide(mul.139, broadcast.40)
  add.108 = f64[128,1]{1,0} add(sub.97, div.118)
  div.119 = f64[128,1]{1,0} divide(mul.132, broadcast.40)
  add.109 = f64[128,1]{1,0} add(add.108, div.119)
  div.120 = f64[128,1]{1,0} divide(mul.133, broadcast.40)
  sub.98 = f64[128,1]{1,0} subtract(add.109, div.120)
  mul.156 = f64[128,1]{1,0} broadcast(sub.98), dimensions={0,1}
  mul.157 = f64[128]{0} reshape(mul.156)
  mul.158 = f64[128,128]{1,0} broadcast(mul.157), dimensions={0}
  slice.22 = f64[128,128,1]{2,1,0} slice(jit__where_.3), slice={[0:128], [0:128], [4:5]}
  squeeze.22 = f64[128,128]{1,0} reshape(slice.22)
  mul.159 = f64[128,128]{1,0} multiply(mul.158, squeeze.22)
  add.114 = f64[128,128]{1,0} add(add.113, mul.159)
  constant.78 = f64[] constant(30)
  div.93 = f64[128,1]{1,0} broadcast(constant.78), dimensions={}
  div.121 = f64[128,1]{1,0} divide(sub.78, div.93)
  div.122 = f64[128,1]{1,0} divide(mul.131, broadcast.40)
  sub.99 = f64[128,1]{1,0} subtract(div.121, div.122)
  div.123 = f64[128,1]{1,0} divide(mul.133, broadcast.39)
  add.110 = f64[128,1]{1,0} add(sub.99, div.123)
  mul.160 = f64[128,1]{1,0} broadcast(add.110), dimensions={0,1}
  mul.161 = f64[128]{0} reshape(mul.160)
  mul.162 = f64[128,128]{1,0} broadcast(mul.161), dimensions={0}
  slice.23 = f64[128,128,1]{2,1,0} slice(jit__where_.3), slice={[0:128], [0:128], [5:6]}
  squeeze.23 = f64[128,128]{1,0} reshape(slice.23)
  mul.163 = f64[128,128]{1,0} multiply(mul.162, squeeze.23)
  ROOT add.115 = f64[128,128]{1,0} add(add.114, mul.163)
}

closed_call.11 {
  Arg_4.5 = f64[128]{0} parameter(4)
  Arg_5.1 = f64[128]{0} parameter(5)
  Arg_3.5 = f64[128,128]{1,0} parameter(3)
  transpose.4 = f64[128,128]{0,1} transpose(Arg_3.5), dimensions={1,0}
  Arg_0.19 = f64[128]{0} parameter(0)
  constant.102 = f64[] constant(0.025)
  constant.101 = f64[] constant(0.098174770424681035)
  Arg_1.15 = s32[6]{0} parameter(1)
  jit_advect_1d_vectorized_.3 = f64[128,128]{1,0} call(transpose.4, Arg_0.19, constant.102, constant.101, Arg_1.15), to_apply=advect_1d_vectorized.3
  transpose.5 = f64[128,128]{0,1} transpose(jit_advect_1d_vectorized_.3), dimensions={1,0}
  Arg_2.13 = f64[65]{0} parameter(2)
  constant.100 = f64[] constant(0.07874015748031496)
  jit_solve_poisson_.4 = (f64[128]{0}, f64[128]{0}, f64[128]{0}) call(transpose.5, Arg_2.13, constant.100), to_apply=solve_poisson.7
  jit_solve_poisson_.5 = f64[128]{0} get-tuple-element(jit_solve_poisson_.4), index=0
  constant.99 = f64[] constant(0.05)
  jit_advect_1d_vectorized_.4 = f64[128,128]{1,0} call(transpose.5, jit_solve_poisson_.5, constant.99, constant.100, Arg_1.15), to_apply=advect_1d_vectorized_43.10
  transpose.6 = f64[128,128]{0,1} transpose(jit_advect_1d_vectorized_.4), dimensions={1,0}
  jit_advect_1d_vectorized_.5 = f64[128,128]{1,0} call(transpose.6, Arg_0.19, constant.102, constant.101, Arg_1.15), to_apply=advect_1d_vectorized.3
  transpose.7 = f64[128,128]{0,1} transpose(jit_advect_1d_vectorized_.5), dimensions={1,0}
  jit_solve_poisson_.6 = f64[128]{0} get-tuple-element(jit_solve_poisson_.4), index=1
  jit_solve_poisson_.7 = f64[128]{0} get-tuple-element(jit_solve_poisson_.4), index=2
  ROOT tuple.3 = (f64[128,128]{0,1}, f64[128]{0}, f64[128]{0}) tuple(transpose.7, jit_solve_poisson_.6, jit_solve_poisson_.7)
}

region_0.12 {
  arg_tuple.1 = (s64[], f64[128,128]{1,0}, f64[128]{0}, f64[128]{0}) parameter(0)
  get-tuple-element.4 = s64[] get-tuple-element(arg_tuple.1), index=0
  constant.103 = s64[] constant(1)
  add.117 = s64[] add(get-tuple-element.4, constant.103)
  constant.106 = f64[128]{0} constant({...})
  constant.105 = s32[6]{0} constant({-2, -1, 0, 1, 2, 3})
  constant.104 = f64[65]{0} constant({...})
  get-tuple-element.5 = f64[128,128]{1,0} get-tuple-element(arg_tuple.1), index=1
  get-tuple-element.6 = f64[128]{0} get-tuple-element(arg_tuple.1), index=2
  get-tuple-element.7 = f64[128]{0} get-tuple-element(arg_tuple.1), index=3
  closed_call.4 = (f64[128,128]{0,1}, f64[128]{0}, f64[128]{0}) call(constant.106, constant.105, constant.104, get-tuple-element.5, get-tuple-element.6, get-tuple-element.7), to_apply=closed_call.11
  closed_call.5 = f64[128,128]{0,1} get-tuple-element(closed_call.4), index=0
  closed_call.6 = f64[128]{0} get-tuple-element(closed_call.4), index=1
  closed_call.7 = f64[128]{0} get-tuple-element(closed_call.4), index=2
  ROOT tuple.5 = (s64[], f64[128,128]{0,1}, f64[128]{0}, f64[128]{0}) tuple(add.117, closed_call.5, closed_call.6, closed_call.7)
}

region_2.13 {
  arg_tuple.3 = (s64[], f64[128,128]{1,0}, f64[128]{0}, f64[128]{0}) parameter(0)
  get-tuple-element.13 = f64[128,128]{1,0} get-tuple-element(arg_tuple.3), index=1
  get-tuple-element.14 = f64[128]{0} get-tuple-element(arg_tuple.3), index=2
  get-tuple-element.15 = f64[128]{0} get-tuple-element(arg_tuple.3), index=3
  get-tuple-element.12 = s64[] get-tuple-element(arg_tuple.3), index=0
  constant.108 = s64[] constant(1000)
  ROOT lt.17 = pred[] compare(get-tuple-element.12, constant.108), direction=LT
}

ENTRY main.14 {
  constant.111 = s64[] constant(0)
  start_state_2__0_.1 = f64[128,128]{1,0} parameter(6)
  start_state_1__0_.1 = f64[128]{0} parameter(4)
  start_state_1__1_.1 = f64[128]{0} parameter(5)
  while.6 = (s64[], f64[128,128]{1,0}, f64[128]{0}, f64[128]{0}) tuple(constant.111, start_state_2__0_.1, start_state_1__0_.1, start_state_1__1_.1)
  while.7 = (s64[], f64[128,128]{1,0}, f64[128]{0}, f64[128]{0}) while(while.6), condition=region_2.13, body=region_0.12
  while.8 = s64[] get-tuple-element(while.7), index=0
  start_state_0__0_.1 = f64[128]{0} parameter(0)
  start_state_0__1_.1 = f64[128]{0} parameter(1)
  start_state_0__2_.1 = f64[65]{0} parameter(2)
  start_state_0__3_.1 = s32[6]{0} parameter(3)
  while.10 = f64[128]{0} get-tuple-element(while.7), index=2
  while.11 = f64[128]{0} get-tuple-element(while.7), index=3
  while.9 = f64[128,128]{1,0} get-tuple-element(while.7), index=1
  start_state_2__1_.1 = f64[128]{0} parameter(7)
  start_state_3_.1 = f64[] parameter(8)
  constant.109 = f64[] constant(50)
  add.120 = f64[] add(start_state_3_.1, constant.109)
  start_state_4_.1 = s64[] parameter(9)
  constant.110 = s64[] constant(1000)
  add.121 = s64[] add(start_state_4_.1, constant.110)
  ROOT tuple.7 = (f64[128]{0}, f64[128]{0}, f64[65]{0}, s32[6]{0}, f64[128]{0}, /*index=5*/f64[128]{0}, f64[128,128]{1,0}, f64[128]{0}, f64[], s64[]) tuple(start_state_0__0_.1, start_state_0__1_.1, start_state_0__2_.1, start_state_0__3_.1, while.10, while.11, while.9, start_state_2__1_.1, add.120, add.121)
}

