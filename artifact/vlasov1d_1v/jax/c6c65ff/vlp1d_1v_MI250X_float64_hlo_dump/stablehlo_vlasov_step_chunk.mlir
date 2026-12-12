module @jit_run_chunk attributes {mhlo.num_partitions = 1 : i32, mhlo.num_replicas = 1 : i32} {
  func.func public @main(%arg0: tensor<128xf64>, %arg1: tensor<128xf64>, %arg2: tensor<65xf64>, %arg3: tensor<6xi32>, %arg4: tensor<128xf64>, %arg5: tensor<128xf64>, %arg6: tensor<128x128xf64>, %arg7: tensor<128xf64>, %arg8: tensor<f64>, %arg9: tensor<i64>) -> (tensor<128xf64> {jax.result_info = "result[0][0]"}, tensor<128xf64> {jax.result_info = "result[0][1]"}, tensor<65xf64> {jax.result_info = "result[0][2]"}, tensor<6xi32> {jax.result_info = "result[0][3]"}, tensor<128xf64> {jax.result_info = "result[1][0]"}, tensor<128xf64> {jax.result_info = "result[1][1]"}, tensor<128x128xf64> {jax.result_info = "result[2][0]"}, tensor<128xf64> {jax.result_info = "result[2][1]"}, tensor<f64> {jax.result_info = "result[3]"}, tensor<i64> {jax.result_info = "result[4]"}) {
    %cst = stablehlo.constant dense<"0x00000000000014C0ECF57ABD5EAF13C0D8EBF57ABD5E13C0C4E170381C0E13C0B0D7EBF57ABD12C09BCD66B3D96C12C087C3E170381C12C072B95C2E97CB11C05EAFD7EBF57A11C04AA552A9542A11C0369BCD66B3D910C022914824128910C00E87C3E1703810C0F4F97C3E9FCF0FC0CCE572B95C2E0FC0A4D168341A8D0EC07CBD5EAFD7EB0DC053A9542A954A0DC02B954AA552A90CC00381402010080CC0DB6C369BCD660BC0B3582C168BC50AC08844229148240AC06030180C068309C0381C0E87C3E108C010080402814008C0E8F3F97C3E9F07C0BFDFEFF7FBFD06C096CBE572B95C06C06EB7DBED76BB05C046A3D168341A05C01E8FC7E3F17804C0F67ABD5EAFD703C0CE66B3D96C3603C0A652A9542A9502C07E3E9FCFE7F301C0562A954AA55201C02D168BC562B100C004028140201000C0B8DBED76BBDDFEBF68B3D96C369BFDBF178BC562B158FCBFC762B1582C16FBBF733A9D4EA7D3F9BF221289442291F8BFD2E9743A9D4EF7BF82C16030180CF6BF31994C2693C9F4BFE170381C0E87F3BF914824128944F2BF402010080402F1BFE0EFF7FBFD7EEFBF409FCFE7F3F9ECBFA04EA7D3E974EABFFCFD7EBFDFEFE7BF58AD56ABD56AE5BFB85C2E97CBE5E2BF180C0683C160E0BFF076BBDD6EB7DBBFA8D56AB55AADD6BF68341A8D46A3D1BF402693C96432C9BF80C7E3F1783CBEBF008542A15028A4BF008542A15028A43F80C7E3F1783CBE3F402693C96432C93F60341A8D46A3D13FA8D56AB55AADD63FF076BBDD6EB7DB3F180C0683C160E03FB85C2E97CBE5E23F58AD56ABD56AE53FF8FD7EBFDFEFE73F9C4EA7D3E974EA3F3C9FCFE7F3F9EC3FE0EFF7FBFD7EEF3F412010080402F13F914824128944F23FE170381C0E87F33F31994C2693C9F43F83C16030180CF63FD3E9743A9D4EF73F231289442291F83F733A9D4EA7D3F93FC662B1582C16FB3F168BC562B158FC3F68B3D96C369BFD3FB8DBED76BBDDFE3F04028140201000402C168BC562B10040542A954AA55201407D3E9FCFE7F30140A652A9542A950240CE66B3D96C360340F67ABD5EAFD703401E8FC7E3F178044046A3D168341A05406EB7DBED76BB054096CBE572B95C0640BFDFEFF7FBFD0640E8F3F97C3E9F07401008040281400840381C0E87C3E108406030180C068309408844229148240A40B0582C168BC50A40D86C369BCD660B400281402010080C402C954AA552A90C4054A9542A954A0D407CBD5EAFD7EB0D40A4D168341A8D0E40CCE572B95C2E0F40F4F97C3E9FCF0F400E87C3E1703810402291482412891040369BCD66B3D910404AA552A9542A11405EAFD7EBF57A114072B95C2E97CB114086C3E170381C12409BCD66B3D96C1240AFD7EBF57ABD1240C4E170381C0E1340D8EBF57ABD5E1340ECF57ABD5EAF13400000000000001440"> : tensor<128xf64>
    %c = stablehlo.constant dense<[-2, -1, 0, 1, 2, 3]> : tensor<6xi32>
    %cst_0 = stablehlo.constant dense<[0.000000e+00, 2.000000e+00, 1.000000e+00, 0.66666666666666663, 5.000000e-01, 4.000000e-01, 0.33333333333333331, 0.2857142857142857, 2.500000e-01, 0.22222222222222221, 2.000000e-01, 0.18181818181818182, 0.16666666666666666, 0.15384615384615385, 0.14285714285714285, 0.13333333333333333, 1.250000e-01, 0.11764705882352941, 0.1111111111111111, 0.10526315789473684, 1.000000e-01, 0.095238095238095233, 0.090909090909090911, 0.086956521739130432, 0.083333333333333329, 8.000000e-02, 0.076923076923076927, 0.074074074074074084, 0.071428571428571425, 0.068965517241379296, 0.066666666666666666, 0.064516129032258063, 6.250000e-02, 0.060606060606060608, 0.058823529411764705, 0.057142857142857141, 0.055555555555555552, 0.054054054054054057, 0.052631578947368418, 0.05128205128205128, 5.000000e-02, 0.04878048780487805, 0.047619047619047616, 0.046511627906976744, 0.045454545454545456, 0.044444444444444446, 0.043478260869565216, 0.042553191489361701, 0.041666666666666664, 0.040816326530612242, 4.000000e-02, 0.039215686274509803, 0.038461538461538464, 0.037735849056603779, 0.037037037037037042, 0.036363636363636369, 0.035714285714285712, 0.035087719298245612, 0.034482758620689648, 0.033898305084745756, 0.033333333333333333, 0.032786885245901641, 0.032258064516129031, 0.031746031746031744, 3.125000e-02]> : tensor<65xf64>
    %c_1 = stablehlo.constant dense<0> : tensor<i64>
    %0:7 = stablehlo.while(%iterArg = %cst, %iterArg_4 = %c, %iterArg_5 = %cst_0, %iterArg_6 = %c_1, %iterArg_7 = %arg6, %iterArg_8 = %arg4, %iterArg_9 = %arg5) : tensor<128xf64>, tensor<6xi32>, tensor<65xf64>, tensor<i64>, tensor<128x128xf64>, tensor<128xf64>, tensor<128xf64>
    cond {
      %c_10 = stablehlo.constant dense<1000> : tensor<i64>
      %3 = stablehlo.compare  LT, %iterArg_6, %c_10,  SIGNED : (tensor<i64>, tensor<i64>) -> tensor<i1>
      stablehlo.return %3 : tensor<i1>
    } do {
      %3:3 = func.call @closed_call(%iterArg, %iterArg_4, %iterArg_5, %iterArg_7, %iterArg_8, %iterArg_9) : (tensor<128xf64>, tensor<6xi32>, tensor<65xf64>, tensor<128x128xf64>, tensor<128xf64>, tensor<128xf64>) -> (tensor<128x128xf64>, tensor<128xf64>, tensor<128xf64>)
      %c_10 = stablehlo.constant dense<1> : tensor<i64>
      %4 = stablehlo.add %iterArg_6, %c_10 : tensor<i64>
      stablehlo.return %iterArg, %iterArg_4, %iterArg_5, %4, %3#0, %3#1, %3#2 : tensor<128xf64>, tensor<6xi32>, tensor<65xf64>, tensor<i64>, tensor<128x128xf64>, tensor<128xf64>, tensor<128xf64>
    }
    %cst_2 = stablehlo.constant dense<5.000000e+01> : tensor<f64>
    %1 = stablehlo.add %arg8, %cst_2 : tensor<f64>
    %c_3 = stablehlo.constant dense<1000> : tensor<i64>
    %2 = stablehlo.add %arg9, %c_3 : tensor<i64>
    return %arg0, %arg1, %arg2, %arg3, %0#5, %0#6, %0#4, %arg7, %1, %2 : tensor<128xf64>, tensor<128xf64>, tensor<65xf64>, tensor<6xi32>, tensor<128xf64>, tensor<128xf64>, tensor<128x128xf64>, tensor<128xf64>, tensor<f64>, tensor<i64>
  }
  func.func private @closed_call(%arg0: tensor<128xf64>, %arg1: tensor<6xi32>, %arg2: tensor<65xf64>, %arg3: tensor<128x128xf64>, %arg4: tensor<128xf64>, %arg5: tensor<128xf64>) -> (tensor<128x128xf64>, tensor<128xf64>, tensor<128xf64>) {
    %0 = stablehlo.transpose %arg3, dims = [1, 0] : (tensor<128x128xf64>) -> tensor<128x128xf64>
    %cst = stablehlo.constant dense<2.500000e-02> : tensor<f64>
    %cst_0 = stablehlo.constant dense<0.098174770424681035> : tensor<f64>
    %1 = call @advect_1d_vectorized(%0, %arg0, %cst, %cst_0, %arg1) : (tensor<128x128xf64>, tensor<128xf64>, tensor<f64>, tensor<f64>, tensor<6xi32>) -> tensor<128x128xf64>
    %2 = stablehlo.transpose %1, dims = [1, 0] : (tensor<128x128xf64>) -> tensor<128x128xf64>
    %cst_1 = stablehlo.constant dense<0.078740157480314959> : tensor<f64>
    %3:3 = call @solve_poisson(%2, %arg2, %cst_1) : (tensor<128x128xf64>, tensor<65xf64>, tensor<f64>) -> (tensor<128xf64>, tensor<128xf64>, tensor<128xf64>)
    %cst_2 = stablehlo.constant dense<5.000000e-02> : tensor<f64>
    %cst_3 = stablehlo.constant dense<0.078740157480314959> : tensor<f64>
    %4 = call @advect_1d_vectorized_43(%2, %3#0, %cst_2, %cst_3, %arg1) : (tensor<128x128xf64>, tensor<128xf64>, tensor<f64>, tensor<f64>, tensor<6xi32>) -> tensor<128x128xf64>
    %5 = stablehlo.transpose %4, dims = [1, 0] : (tensor<128x128xf64>) -> tensor<128x128xf64>
    %cst_4 = stablehlo.constant dense<2.500000e-02> : tensor<f64>
    %cst_5 = stablehlo.constant dense<0.098174770424681035> : tensor<f64>
    %6 = call @advect_1d_vectorized(%5, %arg0, %cst_4, %cst_5, %arg1) : (tensor<128x128xf64>, tensor<128xf64>, tensor<f64>, tensor<f64>, tensor<6xi32>) -> tensor<128x128xf64>
    %7 = stablehlo.transpose %6, dims = [1, 0] : (tensor<128x128xf64>) -> tensor<128x128xf64>
    return %7, %3#1, %3#2 : tensor<128x128xf64>, tensor<128xf64>, tensor<128xf64>
  }
  func.func private @advect_1d_vectorized(%arg0: tensor<128x128xf64>, %arg1: tensor<128xf64>, %arg2: tensor<f64>, %arg3: tensor<f64>, %arg4: tensor<6xi32>) -> tensor<128x128xf64> {
    %0 = stablehlo.iota dim = 0 : tensor<128xi32>
    %1 = stablehlo.broadcast_in_dim %arg1, dims = [0] : (tensor<128xf64>) -> tensor<128x1xf64>
    %2 = stablehlo.convert %arg2 : tensor<f64>
    %3 = stablehlo.broadcast_in_dim %2, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %4 = stablehlo.multiply %1, %3 : tensor<128x1xf64>
    %5 = stablehlo.convert %arg3 : tensor<f64>
    %6 = stablehlo.broadcast_in_dim %5, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %7 = stablehlo.divide %4, %6 : tensor<128x1xf64>
    %8 = stablehlo.floor %7 : tensor<128x1xf64>
    %9 = stablehlo.subtract %7, %8 : tensor<128x1xf64>
    %cst = stablehlo.constant dense<1.000000e+00> : tensor<f64>
    %10 = stablehlo.broadcast_in_dim %cst, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %11 = stablehlo.subtract %10, %9 : tensor<128x1xf64>
    %12 = stablehlo.broadcast_in_dim %0, dims = [1] : (tensor<128xi32>) -> tensor<1x128xi32>
    %13 = stablehlo.convert %8 : (tensor<128x1xf64>) -> tensor<128x1xi32>
    %14 = stablehlo.broadcast_in_dim %12, dims = [0, 1] : (tensor<1x128xi32>) -> tensor<128x128xi32>
    %15 = stablehlo.broadcast_in_dim %13, dims = [0, 1] : (tensor<128x1xi32>) -> tensor<128x128xi32>
    %16 = stablehlo.subtract %14, %15 : tensor<128x128xi32>
    %c = stablehlo.constant dense<1> : tensor<i32>
    %17 = stablehlo.broadcast_in_dim %c, dims = [] : (tensor<i32>) -> tensor<128x128xi32>
    %18 = stablehlo.subtract %16, %17 : tensor<128x128xi32>
    %19 = stablehlo.broadcast_in_dim %18, dims = [0, 1] : (tensor<128x128xi32>) -> tensor<128x128x1xi32>
    %20 = stablehlo.broadcast_in_dim %arg4, dims = [2] : (tensor<6xi32>) -> tensor<1x1x6xi32>
    %21 = stablehlo.broadcast_in_dim %19, dims = [0, 1, 2] : (tensor<128x128x1xi32>) -> tensor<128x128x6xi32>
    %22 = stablehlo.broadcast_in_dim %20, dims = [0, 1, 2] : (tensor<1x1x6xi32>) -> tensor<128x128x6xi32>
    %23 = stablehlo.add %21, %22 : tensor<128x128x6xi32>
    %c_0 = stablehlo.constant dense<128> : tensor<i64>
    %24 = call @remainder(%23, %c_0) : (tensor<128x128x6xi32>, tensor<i64>) -> tensor<128x128x6xi32>
    %25 = stablehlo.iota dim = 0 : tensor<128xi64>
    %26 = stablehlo.broadcast_in_dim %25, dims = [0] : (tensor<128xi64>) -> tensor<128x1x1xi64>
    %c_1 = stablehlo.constant dense<128> : tensor<i64>
    %27 = stablehlo.broadcast_in_dim %c_1, dims = [] : (tensor<i64>) -> tensor<128x1x1xi64>
    %28 = stablehlo.multiply %26, %27 : tensor<128x1x1xi64>
    %29 = stablehlo.convert %24 : (tensor<128x128x6xi32>) -> tensor<128x128x6xi64>
    %30 = stablehlo.broadcast_in_dim %28, dims = [0, 1, 2] : (tensor<128x1x1xi64>) -> tensor<128x128x6xi64>
    %31 = stablehlo.add %30, %29 : tensor<128x128x6xi64>
    %32 = stablehlo.reshape %arg0 : (tensor<128x128xf64>) -> tensor<16384xf64>
    %33 = stablehlo.reshape %31 : (tensor<128x128x6xi64>) -> tensor<98304xi64>
    %c_2 = stablehlo.constant dense<0> : tensor<i64>
    %34 = stablehlo.broadcast_in_dim %c_2, dims = [] : (tensor<i64>) -> tensor<98304xi64>
    %35 = stablehlo.compare  LT, %33, %34,  SIGNED : (tensor<98304xi64>, tensor<98304xi64>) -> tensor<98304xi1>
    %c_3 = stablehlo.constant dense<16384> : tensor<i64>
    %36 = stablehlo.broadcast_in_dim %c_3, dims = [] : (tensor<i64>) -> tensor<98304xi64>
    %37 = stablehlo.add %33, %36 : tensor<98304xi64>
    %38 = stablehlo.select %35, %37, %33 : tensor<98304xi1>, tensor<98304xi64>
    %39 = stablehlo.convert %38 : (tensor<98304xi64>) -> tensor<98304xi32>
    %40 = stablehlo.broadcast_in_dim %39, dims = [0] : (tensor<98304xi32>) -> tensor<98304x1xi32>
    %41 = "stablehlo.gather"(%32, %40) <{dimension_numbers = #stablehlo.gather<collapsed_slice_dims = [0], start_index_map = [0], index_vector_dim = 1>, indices_are_sorted = false, slice_sizes = array<i64: 1>}> : (tensor<16384xf64>, tensor<98304x1xi32>) -> tensor<98304xf64>
    %42 = stablehlo.reshape %41 : (tensor<98304xf64>) -> tensor<128x128x6xf64>
    %43 = stablehlo.multiply %11, %11 : tensor<128x1xf64>
    %44 = stablehlo.multiply %43, %11 : tensor<128x1xf64>
    %45 = stablehlo.multiply %44, %11 : tensor<128x1xf64>
    %46 = stablehlo.multiply %45, %11 : tensor<128x1xf64>
    %cst_4 = stablehlo.constant dense<2.000000e+01> : tensor<f64>
    %47 = stablehlo.broadcast_in_dim %cst_4, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %48 = stablehlo.divide %11, %47 : tensor<128x1xf64>
    %cst_5 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %49 = stablehlo.broadcast_in_dim %cst_5, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %50 = stablehlo.divide %43, %49 : tensor<128x1xf64>
    %51 = stablehlo.subtract %48, %50 : tensor<128x1xf64>
    %cst_6 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %52 = stablehlo.broadcast_in_dim %cst_6, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %53 = stablehlo.divide %44, %52 : tensor<128x1xf64>
    %54 = stablehlo.subtract %51, %53 : tensor<128x1xf64>
    %cst_7 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %55 = stablehlo.broadcast_in_dim %cst_7, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %56 = stablehlo.divide %45, %55 : tensor<128x1xf64>
    %57 = stablehlo.add %54, %56 : tensor<128x1xf64>
    %cst_8 = stablehlo.constant dense<1.200000e+02> : tensor<f64>
    %58 = stablehlo.broadcast_in_dim %cst_8, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %59 = stablehlo.divide %46, %58 : tensor<128x1xf64>
    %60 = stablehlo.subtract %57, %59 : tensor<128x1xf64>
    %cst_9 = stablehlo.constant dense<2.000000e+00> : tensor<f64>
    %61 = stablehlo.broadcast_in_dim %cst_9, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %62 = stablehlo.divide %11, %61 : tensor<128x1xf64>
    %63 = stablehlo.negate %62 : tensor<128x1xf64>
    %cst_10 = stablehlo.constant dense<2.000000e+00> : tensor<f64>
    %64 = stablehlo.broadcast_in_dim %cst_10, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %65 = stablehlo.multiply %64, %43 : tensor<128x1xf64>
    %cst_11 = stablehlo.constant dense<3.000000e+00> : tensor<f64>
    %66 = stablehlo.broadcast_in_dim %cst_11, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %67 = stablehlo.divide %65, %66 : tensor<128x1xf64>
    %68 = stablehlo.add %63, %67 : tensor<128x1xf64>
    %cst_12 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %69 = stablehlo.broadcast_in_dim %cst_12, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %70 = stablehlo.divide %44, %69 : tensor<128x1xf64>
    %71 = stablehlo.subtract %68, %70 : tensor<128x1xf64>
    %cst_13 = stablehlo.constant dense<6.000000e+00> : tensor<f64>
    %72 = stablehlo.broadcast_in_dim %cst_13, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %73 = stablehlo.divide %45, %72 : tensor<128x1xf64>
    %74 = stablehlo.subtract %71, %73 : tensor<128x1xf64>
    %cst_14 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %75 = stablehlo.broadcast_in_dim %cst_14, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %76 = stablehlo.divide %46, %75 : tensor<128x1xf64>
    %77 = stablehlo.add %74, %76 : tensor<128x1xf64>
    %cst_15 = stablehlo.constant dense<3.000000e+00> : tensor<f64>
    %78 = stablehlo.broadcast_in_dim %cst_15, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %79 = stablehlo.divide %11, %78 : tensor<128x1xf64>
    %cst_16 = stablehlo.constant dense<1.000000e+00> : tensor<f64>
    %80 = stablehlo.broadcast_in_dim %cst_16, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %81 = stablehlo.subtract %80, %79 : tensor<128x1xf64>
    %cst_17 = stablehlo.constant dense<5.000000e+00> : tensor<f64>
    %82 = stablehlo.broadcast_in_dim %cst_17, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %83 = stablehlo.multiply %82, %43 : tensor<128x1xf64>
    %cst_18 = stablehlo.constant dense<4.000000e+00> : tensor<f64>
    %84 = stablehlo.broadcast_in_dim %cst_18, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %85 = stablehlo.divide %83, %84 : tensor<128x1xf64>
    %86 = stablehlo.subtract %81, %85 : tensor<128x1xf64>
    %cst_19 = stablehlo.constant dense<5.000000e+00> : tensor<f64>
    %87 = stablehlo.broadcast_in_dim %cst_19, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %88 = stablehlo.multiply %87, %44 : tensor<128x1xf64>
    %cst_20 = stablehlo.constant dense<1.200000e+01> : tensor<f64>
    %89 = stablehlo.broadcast_in_dim %cst_20, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %90 = stablehlo.divide %88, %89 : tensor<128x1xf64>
    %91 = stablehlo.add %86, %90 : tensor<128x1xf64>
    %cst_21 = stablehlo.constant dense<4.000000e+00> : tensor<f64>
    %92 = stablehlo.broadcast_in_dim %cst_21, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %93 = stablehlo.divide %45, %92 : tensor<128x1xf64>
    %94 = stablehlo.add %91, %93 : tensor<128x1xf64>
    %cst_22 = stablehlo.constant dense<1.200000e+01> : tensor<f64>
    %95 = stablehlo.broadcast_in_dim %cst_22, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %96 = stablehlo.divide %46, %95 : tensor<128x1xf64>
    %97 = stablehlo.subtract %94, %96 : tensor<128x1xf64>
    %cst_23 = stablehlo.constant dense<2.000000e+00> : tensor<f64>
    %98 = stablehlo.broadcast_in_dim %cst_23, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %99 = stablehlo.multiply %98, %43 : tensor<128x1xf64>
    %cst_24 = stablehlo.constant dense<3.000000e+00> : tensor<f64>
    %100 = stablehlo.broadcast_in_dim %cst_24, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %101 = stablehlo.divide %99, %100 : tensor<128x1xf64>
    %102 = stablehlo.add %11, %101 : tensor<128x1xf64>
    %cst_25 = stablehlo.constant dense<7.000000e+00> : tensor<f64>
    %103 = stablehlo.broadcast_in_dim %cst_25, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %104 = stablehlo.multiply %103, %44 : tensor<128x1xf64>
    %cst_26 = stablehlo.constant dense<1.200000e+01> : tensor<f64>
    %105 = stablehlo.broadcast_in_dim %cst_26, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %106 = stablehlo.divide %104, %105 : tensor<128x1xf64>
    %107 = stablehlo.subtract %102, %106 : tensor<128x1xf64>
    %cst_27 = stablehlo.constant dense<6.000000e+00> : tensor<f64>
    %108 = stablehlo.broadcast_in_dim %cst_27, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %109 = stablehlo.divide %45, %108 : tensor<128x1xf64>
    %110 = stablehlo.subtract %107, %109 : tensor<128x1xf64>
    %cst_28 = stablehlo.constant dense<1.200000e+01> : tensor<f64>
    %111 = stablehlo.broadcast_in_dim %cst_28, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %112 = stablehlo.divide %46, %111 : tensor<128x1xf64>
    %113 = stablehlo.add %110, %112 : tensor<128x1xf64>
    %cst_29 = stablehlo.constant dense<4.000000e+00> : tensor<f64>
    %114 = stablehlo.broadcast_in_dim %cst_29, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %115 = stablehlo.divide %11, %114 : tensor<128x1xf64>
    %116 = stablehlo.negate %115 : tensor<128x1xf64>
    %cst_30 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %117 = stablehlo.broadcast_in_dim %cst_30, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %118 = stablehlo.divide %43, %117 : tensor<128x1xf64>
    %119 = stablehlo.subtract %116, %118 : tensor<128x1xf64>
    %cst_31 = stablehlo.constant dense<7.000000e+00> : tensor<f64>
    %120 = stablehlo.broadcast_in_dim %cst_31, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %121 = stablehlo.multiply %120, %44 : tensor<128x1xf64>
    %cst_32 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %122 = stablehlo.broadcast_in_dim %cst_32, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %123 = stablehlo.divide %121, %122 : tensor<128x1xf64>
    %124 = stablehlo.add %119, %123 : tensor<128x1xf64>
    %cst_33 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %125 = stablehlo.broadcast_in_dim %cst_33, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %126 = stablehlo.divide %45, %125 : tensor<128x1xf64>
    %127 = stablehlo.add %124, %126 : tensor<128x1xf64>
    %cst_34 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %128 = stablehlo.broadcast_in_dim %cst_34, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %129 = stablehlo.divide %46, %128 : tensor<128x1xf64>
    %130 = stablehlo.subtract %127, %129 : tensor<128x1xf64>
    %cst_35 = stablehlo.constant dense<3.000000e+01> : tensor<f64>
    %131 = stablehlo.broadcast_in_dim %cst_35, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %132 = stablehlo.divide %11, %131 : tensor<128x1xf64>
    %cst_36 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %133 = stablehlo.broadcast_in_dim %cst_36, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %134 = stablehlo.divide %44, %133 : tensor<128x1xf64>
    %135 = stablehlo.subtract %132, %134 : tensor<128x1xf64>
    %cst_37 = stablehlo.constant dense<1.200000e+02> : tensor<f64>
    %136 = stablehlo.broadcast_in_dim %cst_37, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %137 = stablehlo.divide %46, %136 : tensor<128x1xf64>
    %138 = stablehlo.add %135, %137 : tensor<128x1xf64>
    %139 = stablehlo.slice %42 [0:128, 0:128, 0:1] : (tensor<128x128x6xf64>) -> tensor<128x128x1xf64>
    %140 = stablehlo.reshape %139 : (tensor<128x128x1xf64>) -> tensor<128x128xf64>
    %141 = stablehlo.broadcast_in_dim %60, dims = [0, 1] : (tensor<128x1xf64>) -> tensor<128x128xf64>
    %142 = stablehlo.multiply %141, %140 : tensor<128x128xf64>
    %143 = stablehlo.slice %42 [0:128, 0:128, 1:2] : (tensor<128x128x6xf64>) -> tensor<128x128x1xf64>
    %144 = stablehlo.reshape %143 : (tensor<128x128x1xf64>) -> tensor<128x128xf64>
    %145 = stablehlo.broadcast_in_dim %77, dims = [0, 1] : (tensor<128x1xf64>) -> tensor<128x128xf64>
    %146 = stablehlo.multiply %145, %144 : tensor<128x128xf64>
    %147 = stablehlo.add %142, %146 : tensor<128x128xf64>
    %148 = stablehlo.slice %42 [0:128, 0:128, 2:3] : (tensor<128x128x6xf64>) -> tensor<128x128x1xf64>
    %149 = stablehlo.reshape %148 : (tensor<128x128x1xf64>) -> tensor<128x128xf64>
    %150 = stablehlo.broadcast_in_dim %97, dims = [0, 1] : (tensor<128x1xf64>) -> tensor<128x128xf64>
    %151 = stablehlo.multiply %150, %149 : tensor<128x128xf64>
    %152 = stablehlo.add %147, %151 : tensor<128x128xf64>
    %153 = stablehlo.slice %42 [0:128, 0:128, 3:4] : (tensor<128x128x6xf64>) -> tensor<128x128x1xf64>
    %154 = stablehlo.reshape %153 : (tensor<128x128x1xf64>) -> tensor<128x128xf64>
    %155 = stablehlo.broadcast_in_dim %113, dims = [0, 1] : (tensor<128x1xf64>) -> tensor<128x128xf64>
    %156 = stablehlo.multiply %155, %154 : tensor<128x128xf64>
    %157 = stablehlo.add %152, %156 : tensor<128x128xf64>
    %158 = stablehlo.slice %42 [0:128, 0:128, 4:5] : (tensor<128x128x6xf64>) -> tensor<128x128x1xf64>
    %159 = stablehlo.reshape %158 : (tensor<128x128x1xf64>) -> tensor<128x128xf64>
    %160 = stablehlo.broadcast_in_dim %130, dims = [0, 1] : (tensor<128x1xf64>) -> tensor<128x128xf64>
    %161 = stablehlo.multiply %160, %159 : tensor<128x128xf64>
    %162 = stablehlo.add %157, %161 : tensor<128x128xf64>
    %163 = stablehlo.slice %42 [0:128, 0:128, 5:6] : (tensor<128x128x6xf64>) -> tensor<128x128x1xf64>
    %164 = stablehlo.reshape %163 : (tensor<128x128x1xf64>) -> tensor<128x128xf64>
    %165 = stablehlo.broadcast_in_dim %138, dims = [0, 1] : (tensor<128x1xf64>) -> tensor<128x128xf64>
    %166 = stablehlo.multiply %165, %164 : tensor<128x128xf64>
    %167 = stablehlo.add %162, %166 : tensor<128x128xf64>
    return %167 : tensor<128x128xf64>
  }
  func.func private @remainder(%arg0: tensor<128x128x6xi32>, %arg1: tensor<i64>) -> tensor<128x128x6xi32> {
    %0 = stablehlo.convert %arg1 : (tensor<i64>) -> tensor<i32>
    %c = stablehlo.constant dense<0> : tensor<i32>
    %1 = stablehlo.compare  EQ, %0, %c,  SIGNED : (tensor<i32>, tensor<i32>) -> tensor<i1>
    %c_0 = stablehlo.constant dense<1> : tensor<i32>
    %2 = call @_where(%1, %c_0, %0) : (tensor<i1>, tensor<i32>, tensor<i32>) -> tensor<i32>
    %3 = stablehlo.broadcast_in_dim %2, dims = [] : (tensor<i32>) -> tensor<128x128x6xi32>
    %4 = stablehlo.remainder %arg0, %3 : tensor<128x128x6xi32>
    %c_1 = stablehlo.constant dense<0> : tensor<i32>
    %5 = stablehlo.broadcast_in_dim %c_1, dims = [] : (tensor<i32>) -> tensor<128x128x6xi32>
    %6 = stablehlo.compare  NE, %4, %5,  SIGNED : (tensor<128x128x6xi32>, tensor<128x128x6xi32>) -> tensor<128x128x6xi1>
    %c_2 = stablehlo.constant dense<0> : tensor<i32>
    %7 = stablehlo.broadcast_in_dim %c_2, dims = [] : (tensor<i32>) -> tensor<128x128x6xi32>
    %8 = stablehlo.compare  LT, %4, %7,  SIGNED : (tensor<128x128x6xi32>, tensor<128x128x6xi32>) -> tensor<128x128x6xi1>
    %c_3 = stablehlo.constant dense<0> : tensor<i32>
    %9 = stablehlo.compare  LT, %2, %c_3,  SIGNED : (tensor<i32>, tensor<i32>) -> tensor<i1>
    %10 = stablehlo.broadcast_in_dim %9, dims = [] : (tensor<i1>) -> tensor<128x128x6xi1>
    %11 = stablehlo.compare  NE, %8, %10,  UNSIGNED : (tensor<128x128x6xi1>, tensor<128x128x6xi1>) -> tensor<128x128x6xi1>
    %12 = stablehlo.and %11, %6 : tensor<128x128x6xi1>
    %13 = stablehlo.broadcast_in_dim %2, dims = [] : (tensor<i32>) -> tensor<128x128x6xi32>
    %14 = stablehlo.add %4, %13 : tensor<128x128x6xi32>
    %15 = stablehlo.select %12, %14, %4 : tensor<128x128x6xi1>, tensor<128x128x6xi32>
    return %15 : tensor<128x128x6xi32>
  }
  func.func private @_where(%arg0: tensor<i1>, %arg1: tensor<i32>, %arg2: tensor<i32>) -> tensor<i32> {
    %0 = stablehlo.select %arg0, %arg1, %arg2 : tensor<i1>, tensor<i32>
    return %0 : tensor<i32>
  }
  func.func private @solve_poisson(%arg0: tensor<128x128xf64>, %arg1: tensor<65xf64>, %arg2: tensor<f64>) -> (tensor<128xf64>, tensor<128xf64>, tensor<128xf64>) {
    %cst = stablehlo.constant dense<0.000000e+00> : tensor<f64>
    %0 = stablehlo.reduce(%arg0 init: %cst) applies stablehlo.add across dimensions = [1] : (tensor<128x128xf64>, tensor<f64>) -> tensor<128xf64>
    %1 = stablehlo.convert %arg2 : tensor<f64>
    %2 = stablehlo.broadcast_in_dim %1, dims = [] : (tensor<f64>) -> tensor<128xf64>
    %3 = stablehlo.multiply %0, %2 : tensor<128xf64>
    %cst_0 = stablehlo.constant dense<1.000000e+00> : tensor<f64>
    %4 = stablehlo.broadcast_in_dim %cst_0, dims = [] : (tensor<f64>) -> tensor<128xf64>
    %5 = stablehlo.subtract %3, %4 : tensor<128xf64>
    %6 = call @fft(%5) : (tensor<128xf64>) -> tensor<65xcomplex<f64>>
    %cst_1 = stablehlo.constant dense<(-0.000000e+00,-1.000000e+00)> : tensor<complex<f64>>
    %7 = stablehlo.broadcast_in_dim %cst_1, dims = [] : (tensor<complex<f64>>) -> tensor<65xcomplex<f64>>
    %8 = stablehlo.multiply %7, %6 : tensor<65xcomplex<f64>>
    %9 = stablehlo.convert %arg1 : (tensor<65xf64>) -> tensor<65xcomplex<f64>>
    %10 = stablehlo.multiply %8, %9 : tensor<65xcomplex<f64>>
    %11 = call @fft_41(%10) : (tensor<65xcomplex<f64>>) -> tensor<128xf64>
    %12 = stablehlo.multiply %arg1, %arg1 : tensor<65xf64>
    %13 = stablehlo.convert %12 : (tensor<65xf64>) -> tensor<65xcomplex<f64>>
    %14 = stablehlo.multiply %6, %13 : tensor<65xcomplex<f64>>
    %15 = call @fft_41(%14) : (tensor<65xcomplex<f64>>) -> tensor<128xf64>
    return %11, %5, %15 : tensor<128xf64>, tensor<128xf64>, tensor<128xf64>
  }
  func.func private @fft(%arg0: tensor<128xf64>) -> tensor<65xcomplex<f64>> {
    %0 = stablehlo.fft %arg0, type =  RFFT, length = [128] : (tensor<128xf64>) -> tensor<65xcomplex<f64>>
    return %0 : tensor<65xcomplex<f64>>
  }
  func.func private @fft_41(%arg0: tensor<65xcomplex<f64>>) -> tensor<128xf64> {
    %0 = stablehlo.fft %arg0, type =  IRFFT, length = [128] : (tensor<65xcomplex<f64>>) -> tensor<128xf64>
    return %0 : tensor<128xf64>
  }
  func.func private @advect_1d_vectorized_43(%arg0: tensor<128x128xf64>, %arg1: tensor<128xf64>, %arg2: tensor<f64>, %arg3: tensor<f64>, %arg4: tensor<6xi32>) -> tensor<128x128xf64> {
    %0 = stablehlo.iota dim = 0 : tensor<128xi32>
    %1 = stablehlo.broadcast_in_dim %arg1, dims = [0] : (tensor<128xf64>) -> tensor<128x1xf64>
    %2 = stablehlo.convert %arg2 : tensor<f64>
    %3 = stablehlo.broadcast_in_dim %2, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %4 = stablehlo.multiply %1, %3 : tensor<128x1xf64>
    %5 = stablehlo.convert %arg3 : tensor<f64>
    %6 = stablehlo.broadcast_in_dim %5, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %7 = stablehlo.divide %4, %6 : tensor<128x1xf64>
    %8 = stablehlo.floor %7 : tensor<128x1xf64>
    %9 = stablehlo.subtract %7, %8 : tensor<128x1xf64>
    %cst = stablehlo.constant dense<1.000000e+00> : tensor<f64>
    %10 = stablehlo.broadcast_in_dim %cst, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %11 = stablehlo.subtract %10, %9 : tensor<128x1xf64>
    %12 = stablehlo.broadcast_in_dim %0, dims = [1] : (tensor<128xi32>) -> tensor<1x128xi32>
    %13 = stablehlo.convert %8 : (tensor<128x1xf64>) -> tensor<128x1xi32>
    %14 = stablehlo.broadcast_in_dim %12, dims = [0, 1] : (tensor<1x128xi32>) -> tensor<128x128xi32>
    %15 = stablehlo.broadcast_in_dim %13, dims = [0, 1] : (tensor<128x1xi32>) -> tensor<128x128xi32>
    %16 = stablehlo.subtract %14, %15 : tensor<128x128xi32>
    %c = stablehlo.constant dense<1> : tensor<i32>
    %17 = stablehlo.broadcast_in_dim %c, dims = [] : (tensor<i32>) -> tensor<128x128xi32>
    %18 = stablehlo.subtract %16, %17 : tensor<128x128xi32>
    %19 = stablehlo.broadcast_in_dim %18, dims = [0, 1] : (tensor<128x128xi32>) -> tensor<128x128x1xi32>
    %20 = stablehlo.broadcast_in_dim %arg4, dims = [2] : (tensor<6xi32>) -> tensor<1x1x6xi32>
    %21 = stablehlo.broadcast_in_dim %19, dims = [0, 1, 2] : (tensor<128x128x1xi32>) -> tensor<128x128x6xi32>
    %22 = stablehlo.broadcast_in_dim %20, dims = [0, 1, 2] : (tensor<1x1x6xi32>) -> tensor<128x128x6xi32>
    %23 = stablehlo.add %21, %22 : tensor<128x128x6xi32>
    %c_0 = stablehlo.constant dense<0> : tensor<i32>
    %24 = stablehlo.broadcast_in_dim %c_0, dims = [] : (tensor<i32>) -> tensor<128x128x6xi32>
    %25 = stablehlo.compare  GE, %23, %24,  SIGNED : (tensor<128x128x6xi32>, tensor<128x128x6xi32>) -> tensor<128x128x6xi1>
    %c_1 = stablehlo.constant dense<128> : tensor<i32>
    %26 = stablehlo.broadcast_in_dim %c_1, dims = [] : (tensor<i32>) -> tensor<128x128x6xi32>
    %27 = stablehlo.compare  LT, %23, %26,  SIGNED : (tensor<128x128x6xi32>, tensor<128x128x6xi32>) -> tensor<128x128x6xi1>
    %28 = stablehlo.and %25, %27 : tensor<128x128x6xi1>
    %c_2 = stablehlo.constant dense<0> : tensor<i64>
    %c_3 = stablehlo.constant dense<127> : tensor<i64>
    %29 = call @clip(%23, %c_2, %c_3) : (tensor<128x128x6xi32>, tensor<i64>, tensor<i64>) -> tensor<128x128x6xi32>
    %30 = stablehlo.iota dim = 0 : tensor<128xi64>
    %31 = stablehlo.broadcast_in_dim %30, dims = [0] : (tensor<128xi64>) -> tensor<128x1x1xi64>
    %c_4 = stablehlo.constant dense<128> : tensor<i64>
    %32 = stablehlo.broadcast_in_dim %c_4, dims = [] : (tensor<i64>) -> tensor<128x1x1xi64>
    %33 = stablehlo.multiply %31, %32 : tensor<128x1x1xi64>
    %34 = stablehlo.convert %29 : (tensor<128x128x6xi32>) -> tensor<128x128x6xi64>
    %35 = stablehlo.broadcast_in_dim %33, dims = [0, 1, 2] : (tensor<128x1x1xi64>) -> tensor<128x128x6xi64>
    %36 = stablehlo.add %35, %34 : tensor<128x128x6xi64>
    %37 = stablehlo.reshape %arg0 : (tensor<128x128xf64>) -> tensor<16384xf64>
    %38 = stablehlo.reshape %36 : (tensor<128x128x6xi64>) -> tensor<98304xi64>
    %c_5 = stablehlo.constant dense<0> : tensor<i64>
    %39 = stablehlo.broadcast_in_dim %c_5, dims = [] : (tensor<i64>) -> tensor<98304xi64>
    %40 = stablehlo.compare  LT, %38, %39,  SIGNED : (tensor<98304xi64>, tensor<98304xi64>) -> tensor<98304xi1>
    %c_6 = stablehlo.constant dense<16384> : tensor<i64>
    %41 = stablehlo.broadcast_in_dim %c_6, dims = [] : (tensor<i64>) -> tensor<98304xi64>
    %42 = stablehlo.add %38, %41 : tensor<98304xi64>
    %43 = stablehlo.select %40, %42, %38 : tensor<98304xi1>, tensor<98304xi64>
    %44 = stablehlo.convert %43 : (tensor<98304xi64>) -> tensor<98304xi32>
    %45 = stablehlo.broadcast_in_dim %44, dims = [0] : (tensor<98304xi32>) -> tensor<98304x1xi32>
    %46 = "stablehlo.gather"(%37, %45) <{dimension_numbers = #stablehlo.gather<collapsed_slice_dims = [0], start_index_map = [0], index_vector_dim = 1>, indices_are_sorted = false, slice_sizes = array<i64: 1>}> : (tensor<16384xf64>, tensor<98304x1xi32>) -> tensor<98304xf64>
    %47 = stablehlo.reshape %46 : (tensor<98304xf64>) -> tensor<128x128x6xf64>
    %cst_7 = stablehlo.constant dense<0.000000e+00> : tensor<f64>
    %48 = call @_where_44(%28, %47, %cst_7) : (tensor<128x128x6xi1>, tensor<128x128x6xf64>, tensor<f64>) -> tensor<128x128x6xf64>
    %49 = stablehlo.multiply %11, %11 : tensor<128x1xf64>
    %50 = stablehlo.multiply %49, %11 : tensor<128x1xf64>
    %51 = stablehlo.multiply %50, %11 : tensor<128x1xf64>
    %52 = stablehlo.multiply %51, %11 : tensor<128x1xf64>
    %cst_8 = stablehlo.constant dense<2.000000e+01> : tensor<f64>
    %53 = stablehlo.broadcast_in_dim %cst_8, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %54 = stablehlo.divide %11, %53 : tensor<128x1xf64>
    %cst_9 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %55 = stablehlo.broadcast_in_dim %cst_9, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %56 = stablehlo.divide %49, %55 : tensor<128x1xf64>
    %57 = stablehlo.subtract %54, %56 : tensor<128x1xf64>
    %cst_10 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %58 = stablehlo.broadcast_in_dim %cst_10, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %59 = stablehlo.divide %50, %58 : tensor<128x1xf64>
    %60 = stablehlo.subtract %57, %59 : tensor<128x1xf64>
    %cst_11 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %61 = stablehlo.broadcast_in_dim %cst_11, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %62 = stablehlo.divide %51, %61 : tensor<128x1xf64>
    %63 = stablehlo.add %60, %62 : tensor<128x1xf64>
    %cst_12 = stablehlo.constant dense<1.200000e+02> : tensor<f64>
    %64 = stablehlo.broadcast_in_dim %cst_12, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %65 = stablehlo.divide %52, %64 : tensor<128x1xf64>
    %66 = stablehlo.subtract %63, %65 : tensor<128x1xf64>
    %cst_13 = stablehlo.constant dense<2.000000e+00> : tensor<f64>
    %67 = stablehlo.broadcast_in_dim %cst_13, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %68 = stablehlo.divide %11, %67 : tensor<128x1xf64>
    %69 = stablehlo.negate %68 : tensor<128x1xf64>
    %cst_14 = stablehlo.constant dense<2.000000e+00> : tensor<f64>
    %70 = stablehlo.broadcast_in_dim %cst_14, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %71 = stablehlo.multiply %70, %49 : tensor<128x1xf64>
    %cst_15 = stablehlo.constant dense<3.000000e+00> : tensor<f64>
    %72 = stablehlo.broadcast_in_dim %cst_15, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %73 = stablehlo.divide %71, %72 : tensor<128x1xf64>
    %74 = stablehlo.add %69, %73 : tensor<128x1xf64>
    %cst_16 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %75 = stablehlo.broadcast_in_dim %cst_16, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %76 = stablehlo.divide %50, %75 : tensor<128x1xf64>
    %77 = stablehlo.subtract %74, %76 : tensor<128x1xf64>
    %cst_17 = stablehlo.constant dense<6.000000e+00> : tensor<f64>
    %78 = stablehlo.broadcast_in_dim %cst_17, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %79 = stablehlo.divide %51, %78 : tensor<128x1xf64>
    %80 = stablehlo.subtract %77, %79 : tensor<128x1xf64>
    %cst_18 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %81 = stablehlo.broadcast_in_dim %cst_18, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %82 = stablehlo.divide %52, %81 : tensor<128x1xf64>
    %83 = stablehlo.add %80, %82 : tensor<128x1xf64>
    %cst_19 = stablehlo.constant dense<3.000000e+00> : tensor<f64>
    %84 = stablehlo.broadcast_in_dim %cst_19, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %85 = stablehlo.divide %11, %84 : tensor<128x1xf64>
    %cst_20 = stablehlo.constant dense<1.000000e+00> : tensor<f64>
    %86 = stablehlo.broadcast_in_dim %cst_20, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %87 = stablehlo.subtract %86, %85 : tensor<128x1xf64>
    %cst_21 = stablehlo.constant dense<5.000000e+00> : tensor<f64>
    %88 = stablehlo.broadcast_in_dim %cst_21, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %89 = stablehlo.multiply %88, %49 : tensor<128x1xf64>
    %cst_22 = stablehlo.constant dense<4.000000e+00> : tensor<f64>
    %90 = stablehlo.broadcast_in_dim %cst_22, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %91 = stablehlo.divide %89, %90 : tensor<128x1xf64>
    %92 = stablehlo.subtract %87, %91 : tensor<128x1xf64>
    %cst_23 = stablehlo.constant dense<5.000000e+00> : tensor<f64>
    %93 = stablehlo.broadcast_in_dim %cst_23, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %94 = stablehlo.multiply %93, %50 : tensor<128x1xf64>
    %cst_24 = stablehlo.constant dense<1.200000e+01> : tensor<f64>
    %95 = stablehlo.broadcast_in_dim %cst_24, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %96 = stablehlo.divide %94, %95 : tensor<128x1xf64>
    %97 = stablehlo.add %92, %96 : tensor<128x1xf64>
    %cst_25 = stablehlo.constant dense<4.000000e+00> : tensor<f64>
    %98 = stablehlo.broadcast_in_dim %cst_25, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %99 = stablehlo.divide %51, %98 : tensor<128x1xf64>
    %100 = stablehlo.add %97, %99 : tensor<128x1xf64>
    %cst_26 = stablehlo.constant dense<1.200000e+01> : tensor<f64>
    %101 = stablehlo.broadcast_in_dim %cst_26, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %102 = stablehlo.divide %52, %101 : tensor<128x1xf64>
    %103 = stablehlo.subtract %100, %102 : tensor<128x1xf64>
    %cst_27 = stablehlo.constant dense<2.000000e+00> : tensor<f64>
    %104 = stablehlo.broadcast_in_dim %cst_27, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %105 = stablehlo.multiply %104, %49 : tensor<128x1xf64>
    %cst_28 = stablehlo.constant dense<3.000000e+00> : tensor<f64>
    %106 = stablehlo.broadcast_in_dim %cst_28, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %107 = stablehlo.divide %105, %106 : tensor<128x1xf64>
    %108 = stablehlo.add %11, %107 : tensor<128x1xf64>
    %cst_29 = stablehlo.constant dense<7.000000e+00> : tensor<f64>
    %109 = stablehlo.broadcast_in_dim %cst_29, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %110 = stablehlo.multiply %109, %50 : tensor<128x1xf64>
    %cst_30 = stablehlo.constant dense<1.200000e+01> : tensor<f64>
    %111 = stablehlo.broadcast_in_dim %cst_30, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %112 = stablehlo.divide %110, %111 : tensor<128x1xf64>
    %113 = stablehlo.subtract %108, %112 : tensor<128x1xf64>
    %cst_31 = stablehlo.constant dense<6.000000e+00> : tensor<f64>
    %114 = stablehlo.broadcast_in_dim %cst_31, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %115 = stablehlo.divide %51, %114 : tensor<128x1xf64>
    %116 = stablehlo.subtract %113, %115 : tensor<128x1xf64>
    %cst_32 = stablehlo.constant dense<1.200000e+01> : tensor<f64>
    %117 = stablehlo.broadcast_in_dim %cst_32, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %118 = stablehlo.divide %52, %117 : tensor<128x1xf64>
    %119 = stablehlo.add %116, %118 : tensor<128x1xf64>
    %cst_33 = stablehlo.constant dense<4.000000e+00> : tensor<f64>
    %120 = stablehlo.broadcast_in_dim %cst_33, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %121 = stablehlo.divide %11, %120 : tensor<128x1xf64>
    %122 = stablehlo.negate %121 : tensor<128x1xf64>
    %cst_34 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %123 = stablehlo.broadcast_in_dim %cst_34, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %124 = stablehlo.divide %49, %123 : tensor<128x1xf64>
    %125 = stablehlo.subtract %122, %124 : tensor<128x1xf64>
    %cst_35 = stablehlo.constant dense<7.000000e+00> : tensor<f64>
    %126 = stablehlo.broadcast_in_dim %cst_35, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %127 = stablehlo.multiply %126, %50 : tensor<128x1xf64>
    %cst_36 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %128 = stablehlo.broadcast_in_dim %cst_36, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %129 = stablehlo.divide %127, %128 : tensor<128x1xf64>
    %130 = stablehlo.add %125, %129 : tensor<128x1xf64>
    %cst_37 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %131 = stablehlo.broadcast_in_dim %cst_37, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %132 = stablehlo.divide %51, %131 : tensor<128x1xf64>
    %133 = stablehlo.add %130, %132 : tensor<128x1xf64>
    %cst_38 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %134 = stablehlo.broadcast_in_dim %cst_38, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %135 = stablehlo.divide %52, %134 : tensor<128x1xf64>
    %136 = stablehlo.subtract %133, %135 : tensor<128x1xf64>
    %cst_39 = stablehlo.constant dense<3.000000e+01> : tensor<f64>
    %137 = stablehlo.broadcast_in_dim %cst_39, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %138 = stablehlo.divide %11, %137 : tensor<128x1xf64>
    %cst_40 = stablehlo.constant dense<2.400000e+01> : tensor<f64>
    %139 = stablehlo.broadcast_in_dim %cst_40, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %140 = stablehlo.divide %50, %139 : tensor<128x1xf64>
    %141 = stablehlo.subtract %138, %140 : tensor<128x1xf64>
    %cst_41 = stablehlo.constant dense<1.200000e+02> : tensor<f64>
    %142 = stablehlo.broadcast_in_dim %cst_41, dims = [] : (tensor<f64>) -> tensor<128x1xf64>
    %143 = stablehlo.divide %52, %142 : tensor<128x1xf64>
    %144 = stablehlo.add %141, %143 : tensor<128x1xf64>
    %145 = stablehlo.slice %48 [0:128, 0:128, 0:1] : (tensor<128x128x6xf64>) -> tensor<128x128x1xf64>
    %146 = stablehlo.reshape %145 : (tensor<128x128x1xf64>) -> tensor<128x128xf64>
    %147 = stablehlo.broadcast_in_dim %66, dims = [0, 1] : (tensor<128x1xf64>) -> tensor<128x128xf64>
    %148 = stablehlo.multiply %147, %146 : tensor<128x128xf64>
    %149 = stablehlo.slice %48 [0:128, 0:128, 1:2] : (tensor<128x128x6xf64>) -> tensor<128x128x1xf64>
    %150 = stablehlo.reshape %149 : (tensor<128x128x1xf64>) -> tensor<128x128xf64>
    %151 = stablehlo.broadcast_in_dim %83, dims = [0, 1] : (tensor<128x1xf64>) -> tensor<128x128xf64>
    %152 = stablehlo.multiply %151, %150 : tensor<128x128xf64>
    %153 = stablehlo.add %148, %152 : tensor<128x128xf64>
    %154 = stablehlo.slice %48 [0:128, 0:128, 2:3] : (tensor<128x128x6xf64>) -> tensor<128x128x1xf64>
    %155 = stablehlo.reshape %154 : (tensor<128x128x1xf64>) -> tensor<128x128xf64>
    %156 = stablehlo.broadcast_in_dim %103, dims = [0, 1] : (tensor<128x1xf64>) -> tensor<128x128xf64>
    %157 = stablehlo.multiply %156, %155 : tensor<128x128xf64>
    %158 = stablehlo.add %153, %157 : tensor<128x128xf64>
    %159 = stablehlo.slice %48 [0:128, 0:128, 3:4] : (tensor<128x128x6xf64>) -> tensor<128x128x1xf64>
    %160 = stablehlo.reshape %159 : (tensor<128x128x1xf64>) -> tensor<128x128xf64>
    %161 = stablehlo.broadcast_in_dim %119, dims = [0, 1] : (tensor<128x1xf64>) -> tensor<128x128xf64>
    %162 = stablehlo.multiply %161, %160 : tensor<128x128xf64>
    %163 = stablehlo.add %158, %162 : tensor<128x128xf64>
    %164 = stablehlo.slice %48 [0:128, 0:128, 4:5] : (tensor<128x128x6xf64>) -> tensor<128x128x1xf64>
    %165 = stablehlo.reshape %164 : (tensor<128x128x1xf64>) -> tensor<128x128xf64>
    %166 = stablehlo.broadcast_in_dim %136, dims = [0, 1] : (tensor<128x1xf64>) -> tensor<128x128xf64>
    %167 = stablehlo.multiply %166, %165 : tensor<128x128xf64>
    %168 = stablehlo.add %163, %167 : tensor<128x128xf64>
    %169 = stablehlo.slice %48 [0:128, 0:128, 5:6] : (tensor<128x128x6xf64>) -> tensor<128x128x1xf64>
    %170 = stablehlo.reshape %169 : (tensor<128x128x1xf64>) -> tensor<128x128xf64>
    %171 = stablehlo.broadcast_in_dim %144, dims = [0, 1] : (tensor<128x1xf64>) -> tensor<128x128xf64>
    %172 = stablehlo.multiply %171, %170 : tensor<128x128xf64>
    %173 = stablehlo.add %168, %172 : tensor<128x128xf64>
    return %173 : tensor<128x128xf64>
  }
  func.func private @clip(%arg0: tensor<128x128x6xi32>, %arg1: tensor<i64>, %arg2: tensor<i64>) -> tensor<128x128x6xi32> {
    %0 = stablehlo.convert %arg1 : (tensor<i64>) -> tensor<i32>
    %1 = stablehlo.broadcast_in_dim %0, dims = [] : (tensor<i32>) -> tensor<128x128x6xi32>
    %2 = stablehlo.maximum %1, %arg0 : tensor<128x128x6xi32>
    %3 = stablehlo.convert %arg2 : (tensor<i64>) -> tensor<i32>
    %4 = stablehlo.broadcast_in_dim %3, dims = [] : (tensor<i32>) -> tensor<128x128x6xi32>
    %5 = stablehlo.minimum %4, %2 : tensor<128x128x6xi32>
    return %5 : tensor<128x128x6xi32>
  }
  func.func private @_where_44(%arg0: tensor<128x128x6xi1>, %arg1: tensor<128x128x6xf64>, %arg2: tensor<f64>) -> tensor<128x128x6xf64> {
    %0 = stablehlo.convert %arg2 : tensor<f64>
    %1 = stablehlo.broadcast_in_dim %0, dims = [] : (tensor<f64>) -> tensor<128x128x6xf64>
    %2 = stablehlo.select %arg0, %arg1, %1 : tensor<128x128x6xi1>, tensor<128x128x6xf64>
    return %2 : tensor<128x128x6xf64>
  }
}
