module @jit_run_chunk attributes {mhlo.num_partitions = 1 : i32, mhlo.num_replicas = 1 : i32} {
  func.func public @main(%arg0: tensor<32x32xf32>, %arg1: tensor<32x32xf32>, %arg2: tensor<32x32x32x32xf32>, %arg3: tensor<32x32xf32>, %arg4: tensor<f32>, %arg5: tensor<i32>) -> (tensor<32xf32> {jax.result_info = "result[0][0]"}, tensor<32xf32> {jax.result_info = "result[0][1]"}, tensor<32xf32> {jax.result_info = "result[0][2]"}, tensor<32xf32> {jax.result_info = "result[0][3]"}, tensor<32x1xf32> {jax.result_info = "result[0][4]"}, tensor<1x17xf32> {jax.result_info = "result[0][5]"}, tensor<32x17xf32> {jax.result_info = "result[0][6]"}, tensor<6xi32> {jax.result_info = "result[0][7]"}, tensor<32x32xf32> {jax.result_info = "result[1][0]"}, tensor<32x32xf32> {jax.result_info = "result[1][1]"}, tensor<32x32x32x32xf32> {jax.result_info = "result[2][0]"}, tensor<32x32xf32> {jax.result_info = "result[2][1]"}, tensor<f32> {jax.result_info = "result[3]"}, tensor<i32> {jax.result_info = "result[4]"}) {
    %cst = stablehlo.constant dense<[-5.000000e+00, -4.67741966, -4.35483837, -4.03225803, -3.7096777, -3.38709712, -3.06451607, -2.74193525, -2.41935492, -2.09677458, -1.77419376, -1.45161271, -1.12903225, -0.806451797, -0.483870983, -0.161290407, 0.161290169, 0.483870745, 0.80645132, 1.12903225, 1.45161259, 1.77419317, 2.0967741, 2.41935468, 2.74193525, 3.06451583, 3.38709641, 3.70967722, 4.03225803, 4.35483837, 4.67741871, 5.000000e+00]> : tensor<32xf32>
    %c = stablehlo.constant dense<[-2, -1, 0, 1, 2, 3]> : tensor<6xi32>
    %cst_0 = stablehlo.constant dense<[-5.000000e+00, -4.67741966, -4.35483837, -4.03225803, -3.7096777, -3.38709712, -3.06451607, -2.74193525, -2.41935492, -2.09677458, -1.77419376, -1.45161271, -1.12903225, -0.806451797, -0.483870983, -0.161290407, 0.161290169, 0.483870745, 0.80645132, 1.12903225, 1.45161259, 1.77419317, 2.0967741, 2.41935468, 2.74193525, 3.06451583, 3.38709641, 3.70967722, 4.03225803, 4.35483837, 4.67741871, 5.000000e+00]> : tensor<32xf32>
    %cst_1 = stablehlo.constant dense<[[0.000000e+00], [5.000000e-01], [1.000000e+00], [1.500000e+00], [2.000000e+00], [2.500000e+00], [3.000000e+00], [3.500000e+00], [4.000000e+00], [4.500000e+00], [5.000000e+00], [5.500000e+00], [6.000000e+00], [6.50000048], [7.000000e+00], [7.500000e+00], [-8.000000e+00], [-7.500000e+00], [-7.000000e+00], [-6.50000048], [-6.000000e+00], [-5.500000e+00], [-5.000000e+00], [-4.500000e+00], [-4.000000e+00], [-3.500000e+00], [-3.000000e+00], [-2.500000e+00], [-2.000000e+00], [-1.500000e+00], [-1.000000e+00], [-5.000000e-01]]> : tensor<32x1xf32>
    %cst_2 = stablehlo.constant dense<[[0.000000e+00, 5.000000e-01, 1.000000e+00, 1.500000e+00, 2.000000e+00, 2.500000e+00, 3.000000e+00, 3.500000e+00, 4.000000e+00, 4.500000e+00, 5.000000e+00, 5.500000e+00, 6.000000e+00, 6.50000048, 7.000000e+00, 7.500000e+00, 8.000000e+00]]> : tensor<1x17xf32>
    %cst_3 = stablehlo.constant dense<"0x00000000000080400000803F398EE33E0000803E0AD7233E398EE33D052FA73D0000803D88454A3D0AD7233DAB67073D398EE33CBAE4C13C052FA73CB4A2913C0000803C0000804000000040CDCC4C3FCDCCCC3EF1F0703ED9891D3EC967DD3D0AD7A33DC10F7C3D0CCE473DC337223D8A4B063D78FCE13CBEC0C03CC455A63CBCFD903CFF007F3C0000803FCDCC4C3F0000003FD9899D3ECDCC4C3ECB3D0D3ECDCCCC3DE8909A3DF1F0703DC1C0403DD9891D3D6F12033DC967DD3C0E69BD3C0AD7A33C7A178F3CC10F7C3C398EE33ECDCCCC3ED9899D3E398E633E0AD7233EF1F0F03D610BB63DCB3D8D3D3870603D610B363DDA4F163DC10FFC3C812BD63C0117B83C0AD89F3CC1088C3C404E773C0000803EF1F0703ECDCC4C3E0AD7233E0000003E0CCEC73DD9899D3DC10F7C3DCDCC4C3D3FE8283DCB3D0D3DB72EEF3CCDCCCC3CD21FB13CE8909A3C81F7873CF1F0703C0AD7233ED9891D3ECB3D0D3EF1F0F03D0CCEC73D0AD7A33D8A4B863DC9675D3D0317383DE8901A3D6F12033D3870E03CBCE4C13C3EE8A83C8145943C6F12833C6539693C398EE33DC967DD3DCDCCCC3D610BB63DD9899D3D8A4B863D398E633DC1C0403D0AD7233DC1080C3DF1F0F03CA0B6D03C610BB63C08D89F3CCB3D8D3C85187B3C3870603C052FA73D0AD7A33DE8909A3DCB3D8D3DC10F7C3DC9675D3DC1C0403D052F273DBCFD103DC10FFC3C62EBDB3CC1C0C03C4AC8A93CD94F963C37BF853CB72E6F3C44DF563C0000803DC10F7C3DF1F0703D3870603DCDCC4C3D0317383D0AD7233DBCFD103D0000003D78FCE13C0CCEC73CD41FB13CD9899D3C9BA28C3CC10F7C3CA7C4623CCDCC4C3C88454A3D0CCE473DC1C0403D610B363D3FE8283DE8901A3DC1080C3DC10FFC3C78FCE13C8845CA3CE709B53CC337A23CB4A2913C6E12833C91976C3C812B563C0678423C0AD7233DC337223DD9891D3DDA4F163DCB3D0D3D6F12033DF1F0F03C62EBDB3C0CCEC73CE709B53C0AD7A33C8145943C8A4B863CD3A0733CC9675D3C34A6493C0317383CAB67073D8A4B063D6F12033DC10FFC3CB72EEF3C3870E03CA0B6D03CC1C0C03CD41FB13CC337A23C8145943CAB67873C404E773C76FC613CF9BC4E3C10693D3CE6D52D3C398EE33C78FCE13CC967DD3C812BD63CCDCCCC3CBCE4C13C610BB63C4AC8A93CD9899D3CB4A2913C8A4B863C404E773C398E633C5361513CC1C0403CB69A313C0AD7233CBAE4C13CBEC0C03C0E69BD3C0117B83CD21FB13C3EE8A83C08D89F3CD94F963C9BA28C3C6E12833CD3A0733C76FC613C5361513CBAE4413CF98C333CC355263CCD331A3C052FA73CC455A63C0AD7A33C0AD89F3CE8909A3C8145943CCB3D8D3C37BF853CC10F7C3C91976C3CC9675D3CF9BC4E3CC1C0403CF98C333C052F273CDFAA1B3CBCFD103CB4A2913CBCFD903C7A178F3CC1088C3C81F7873C6F12833C85187B3CB72E6F3CA7C4623C812B563C34A6493C10693D3CB69A313CC355263CDFAA1B3CB4A2113CDE3F083C0000803CFF007F3CC10F7C3C404E773CF1F0703C6539693C3870603C44DF563CCDCC4C3C0678423C0317383CE6D52D3C0AD7233CCD331A3CBCFD103CDE3F083C0000003CB4A2913CBCFD903C7A178F3CC1088C3C81F7873C6F12833C85187B3CB72E6F3CA7C4623C812B563C34A6493C10693D3CB69A313CC355263CDFAA1B3CB4A2113CDE3F083C052FA73CC455A63C0AD7A33C0AD89F3CE8909A3C8145943CCB3D8D3C37BF853CC10F7C3C91976C3CC9675D3CF9BC4E3CC1C0403CF98C333C052F273CDFAA1B3CBCFD103CBAE4C13CBEC0C03C0E69BD3C0117B83CD21FB13C3EE8A83C08D89F3CD94F963C9BA28C3C6E12833CD3A0733C76FC613C5361513CBAE4413CF98C333CC355263CCD331A3C398EE33C78FCE13CC967DD3C812BD63CCDCCCC3CBCE4C13C610BB63C4AC8A93CD9899D3CB4A2913C8A4B863C404E773C398E633C5361513CC1C0403CB69A313C0AD7233CAB67073D8A4B063D6F12033DC10FFC3CB72EEF3C3870E03CA0B6D03CC1C0C03CD41FB13CC337A23C8145943CAB67873C404E773C76FC613CF9BC4E3C10693D3CE6D52D3C0AD7233DC337223DD9891D3DDA4F163DCB3D0D3D6F12033DF1F0F03C62EBDB3C0CCEC73CE709B53C0AD7A33C8145943C8A4B863CD3A0733CC9675D3C34A6493C0317383C88454A3D0CCE473DC1C0403D610B363D3FE8283DE8901A3DC1080C3DC10FFC3C78FCE13C8845CA3CE709B53CC337A23CB4A2913C6E12833C91976C3C812B563C0678423C0000803DC10F7C3DF1F0703D3870603DCDCC4C3D0317383D0AD7233DBCFD103D0000003D78FCE13C0CCEC73CD41FB13CD9899D3C9BA28C3CC10F7C3CA7C4623CCDCC4C3C052FA73D0AD7A33DE8909A3DCB3D8D3DC10F7C3DC9675D3DC1C0403D052F273DBCFD103DC10FFC3C62EBDB3CC1C0C03C4AC8A93CD94F963C37BF853CB72E6F3C44DF563C398EE33DC967DD3DCDCCCC3D610BB63DD9899D3D8A4B863D398E633DC1C0403D0AD7233DC1080C3DF1F0F03CA0B6D03C610BB63C08D89F3CCB3D8D3C85187B3C3870603C0AD7233ED9891D3ECB3D0D3EF1F0F03D0CCEC73D0AD7A33D8A4B863DC9675D3D0317383DE8901A3D6F12033D3870E03CBCE4C13C3EE8A83C8145943C6F12833C6539693C0000803EF1F0703ECDCC4C3E0AD7233E0000003E0CCEC73DD9899D3DC10F7C3DCDCC4C3D3FE8283DCB3D0D3DB72EEF3CCDCCCC3CD21FB13CE8909A3C81F7873CF1F0703C398EE33ECDCCCC3ED9899D3E398E633E0AD7233EF1F0F03D610BB63DCB3D8D3D3870603D610B363DDA4F163DC10FFC3C812BD63C0117B83C0AD89F3CC1088C3C404E773C0000803FCDCC4C3F0000003FD9899D3ECDCC4C3ECB3D0D3ECDCCCC3DE8909A3DF1F0703DC1C0403DD9891D3D6F12033DC967DD3C0E69BD3C0AD7A33C7A178F3CC10F7C3C0000804000000040CDCC4C3FCDCCCC3EF1F0703ED9891D3EC967DD3D0AD7A33DC10F7C3D0CCE473DC337223D8A4B063D78FCE13CBEC0C03CC455A63CBCFD903CFF007F3C"> : tensor<32x17xf32>
    %cst_4 = stablehlo.constant dense<[0.000000e+00, 0.392699093, 0.785398185, 1.17809725, 1.57079637, 1.96349549, 2.3561945, 2.74889374, 3.14159274, 3.53429174, 3.92699099, 4.319690e+00, 4.71238899, 5.10508823, 5.49778748, 5.89048624, 6.28318548, 6.67588472, 7.06858348, 7.46128273, 7.85398197, 8.24668121, 8.639380e+00, 9.03207874, 9.42477798, 9.81747722, 10.2101765, 10.6028757, 10.995575, 11.3882732, 11.7809725, 12.1736717]> : tensor<32xf32>
    %cst_5 = stablehlo.constant dense<[0.000000e+00, 0.392699093, 0.785398185, 1.17809725, 1.57079637, 1.96349549, 2.3561945, 2.74889374, 3.14159274, 3.53429174, 3.92699099, 4.319690e+00, 4.71238899, 5.10508823, 5.49778748, 5.89048624, 6.28318548, 6.67588472, 7.06858348, 7.46128273, 7.85398197, 8.24668121, 8.639380e+00, 9.03207874, 9.42477798, 9.81747722, 10.2101765, 10.6028757, 10.995575, 11.3882732, 11.7809725, 12.1736717]> : tensor<32xf32>
    %c_6 = stablehlo.constant dense<0> : tensor<i32>
    %0:10 = stablehlo.while(%iterArg = %cst, %iterArg_9 = %c, %iterArg_10 = %cst_0, %iterArg_11 = %cst_1, %iterArg_12 = %cst_2, %iterArg_13 = %cst_3, %iterArg_14 = %c_6, %iterArg_15 = %arg2, %iterArg_16 = %arg0, %iterArg_17 = %arg1) : tensor<32xf32>, tensor<6xi32>, tensor<32xf32>, tensor<32x1xf32>, tensor<1x17xf32>, tensor<32x17xf32>, tensor<i32>, tensor<32x32x32x32xf32>, tensor<32x32xf32>, tensor<32x32xf32>
    cond {
      %c_18 = stablehlo.constant dense<128> : tensor<i32>
      %3 = stablehlo.compare  LT, %iterArg_14, %c_18,  SIGNED : (tensor<i32>, tensor<i32>) -> tensor<i1>
      stablehlo.return %3 : tensor<i1>
    } do {
      %3:3 = func.call @closed_call(%iterArg, %iterArg_9, %iterArg_10, %iterArg_11, %iterArg_12, %iterArg_13, %iterArg_15, %iterArg_16, %iterArg_17) : (tensor<32xf32>, tensor<6xi32>, tensor<32xf32>, tensor<32x1xf32>, tensor<1x17xf32>, tensor<32x17xf32>, tensor<32x32x32x32xf32>, tensor<32x32xf32>, tensor<32x32xf32>) -> (tensor<32x32x32x32xf32>, tensor<32x32xf32>, tensor<32x32xf32>)
      %c_18 = stablehlo.constant dense<1> : tensor<i32>
      %4 = stablehlo.add %iterArg_14, %c_18 : tensor<i32>
      stablehlo.return %iterArg, %iterArg_9, %iterArg_10, %iterArg_11, %iterArg_12, %iterArg_13, %4, %3#0, %3#1, %3#2 : tensor<32xf32>, tensor<6xi32>, tensor<32xf32>, tensor<32x1xf32>, tensor<1x17xf32>, tensor<32x17xf32>, tensor<i32>, tensor<32x32x32x32xf32>, tensor<32x32xf32>, tensor<32x32xf32>
    }
    %cst_7 = stablehlo.constant dense<6.400000e+00> : tensor<f32>
    %1 = stablehlo.add %arg4, %cst_7 : tensor<f32>
    %c_8 = stablehlo.constant dense<128> : tensor<i32>
    %2 = stablehlo.add %arg5, %c_8 : tensor<i32>
    return %cst_4, %cst_5, %cst, %cst_0, %cst_1, %cst_2, %cst_3, %c, %0#8, %0#9, %0#7, %arg3, %1, %2 : tensor<32xf32>, tensor<32xf32>, tensor<32xf32>, tensor<32xf32>, tensor<32x1xf32>, tensor<1x17xf32>, tensor<32x17xf32>, tensor<6xi32>, tensor<32x32xf32>, tensor<32x32xf32>, tensor<32x32x32x32xf32>, tensor<32x32xf32>, tensor<f32>, tensor<i32>
  }
  func.func private @closed_call(%arg0: tensor<32xf32>, %arg1: tensor<6xi32>, %arg2: tensor<32xf32>, %arg3: tensor<32x1xf32>, %arg4: tensor<1x17xf32>, %arg5: tensor<32x17xf32>, %arg6: tensor<32x32x32x32xf32>, %arg7: tensor<32x32xf32>, %arg8: tensor<32x32xf32>) -> (tensor<32x32x32x32xf32>, tensor<32x32xf32>, tensor<32x32xf32>) {
    %0 = stablehlo.broadcast_in_dim %arg0, dims = [1] : (tensor<32xf32>) -> tensor<1x32x1xf32>
    %1 = stablehlo.transpose %arg6, dims = [1, 2, 3, 0] : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
    %2 = stablehlo.reshape %1 : (tensor<32x32x32x32xf32>) -> tensor<32768x32xf32>
    %3 = stablehlo.broadcast_in_dim %0, dims = [0, 1, 2] : (tensor<1x32x1xf32>) -> tensor<32x32x32xf32>
    %4 = stablehlo.reshape %3 : (tensor<32x32x32xf32>) -> tensor<32768xf32>
    %cst = stablehlo.constant dense<2.500000e-02> : tensor<f32>
    %cst_0 = stablehlo.constant dense<0.392699093> : tensor<f32>
    %5 = call @advect_1d_vectorized(%2, %4, %cst, %cst_0, %arg1) : (tensor<32768x32xf32>, tensor<32768xf32>, tensor<f32>, tensor<f32>, tensor<6xi32>) -> tensor<32768x32xf32>
    %6 = stablehlo.reshape %5 : (tensor<32768x32xf32>) -> tensor<32x32x32x32xf32>
    %7 = stablehlo.transpose %6, dims = [3, 0, 1, 2] : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
    %8 = stablehlo.broadcast_in_dim %arg2, dims = [2] : (tensor<32xf32>) -> tensor<1x1x32xf32>
    %9 = stablehlo.transpose %7, dims = [0, 2, 3, 1] : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
    %10 = stablehlo.reshape %9 : (tensor<32x32x32x32xf32>) -> tensor<32768x32xf32>
    %11 = stablehlo.broadcast_in_dim %8, dims = [0, 1, 2] : (tensor<1x1x32xf32>) -> tensor<32x32x32xf32>
    %12 = stablehlo.reshape %11 : (tensor<32x32x32xf32>) -> tensor<32768xf32>
    %cst_1 = stablehlo.constant dense<2.500000e-02> : tensor<f32>
    %cst_2 = stablehlo.constant dense<0.392699093> : tensor<f32>
    %13 = call @advect_1d_vectorized(%10, %12, %cst_1, %cst_2, %arg1) : (tensor<32768x32xf32>, tensor<32768xf32>, tensor<f32>, tensor<f32>, tensor<6xi32>) -> tensor<32768x32xf32>
    %14 = stablehlo.reshape %13 : (tensor<32768x32xf32>) -> tensor<32x32x32x32xf32>
    %15 = stablehlo.transpose %14, dims = [0, 3, 1, 2] : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
    %cst_3 = stablehlo.constant dense<0.322580636> : tensor<f32>
    %cst_4 = stablehlo.constant dense<0.322580636> : tensor<f32>
    %16:4 = call @solve_poisson(%15, %arg3, %arg4, %arg5, %cst_3, %cst_4) : (tensor<32x32x32x32xf32>, tensor<32x1xf32>, tensor<1x17xf32>, tensor<32x17xf32>, tensor<f32>, tensor<f32>) -> (tensor<32x32xf32>, tensor<32x32xf32>, tensor<32x32xf32>, tensor<32x32xf32>)
    %17 = stablehlo.broadcast_in_dim %16#0, dims = [0, 1] : (tensor<32x32xf32>) -> tensor<32x32x1xf32>
    %18 = stablehlo.transpose %15, dims = [0, 1, 3, 2] : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
    %19 = stablehlo.reshape %18 : (tensor<32x32x32x32xf32>) -> tensor<32768x32xf32>
    %20 = stablehlo.broadcast_in_dim %17, dims = [0, 1, 2] : (tensor<32x32x1xf32>) -> tensor<32x32x32xf32>
    %21 = stablehlo.reshape %20 : (tensor<32x32x32xf32>) -> tensor<32768xf32>
    %cst_5 = stablehlo.constant dense<5.000000e-02> : tensor<f32>
    %cst_6 = stablehlo.constant dense<0.322580636> : tensor<f32>
    %22 = call @advect_1d_vectorized_59(%19, %21, %cst_5, %cst_6, %arg1) : (tensor<32768x32xf32>, tensor<32768xf32>, tensor<f32>, tensor<f32>, tensor<6xi32>) -> tensor<32768x32xf32>
    %23 = stablehlo.reshape %22 : (tensor<32768x32xf32>) -> tensor<32x32x32x32xf32>
    %24 = stablehlo.transpose %23, dims = [0, 1, 3, 2] : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
    %25 = stablehlo.broadcast_in_dim %16#1, dims = [0, 1] : (tensor<32x32xf32>) -> tensor<32x32x1xf32>
    %26 = stablehlo.reshape %24 : (tensor<32x32x32x32xf32>) -> tensor<32768x32xf32>
    %27 = stablehlo.broadcast_in_dim %25, dims = [0, 1, 2] : (tensor<32x32x1xf32>) -> tensor<32x32x32xf32>
    %28 = stablehlo.reshape %27 : (tensor<32x32x32xf32>) -> tensor<32768xf32>
    %cst_7 = stablehlo.constant dense<5.000000e-02> : tensor<f32>
    %cst_8 = stablehlo.constant dense<0.322580636> : tensor<f32>
    %29 = call @advect_1d_vectorized_59(%26, %28, %cst_7, %cst_8, %arg1) : (tensor<32768x32xf32>, tensor<32768xf32>, tensor<f32>, tensor<f32>, tensor<6xi32>) -> tensor<32768x32xf32>
    %30 = stablehlo.reshape %29 : (tensor<32768x32xf32>) -> tensor<32x32x32x32xf32>
    %31 = stablehlo.broadcast_in_dim %arg2, dims = [2] : (tensor<32xf32>) -> tensor<1x1x32xf32>
    %32 = stablehlo.transpose %30, dims = [0, 2, 3, 1] : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
    %33 = stablehlo.reshape %32 : (tensor<32x32x32x32xf32>) -> tensor<32768x32xf32>
    %34 = stablehlo.broadcast_in_dim %31, dims = [0, 1, 2] : (tensor<1x1x32xf32>) -> tensor<32x32x32xf32>
    %35 = stablehlo.reshape %34 : (tensor<32x32x32xf32>) -> tensor<32768xf32>
    %cst_9 = stablehlo.constant dense<2.500000e-02> : tensor<f32>
    %cst_10 = stablehlo.constant dense<0.392699093> : tensor<f32>
    %36 = call @advect_1d_vectorized(%33, %35, %cst_9, %cst_10, %arg1) : (tensor<32768x32xf32>, tensor<32768xf32>, tensor<f32>, tensor<f32>, tensor<6xi32>) -> tensor<32768x32xf32>
    %37 = stablehlo.reshape %36 : (tensor<32768x32xf32>) -> tensor<32x32x32x32xf32>
    %38 = stablehlo.transpose %37, dims = [0, 3, 1, 2] : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
    %39 = stablehlo.broadcast_in_dim %arg0, dims = [1] : (tensor<32xf32>) -> tensor<1x32x1xf32>
    %40 = stablehlo.transpose %38, dims = [1, 2, 3, 0] : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
    %41 = stablehlo.reshape %40 : (tensor<32x32x32x32xf32>) -> tensor<32768x32xf32>
    %42 = stablehlo.broadcast_in_dim %39, dims = [0, 1, 2] : (tensor<1x32x1xf32>) -> tensor<32x32x32xf32>
    %43 = stablehlo.reshape %42 : (tensor<32x32x32xf32>) -> tensor<32768xf32>
    %cst_11 = stablehlo.constant dense<2.500000e-02> : tensor<f32>
    %cst_12 = stablehlo.constant dense<0.392699093> : tensor<f32>
    %44 = call @advect_1d_vectorized(%41, %43, %cst_11, %cst_12, %arg1) : (tensor<32768x32xf32>, tensor<32768xf32>, tensor<f32>, tensor<f32>, tensor<6xi32>) -> tensor<32768x32xf32>
    %45 = stablehlo.reshape %44 : (tensor<32768x32xf32>) -> tensor<32x32x32x32xf32>
    %46 = stablehlo.transpose %45, dims = [3, 0, 1, 2] : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
    return %46, %16#2, %16#3 : tensor<32x32x32x32xf32>, tensor<32x32xf32>, tensor<32x32xf32>
  }
  func.func private @advect_1d_vectorized(%arg0: tensor<32768x32xf32>, %arg1: tensor<32768xf32>, %arg2: tensor<f32>, %arg3: tensor<f32>, %arg4: tensor<6xi32>) -> tensor<32768x32xf32> {
    %0 = stablehlo.iota dim = 0 : tensor<32xi32>
    %1 = stablehlo.broadcast_in_dim %arg1, dims = [0] : (tensor<32768xf32>) -> tensor<32768x1xf32>
    %2 = stablehlo.convert %arg2 : tensor<f32>
    %3 = stablehlo.broadcast_in_dim %2, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %4 = stablehlo.multiply %1, %3 : tensor<32768x1xf32>
    %5 = stablehlo.convert %arg3 : tensor<f32>
    %6 = stablehlo.broadcast_in_dim %5, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %7 = stablehlo.divide %4, %6 : tensor<32768x1xf32>
    %8 = stablehlo.floor %7 : tensor<32768x1xf32>
    %9 = stablehlo.subtract %7, %8 : tensor<32768x1xf32>
    %cst = stablehlo.constant dense<1.000000e+00> : tensor<f32>
    %10 = stablehlo.broadcast_in_dim %cst, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %11 = stablehlo.subtract %10, %9 : tensor<32768x1xf32>
    %12 = stablehlo.broadcast_in_dim %0, dims = [1] : (tensor<32xi32>) -> tensor<1x32xi32>
    %13 = stablehlo.convert %8 : (tensor<32768x1xf32>) -> tensor<32768x1xi32>
    %14 = stablehlo.broadcast_in_dim %12, dims = [0, 1] : (tensor<1x32xi32>) -> tensor<32768x32xi32>
    %15 = stablehlo.broadcast_in_dim %13, dims = [0, 1] : (tensor<32768x1xi32>) -> tensor<32768x32xi32>
    %16 = stablehlo.subtract %14, %15 : tensor<32768x32xi32>
    %c = stablehlo.constant dense<1> : tensor<i32>
    %17 = stablehlo.broadcast_in_dim %c, dims = [] : (tensor<i32>) -> tensor<32768x32xi32>
    %18 = stablehlo.subtract %16, %17 : tensor<32768x32xi32>
    %19 = stablehlo.broadcast_in_dim %18, dims = [0, 1] : (tensor<32768x32xi32>) -> tensor<32768x32x1xi32>
    %20 = stablehlo.broadcast_in_dim %arg4, dims = [2] : (tensor<6xi32>) -> tensor<1x1x6xi32>
    %21 = stablehlo.broadcast_in_dim %19, dims = [0, 1, 2] : (tensor<32768x32x1xi32>) -> tensor<32768x32x6xi32>
    %22 = stablehlo.broadcast_in_dim %20, dims = [0, 1, 2] : (tensor<1x1x6xi32>) -> tensor<32768x32x6xi32>
    %23 = stablehlo.add %21, %22 : tensor<32768x32x6xi32>
    %c_0 = stablehlo.constant dense<32> : tensor<i32>
    %24 = call @remainder(%23, %c_0) : (tensor<32768x32x6xi32>, tensor<i32>) -> tensor<32768x32x6xi32>
    %25 = stablehlo.iota dim = 0 : tensor<32768xi32>
    %26 = stablehlo.broadcast_in_dim %25, dims = [0] : (tensor<32768xi32>) -> tensor<32768x1x1xi32>
    %c_1 = stablehlo.constant dense<32> : tensor<i32>
    %27 = stablehlo.broadcast_in_dim %c_1, dims = [] : (tensor<i32>) -> tensor<32768x1x1xi32>
    %28 = stablehlo.multiply %26, %27 : tensor<32768x1x1xi32>
    %29 = stablehlo.broadcast_in_dim %28, dims = [0, 1, 2] : (tensor<32768x1x1xi32>) -> tensor<32768x32x6xi32>
    %30 = stablehlo.add %29, %24 : tensor<32768x32x6xi32>
    %31 = stablehlo.reshape %arg0 : (tensor<32768x32xf32>) -> tensor<1048576xf32>
    %32 = stablehlo.reshape %30 : (tensor<32768x32x6xi32>) -> tensor<6291456xi32>
    %c_2 = stablehlo.constant dense<0> : tensor<i32>
    %33 = stablehlo.broadcast_in_dim %c_2, dims = [] : (tensor<i32>) -> tensor<6291456xi32>
    %34 = stablehlo.compare  LT, %32, %33,  SIGNED : (tensor<6291456xi32>, tensor<6291456xi32>) -> tensor<6291456xi1>
    %c_3 = stablehlo.constant dense<1048576> : tensor<i32>
    %35 = stablehlo.broadcast_in_dim %c_3, dims = [] : (tensor<i32>) -> tensor<6291456xi32>
    %36 = stablehlo.add %32, %35 : tensor<6291456xi32>
    %37 = stablehlo.select %34, %36, %32 : tensor<6291456xi1>, tensor<6291456xi32>
    %38 = stablehlo.broadcast_in_dim %37, dims = [0] : (tensor<6291456xi32>) -> tensor<6291456x1xi32>
    %39 = "stablehlo.gather"(%31, %38) <{dimension_numbers = #stablehlo.gather<collapsed_slice_dims = [0], start_index_map = [0], index_vector_dim = 1>, indices_are_sorted = false, slice_sizes = array<i64: 1>}> : (tensor<1048576xf32>, tensor<6291456x1xi32>) -> tensor<6291456xf32>
    %40 = stablehlo.reshape %39 : (tensor<6291456xf32>) -> tensor<32768x32x6xf32>
    %41 = stablehlo.multiply %11, %11 : tensor<32768x1xf32>
    %42 = stablehlo.multiply %41, %11 : tensor<32768x1xf32>
    %43 = stablehlo.multiply %42, %11 : tensor<32768x1xf32>
    %44 = stablehlo.multiply %43, %11 : tensor<32768x1xf32>
    %cst_4 = stablehlo.constant dense<2.000000e+01> : tensor<f32>
    %45 = stablehlo.broadcast_in_dim %cst_4, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %46 = stablehlo.divide %11, %45 : tensor<32768x1xf32>
    %cst_5 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %47 = stablehlo.broadcast_in_dim %cst_5, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %48 = stablehlo.divide %41, %47 : tensor<32768x1xf32>
    %49 = stablehlo.subtract %46, %48 : tensor<32768x1xf32>
    %cst_6 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %50 = stablehlo.broadcast_in_dim %cst_6, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %51 = stablehlo.divide %42, %50 : tensor<32768x1xf32>
    %52 = stablehlo.subtract %49, %51 : tensor<32768x1xf32>
    %cst_7 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %53 = stablehlo.broadcast_in_dim %cst_7, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %54 = stablehlo.divide %43, %53 : tensor<32768x1xf32>
    %55 = stablehlo.add %52, %54 : tensor<32768x1xf32>
    %cst_8 = stablehlo.constant dense<1.200000e+02> : tensor<f32>
    %56 = stablehlo.broadcast_in_dim %cst_8, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %57 = stablehlo.divide %44, %56 : tensor<32768x1xf32>
    %58 = stablehlo.subtract %55, %57 : tensor<32768x1xf32>
    %cst_9 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
    %59 = stablehlo.broadcast_in_dim %cst_9, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %60 = stablehlo.divide %11, %59 : tensor<32768x1xf32>
    %61 = stablehlo.negate %60 : tensor<32768x1xf32>
    %cst_10 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
    %62 = stablehlo.broadcast_in_dim %cst_10, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %63 = stablehlo.multiply %62, %41 : tensor<32768x1xf32>
    %cst_11 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
    %64 = stablehlo.broadcast_in_dim %cst_11, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %65 = stablehlo.divide %63, %64 : tensor<32768x1xf32>
    %66 = stablehlo.add %61, %65 : tensor<32768x1xf32>
    %cst_12 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %67 = stablehlo.broadcast_in_dim %cst_12, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %68 = stablehlo.divide %42, %67 : tensor<32768x1xf32>
    %69 = stablehlo.subtract %66, %68 : tensor<32768x1xf32>
    %cst_13 = stablehlo.constant dense<6.000000e+00> : tensor<f32>
    %70 = stablehlo.broadcast_in_dim %cst_13, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %71 = stablehlo.divide %43, %70 : tensor<32768x1xf32>
    %72 = stablehlo.subtract %69, %71 : tensor<32768x1xf32>
    %cst_14 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %73 = stablehlo.broadcast_in_dim %cst_14, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %74 = stablehlo.divide %44, %73 : tensor<32768x1xf32>
    %75 = stablehlo.add %72, %74 : tensor<32768x1xf32>
    %cst_15 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
    %76 = stablehlo.broadcast_in_dim %cst_15, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %77 = stablehlo.divide %11, %76 : tensor<32768x1xf32>
    %cst_16 = stablehlo.constant dense<1.000000e+00> : tensor<f32>
    %78 = stablehlo.broadcast_in_dim %cst_16, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %79 = stablehlo.subtract %78, %77 : tensor<32768x1xf32>
    %cst_17 = stablehlo.constant dense<5.000000e+00> : tensor<f32>
    %80 = stablehlo.broadcast_in_dim %cst_17, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %81 = stablehlo.multiply %80, %41 : tensor<32768x1xf32>
    %cst_18 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
    %82 = stablehlo.broadcast_in_dim %cst_18, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %83 = stablehlo.divide %81, %82 : tensor<32768x1xf32>
    %84 = stablehlo.subtract %79, %83 : tensor<32768x1xf32>
    %cst_19 = stablehlo.constant dense<5.000000e+00> : tensor<f32>
    %85 = stablehlo.broadcast_in_dim %cst_19, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %86 = stablehlo.multiply %85, %42 : tensor<32768x1xf32>
    %cst_20 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
    %87 = stablehlo.broadcast_in_dim %cst_20, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %88 = stablehlo.divide %86, %87 : tensor<32768x1xf32>
    %89 = stablehlo.add %84, %88 : tensor<32768x1xf32>
    %cst_21 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
    %90 = stablehlo.broadcast_in_dim %cst_21, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %91 = stablehlo.divide %43, %90 : tensor<32768x1xf32>
    %92 = stablehlo.add %89, %91 : tensor<32768x1xf32>
    %cst_22 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
    %93 = stablehlo.broadcast_in_dim %cst_22, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %94 = stablehlo.divide %44, %93 : tensor<32768x1xf32>
    %95 = stablehlo.subtract %92, %94 : tensor<32768x1xf32>
    %cst_23 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
    %96 = stablehlo.broadcast_in_dim %cst_23, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %97 = stablehlo.multiply %96, %41 : tensor<32768x1xf32>
    %cst_24 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
    %98 = stablehlo.broadcast_in_dim %cst_24, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %99 = stablehlo.divide %97, %98 : tensor<32768x1xf32>
    %100 = stablehlo.add %11, %99 : tensor<32768x1xf32>
    %cst_25 = stablehlo.constant dense<7.000000e+00> : tensor<f32>
    %101 = stablehlo.broadcast_in_dim %cst_25, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %102 = stablehlo.multiply %101, %42 : tensor<32768x1xf32>
    %cst_26 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
    %103 = stablehlo.broadcast_in_dim %cst_26, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %104 = stablehlo.divide %102, %103 : tensor<32768x1xf32>
    %105 = stablehlo.subtract %100, %104 : tensor<32768x1xf32>
    %cst_27 = stablehlo.constant dense<6.000000e+00> : tensor<f32>
    %106 = stablehlo.broadcast_in_dim %cst_27, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %107 = stablehlo.divide %43, %106 : tensor<32768x1xf32>
    %108 = stablehlo.subtract %105, %107 : tensor<32768x1xf32>
    %cst_28 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
    %109 = stablehlo.broadcast_in_dim %cst_28, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %110 = stablehlo.divide %44, %109 : tensor<32768x1xf32>
    %111 = stablehlo.add %108, %110 : tensor<32768x1xf32>
    %cst_29 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
    %112 = stablehlo.broadcast_in_dim %cst_29, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %113 = stablehlo.divide %11, %112 : tensor<32768x1xf32>
    %114 = stablehlo.negate %113 : tensor<32768x1xf32>
    %cst_30 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %115 = stablehlo.broadcast_in_dim %cst_30, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %116 = stablehlo.divide %41, %115 : tensor<32768x1xf32>
    %117 = stablehlo.subtract %114, %116 : tensor<32768x1xf32>
    %cst_31 = stablehlo.constant dense<7.000000e+00> : tensor<f32>
    %118 = stablehlo.broadcast_in_dim %cst_31, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %119 = stablehlo.multiply %118, %42 : tensor<32768x1xf32>
    %cst_32 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %120 = stablehlo.broadcast_in_dim %cst_32, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %121 = stablehlo.divide %119, %120 : tensor<32768x1xf32>
    %122 = stablehlo.add %117, %121 : tensor<32768x1xf32>
    %cst_33 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %123 = stablehlo.broadcast_in_dim %cst_33, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %124 = stablehlo.divide %43, %123 : tensor<32768x1xf32>
    %125 = stablehlo.add %122, %124 : tensor<32768x1xf32>
    %cst_34 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %126 = stablehlo.broadcast_in_dim %cst_34, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %127 = stablehlo.divide %44, %126 : tensor<32768x1xf32>
    %128 = stablehlo.subtract %125, %127 : tensor<32768x1xf32>
    %cst_35 = stablehlo.constant dense<3.000000e+01> : tensor<f32>
    %129 = stablehlo.broadcast_in_dim %cst_35, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %130 = stablehlo.divide %11, %129 : tensor<32768x1xf32>
    %cst_36 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %131 = stablehlo.broadcast_in_dim %cst_36, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %132 = stablehlo.divide %42, %131 : tensor<32768x1xf32>
    %133 = stablehlo.subtract %130, %132 : tensor<32768x1xf32>
    %cst_37 = stablehlo.constant dense<1.200000e+02> : tensor<f32>
    %134 = stablehlo.broadcast_in_dim %cst_37, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %135 = stablehlo.divide %44, %134 : tensor<32768x1xf32>
    %136 = stablehlo.add %133, %135 : tensor<32768x1xf32>
    %137 = stablehlo.slice %40 [0:32768, 0:32, 0:1] : (tensor<32768x32x6xf32>) -> tensor<32768x32x1xf32>
    %138 = stablehlo.reshape %137 : (tensor<32768x32x1xf32>) -> tensor<32768x32xf32>
    %139 = stablehlo.broadcast_in_dim %58, dims = [0, 1] : (tensor<32768x1xf32>) -> tensor<32768x32xf32>
    %140 = stablehlo.multiply %139, %138 : tensor<32768x32xf32>
    %141 = stablehlo.slice %40 [0:32768, 0:32, 1:2] : (tensor<32768x32x6xf32>) -> tensor<32768x32x1xf32>
    %142 = stablehlo.reshape %141 : (tensor<32768x32x1xf32>) -> tensor<32768x32xf32>
    %143 = stablehlo.broadcast_in_dim %75, dims = [0, 1] : (tensor<32768x1xf32>) -> tensor<32768x32xf32>
    %144 = stablehlo.multiply %143, %142 : tensor<32768x32xf32>
    %145 = stablehlo.add %140, %144 : tensor<32768x32xf32>
    %146 = stablehlo.slice %40 [0:32768, 0:32, 2:3] : (tensor<32768x32x6xf32>) -> tensor<32768x32x1xf32>
    %147 = stablehlo.reshape %146 : (tensor<32768x32x1xf32>) -> tensor<32768x32xf32>
    %148 = stablehlo.broadcast_in_dim %95, dims = [0, 1] : (tensor<32768x1xf32>) -> tensor<32768x32xf32>
    %149 = stablehlo.multiply %148, %147 : tensor<32768x32xf32>
    %150 = stablehlo.add %145, %149 : tensor<32768x32xf32>
    %151 = stablehlo.slice %40 [0:32768, 0:32, 3:4] : (tensor<32768x32x6xf32>) -> tensor<32768x32x1xf32>
    %152 = stablehlo.reshape %151 : (tensor<32768x32x1xf32>) -> tensor<32768x32xf32>
    %153 = stablehlo.broadcast_in_dim %111, dims = [0, 1] : (tensor<32768x1xf32>) -> tensor<32768x32xf32>
    %154 = stablehlo.multiply %153, %152 : tensor<32768x32xf32>
    %155 = stablehlo.add %150, %154 : tensor<32768x32xf32>
    %156 = stablehlo.slice %40 [0:32768, 0:32, 4:5] : (tensor<32768x32x6xf32>) -> tensor<32768x32x1xf32>
    %157 = stablehlo.reshape %156 : (tensor<32768x32x1xf32>) -> tensor<32768x32xf32>
    %158 = stablehlo.broadcast_in_dim %128, dims = [0, 1] : (tensor<32768x1xf32>) -> tensor<32768x32xf32>
    %159 = stablehlo.multiply %158, %157 : tensor<32768x32xf32>
    %160 = stablehlo.add %155, %159 : tensor<32768x32xf32>
    %161 = stablehlo.slice %40 [0:32768, 0:32, 5:6] : (tensor<32768x32x6xf32>) -> tensor<32768x32x1xf32>
    %162 = stablehlo.reshape %161 : (tensor<32768x32x1xf32>) -> tensor<32768x32xf32>
    %163 = stablehlo.broadcast_in_dim %136, dims = [0, 1] : (tensor<32768x1xf32>) -> tensor<32768x32xf32>
    %164 = stablehlo.multiply %163, %162 : tensor<32768x32xf32>
    %165 = stablehlo.add %160, %164 : tensor<32768x32xf32>
    return %165 : tensor<32768x32xf32>
  }
  func.func private @remainder(%arg0: tensor<32768x32x6xi32>, %arg1: tensor<i32>) -> tensor<32768x32x6xi32> {
    %0 = stablehlo.convert %arg1 : tensor<i32>
    %c = stablehlo.constant dense<0> : tensor<i32>
    %1 = stablehlo.compare  EQ, %0, %c,  SIGNED : (tensor<i32>, tensor<i32>) -> tensor<i1>
    %c_0 = stablehlo.constant dense<1> : tensor<i32>
    %2 = call @_where(%1, %c_0, %0) : (tensor<i1>, tensor<i32>, tensor<i32>) -> tensor<i32>
    %3 = stablehlo.broadcast_in_dim %2, dims = [] : (tensor<i32>) -> tensor<32768x32x6xi32>
    %4 = stablehlo.remainder %arg0, %3 : tensor<32768x32x6xi32>
    %c_1 = stablehlo.constant dense<0> : tensor<i32>
    %5 = stablehlo.broadcast_in_dim %c_1, dims = [] : (tensor<i32>) -> tensor<32768x32x6xi32>
    %6 = stablehlo.compare  NE, %4, %5,  SIGNED : (tensor<32768x32x6xi32>, tensor<32768x32x6xi32>) -> tensor<32768x32x6xi1>
    %c_2 = stablehlo.constant dense<0> : tensor<i32>
    %7 = stablehlo.broadcast_in_dim %c_2, dims = [] : (tensor<i32>) -> tensor<32768x32x6xi32>
    %8 = stablehlo.compare  LT, %4, %7,  SIGNED : (tensor<32768x32x6xi32>, tensor<32768x32x6xi32>) -> tensor<32768x32x6xi1>
    %c_3 = stablehlo.constant dense<0> : tensor<i32>
    %9 = stablehlo.compare  LT, %2, %c_3,  SIGNED : (tensor<i32>, tensor<i32>) -> tensor<i1>
    %10 = stablehlo.broadcast_in_dim %9, dims = [] : (tensor<i1>) -> tensor<32768x32x6xi1>
    %11 = stablehlo.compare  NE, %8, %10,  UNSIGNED : (tensor<32768x32x6xi1>, tensor<32768x32x6xi1>) -> tensor<32768x32x6xi1>
    %12 = stablehlo.and %11, %6 : tensor<32768x32x6xi1>
    %13 = stablehlo.broadcast_in_dim %2, dims = [] : (tensor<i32>) -> tensor<32768x32x6xi32>
    %14 = stablehlo.add %4, %13 : tensor<32768x32x6xi32>
    %15 = stablehlo.select %12, %14, %4 : tensor<32768x32x6xi1>, tensor<32768x32x6xi32>
    return %15 : tensor<32768x32x6xi32>
  }
  func.func private @_where(%arg0: tensor<i1>, %arg1: tensor<i32>, %arg2: tensor<i32>) -> tensor<i32> {
    %0 = stablehlo.select %arg0, %arg1, %arg2 : tensor<i1>, tensor<i32>
    return %0 : tensor<i32>
  }
  func.func private @solve_poisson(%arg0: tensor<32x32x32x32xf32>, %arg1: tensor<32x1xf32>, %arg2: tensor<1x17xf32>, %arg3: tensor<32x17xf32>, %arg4: tensor<f32>, %arg5: tensor<f32>) -> (tensor<32x32xf32>, tensor<32x32xf32>, tensor<32x32xf32>, tensor<32x32xf32>) {
    %cst = stablehlo.constant dense<0.000000e+00> : tensor<f32>
    %0 = stablehlo.reduce(%arg0 init: %cst) applies stablehlo.add across dimensions = [2, 3] : (tensor<32x32x32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
    %1 = stablehlo.convert %arg4 : tensor<f32>
    %2 = stablehlo.broadcast_in_dim %1, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
    %3 = stablehlo.multiply %0, %2 : tensor<32x32xf32>
    %4 = stablehlo.convert %arg5 : tensor<f32>
    %5 = stablehlo.broadcast_in_dim %4, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
    %6 = stablehlo.multiply %3, %5 : tensor<32x32xf32>
    %cst_0 = stablehlo.constant dense<1.000000e+00> : tensor<f32>
    %7 = stablehlo.broadcast_in_dim %cst_0, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
    %8 = stablehlo.subtract %6, %7 : tensor<32x32xf32>
    %9 = call @fft(%8) : (tensor<32x32xf32>) -> tensor<32x17xcomplex<f32>>
    %10 = stablehlo.convert %arg3 : (tensor<32x17xf32>) -> tensor<32x17xcomplex<f32>>
    %11 = stablehlo.multiply %9, %10 : tensor<32x17xcomplex<f32>>
    %12 = call @fft_48(%11) : (tensor<32x17xcomplex<f32>>) -> tensor<32x32xf32>
    %13 = stablehlo.convert %arg1 : (tensor<32x1xf32>) -> tensor<32x1xcomplex<f32>>
    %cst_1 = stablehlo.constant dense<(-0.000000e+00,-1.000000e+00)> : tensor<complex<f32>>
    %14 = stablehlo.broadcast_in_dim %cst_1, dims = [] : (tensor<complex<f32>>) -> tensor<32x1xcomplex<f32>>
    %15 = stablehlo.multiply %14, %13 : tensor<32x1xcomplex<f32>>
    %16 = stablehlo.broadcast_in_dim %15, dims = [0, 1] : (tensor<32x1xcomplex<f32>>) -> tensor<32x17xcomplex<f32>>
    %17 = stablehlo.multiply %16, %11 : tensor<32x17xcomplex<f32>>
    %18 = stablehlo.convert %arg2 : (tensor<1x17xf32>) -> tensor<1x17xcomplex<f32>>
    %cst_2 = stablehlo.constant dense<(-0.000000e+00,-1.000000e+00)> : tensor<complex<f32>>
    %19 = stablehlo.broadcast_in_dim %cst_2, dims = [] : (tensor<complex<f32>>) -> tensor<1x17xcomplex<f32>>
    %20 = stablehlo.multiply %19, %18 : tensor<1x17xcomplex<f32>>
    %21 = stablehlo.broadcast_in_dim %20, dims = [0, 1] : (tensor<1x17xcomplex<f32>>) -> tensor<32x17xcomplex<f32>>
    %22 = stablehlo.multiply %21, %11 : tensor<32x17xcomplex<f32>>
    %23 = call @fft_48(%17) : (tensor<32x17xcomplex<f32>>) -> tensor<32x32xf32>
    %24 = call @fft_48(%22) : (tensor<32x17xcomplex<f32>>) -> tensor<32x32xf32>
    return %23, %24, %8, %12 : tensor<32x32xf32>, tensor<32x32xf32>, tensor<32x32xf32>, tensor<32x32xf32>
  }
  func.func private @fft(%arg0: tensor<32x32xf32>) -> tensor<32x17xcomplex<f32>> {
    %0 = stablehlo.fft %arg0, type =  RFFT, length = [32, 32] : (tensor<32x32xf32>) -> tensor<32x17xcomplex<f32>>
    return %0 : tensor<32x17xcomplex<f32>>
  }
  func.func private @fft_48(%arg0: tensor<32x17xcomplex<f32>>) -> tensor<32x32xf32> {
    %0 = stablehlo.fft %arg0, type =  IRFFT, length = [32, 32] : (tensor<32x17xcomplex<f32>>) -> tensor<32x32xf32>
    return %0 : tensor<32x32xf32>
  }
  func.func private @advect_1d_vectorized_59(%arg0: tensor<32768x32xf32>, %arg1: tensor<32768xf32>, %arg2: tensor<f32>, %arg3: tensor<f32>, %arg4: tensor<6xi32>) -> tensor<32768x32xf32> {
    %0 = stablehlo.iota dim = 0 : tensor<32xi32>
    %1 = stablehlo.broadcast_in_dim %arg1, dims = [0] : (tensor<32768xf32>) -> tensor<32768x1xf32>
    %2 = stablehlo.convert %arg2 : tensor<f32>
    %3 = stablehlo.broadcast_in_dim %2, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %4 = stablehlo.multiply %1, %3 : tensor<32768x1xf32>
    %5 = stablehlo.convert %arg3 : tensor<f32>
    %6 = stablehlo.broadcast_in_dim %5, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %7 = stablehlo.divide %4, %6 : tensor<32768x1xf32>
    %8 = stablehlo.floor %7 : tensor<32768x1xf32>
    %9 = stablehlo.subtract %7, %8 : tensor<32768x1xf32>
    %cst = stablehlo.constant dense<1.000000e+00> : tensor<f32>
    %10 = stablehlo.broadcast_in_dim %cst, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %11 = stablehlo.subtract %10, %9 : tensor<32768x1xf32>
    %12 = stablehlo.broadcast_in_dim %0, dims = [1] : (tensor<32xi32>) -> tensor<1x32xi32>
    %13 = stablehlo.convert %8 : (tensor<32768x1xf32>) -> tensor<32768x1xi32>
    %14 = stablehlo.broadcast_in_dim %12, dims = [0, 1] : (tensor<1x32xi32>) -> tensor<32768x32xi32>
    %15 = stablehlo.broadcast_in_dim %13, dims = [0, 1] : (tensor<32768x1xi32>) -> tensor<32768x32xi32>
    %16 = stablehlo.subtract %14, %15 : tensor<32768x32xi32>
    %c = stablehlo.constant dense<1> : tensor<i32>
    %17 = stablehlo.broadcast_in_dim %c, dims = [] : (tensor<i32>) -> tensor<32768x32xi32>
    %18 = stablehlo.subtract %16, %17 : tensor<32768x32xi32>
    %19 = stablehlo.broadcast_in_dim %18, dims = [0, 1] : (tensor<32768x32xi32>) -> tensor<32768x32x1xi32>
    %20 = stablehlo.broadcast_in_dim %arg4, dims = [2] : (tensor<6xi32>) -> tensor<1x1x6xi32>
    %21 = stablehlo.broadcast_in_dim %19, dims = [0, 1, 2] : (tensor<32768x32x1xi32>) -> tensor<32768x32x6xi32>
    %22 = stablehlo.broadcast_in_dim %20, dims = [0, 1, 2] : (tensor<1x1x6xi32>) -> tensor<32768x32x6xi32>
    %23 = stablehlo.add %21, %22 : tensor<32768x32x6xi32>
    %c_0 = stablehlo.constant dense<0> : tensor<i32>
    %24 = stablehlo.broadcast_in_dim %c_0, dims = [] : (tensor<i32>) -> tensor<32768x32x6xi32>
    %25 = stablehlo.compare  GE, %23, %24,  SIGNED : (tensor<32768x32x6xi32>, tensor<32768x32x6xi32>) -> tensor<32768x32x6xi1>
    %c_1 = stablehlo.constant dense<32> : tensor<i32>
    %26 = stablehlo.broadcast_in_dim %c_1, dims = [] : (tensor<i32>) -> tensor<32768x32x6xi32>
    %27 = stablehlo.compare  LT, %23, %26,  SIGNED : (tensor<32768x32x6xi32>, tensor<32768x32x6xi32>) -> tensor<32768x32x6xi1>
    %28 = stablehlo.and %25, %27 : tensor<32768x32x6xi1>
    %c_2 = stablehlo.constant dense<0> : tensor<i32>
    %c_3 = stablehlo.constant dense<31> : tensor<i32>
    %29 = call @clip(%23, %c_2, %c_3) : (tensor<32768x32x6xi32>, tensor<i32>, tensor<i32>) -> tensor<32768x32x6xi32>
    %30 = stablehlo.iota dim = 0 : tensor<32768xi32>
    %31 = stablehlo.broadcast_in_dim %30, dims = [0] : (tensor<32768xi32>) -> tensor<32768x1x1xi32>
    %c_4 = stablehlo.constant dense<32> : tensor<i32>
    %32 = stablehlo.broadcast_in_dim %c_4, dims = [] : (tensor<i32>) -> tensor<32768x1x1xi32>
    %33 = stablehlo.multiply %31, %32 : tensor<32768x1x1xi32>
    %34 = stablehlo.broadcast_in_dim %33, dims = [0, 1, 2] : (tensor<32768x1x1xi32>) -> tensor<32768x32x6xi32>
    %35 = stablehlo.add %34, %29 : tensor<32768x32x6xi32>
    %36 = stablehlo.reshape %arg0 : (tensor<32768x32xf32>) -> tensor<1048576xf32>
    %37 = stablehlo.reshape %35 : (tensor<32768x32x6xi32>) -> tensor<6291456xi32>
    %c_5 = stablehlo.constant dense<0> : tensor<i32>
    %38 = stablehlo.broadcast_in_dim %c_5, dims = [] : (tensor<i32>) -> tensor<6291456xi32>
    %39 = stablehlo.compare  LT, %37, %38,  SIGNED : (tensor<6291456xi32>, tensor<6291456xi32>) -> tensor<6291456xi1>
    %c_6 = stablehlo.constant dense<1048576> : tensor<i32>
    %40 = stablehlo.broadcast_in_dim %c_6, dims = [] : (tensor<i32>) -> tensor<6291456xi32>
    %41 = stablehlo.add %37, %40 : tensor<6291456xi32>
    %42 = stablehlo.select %39, %41, %37 : tensor<6291456xi1>, tensor<6291456xi32>
    %43 = stablehlo.broadcast_in_dim %42, dims = [0] : (tensor<6291456xi32>) -> tensor<6291456x1xi32>
    %44 = "stablehlo.gather"(%36, %43) <{dimension_numbers = #stablehlo.gather<collapsed_slice_dims = [0], start_index_map = [0], index_vector_dim = 1>, indices_are_sorted = false, slice_sizes = array<i64: 1>}> : (tensor<1048576xf32>, tensor<6291456x1xi32>) -> tensor<6291456xf32>
    %45 = stablehlo.reshape %44 : (tensor<6291456xf32>) -> tensor<32768x32x6xf32>
    %cst_7 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
    %46 = call @_where_60(%28, %45, %cst_7) : (tensor<32768x32x6xi1>, tensor<32768x32x6xf32>, tensor<f32>) -> tensor<32768x32x6xf32>
    %47 = stablehlo.multiply %11, %11 : tensor<32768x1xf32>
    %48 = stablehlo.multiply %47, %11 : tensor<32768x1xf32>
    %49 = stablehlo.multiply %48, %11 : tensor<32768x1xf32>
    %50 = stablehlo.multiply %49, %11 : tensor<32768x1xf32>
    %cst_8 = stablehlo.constant dense<2.000000e+01> : tensor<f32>
    %51 = stablehlo.broadcast_in_dim %cst_8, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %52 = stablehlo.divide %11, %51 : tensor<32768x1xf32>
    %cst_9 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %53 = stablehlo.broadcast_in_dim %cst_9, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %54 = stablehlo.divide %47, %53 : tensor<32768x1xf32>
    %55 = stablehlo.subtract %52, %54 : tensor<32768x1xf32>
    %cst_10 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %56 = stablehlo.broadcast_in_dim %cst_10, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %57 = stablehlo.divide %48, %56 : tensor<32768x1xf32>
    %58 = stablehlo.subtract %55, %57 : tensor<32768x1xf32>
    %cst_11 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %59 = stablehlo.broadcast_in_dim %cst_11, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %60 = stablehlo.divide %49, %59 : tensor<32768x1xf32>
    %61 = stablehlo.add %58, %60 : tensor<32768x1xf32>
    %cst_12 = stablehlo.constant dense<1.200000e+02> : tensor<f32>
    %62 = stablehlo.broadcast_in_dim %cst_12, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %63 = stablehlo.divide %50, %62 : tensor<32768x1xf32>
    %64 = stablehlo.subtract %61, %63 : tensor<32768x1xf32>
    %cst_13 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
    %65 = stablehlo.broadcast_in_dim %cst_13, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %66 = stablehlo.divide %11, %65 : tensor<32768x1xf32>
    %67 = stablehlo.negate %66 : tensor<32768x1xf32>
    %cst_14 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
    %68 = stablehlo.broadcast_in_dim %cst_14, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %69 = stablehlo.multiply %68, %47 : tensor<32768x1xf32>
    %cst_15 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
    %70 = stablehlo.broadcast_in_dim %cst_15, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %71 = stablehlo.divide %69, %70 : tensor<32768x1xf32>
    %72 = stablehlo.add %67, %71 : tensor<32768x1xf32>
    %cst_16 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %73 = stablehlo.broadcast_in_dim %cst_16, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %74 = stablehlo.divide %48, %73 : tensor<32768x1xf32>
    %75 = stablehlo.subtract %72, %74 : tensor<32768x1xf32>
    %cst_17 = stablehlo.constant dense<6.000000e+00> : tensor<f32>
    %76 = stablehlo.broadcast_in_dim %cst_17, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %77 = stablehlo.divide %49, %76 : tensor<32768x1xf32>
    %78 = stablehlo.subtract %75, %77 : tensor<32768x1xf32>
    %cst_18 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %79 = stablehlo.broadcast_in_dim %cst_18, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %80 = stablehlo.divide %50, %79 : tensor<32768x1xf32>
    %81 = stablehlo.add %78, %80 : tensor<32768x1xf32>
    %cst_19 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
    %82 = stablehlo.broadcast_in_dim %cst_19, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %83 = stablehlo.divide %11, %82 : tensor<32768x1xf32>
    %cst_20 = stablehlo.constant dense<1.000000e+00> : tensor<f32>
    %84 = stablehlo.broadcast_in_dim %cst_20, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %85 = stablehlo.subtract %84, %83 : tensor<32768x1xf32>
    %cst_21 = stablehlo.constant dense<5.000000e+00> : tensor<f32>
    %86 = stablehlo.broadcast_in_dim %cst_21, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %87 = stablehlo.multiply %86, %47 : tensor<32768x1xf32>
    %cst_22 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
    %88 = stablehlo.broadcast_in_dim %cst_22, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %89 = stablehlo.divide %87, %88 : tensor<32768x1xf32>
    %90 = stablehlo.subtract %85, %89 : tensor<32768x1xf32>
    %cst_23 = stablehlo.constant dense<5.000000e+00> : tensor<f32>
    %91 = stablehlo.broadcast_in_dim %cst_23, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %92 = stablehlo.multiply %91, %48 : tensor<32768x1xf32>
    %cst_24 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
    %93 = stablehlo.broadcast_in_dim %cst_24, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %94 = stablehlo.divide %92, %93 : tensor<32768x1xf32>
    %95 = stablehlo.add %90, %94 : tensor<32768x1xf32>
    %cst_25 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
    %96 = stablehlo.broadcast_in_dim %cst_25, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %97 = stablehlo.divide %49, %96 : tensor<32768x1xf32>
    %98 = stablehlo.add %95, %97 : tensor<32768x1xf32>
    %cst_26 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
    %99 = stablehlo.broadcast_in_dim %cst_26, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %100 = stablehlo.divide %50, %99 : tensor<32768x1xf32>
    %101 = stablehlo.subtract %98, %100 : tensor<32768x1xf32>
    %cst_27 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
    %102 = stablehlo.broadcast_in_dim %cst_27, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %103 = stablehlo.multiply %102, %47 : tensor<32768x1xf32>
    %cst_28 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
    %104 = stablehlo.broadcast_in_dim %cst_28, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %105 = stablehlo.divide %103, %104 : tensor<32768x1xf32>
    %106 = stablehlo.add %11, %105 : tensor<32768x1xf32>
    %cst_29 = stablehlo.constant dense<7.000000e+00> : tensor<f32>
    %107 = stablehlo.broadcast_in_dim %cst_29, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %108 = stablehlo.multiply %107, %48 : tensor<32768x1xf32>
    %cst_30 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
    %109 = stablehlo.broadcast_in_dim %cst_30, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %110 = stablehlo.divide %108, %109 : tensor<32768x1xf32>
    %111 = stablehlo.subtract %106, %110 : tensor<32768x1xf32>
    %cst_31 = stablehlo.constant dense<6.000000e+00> : tensor<f32>
    %112 = stablehlo.broadcast_in_dim %cst_31, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %113 = stablehlo.divide %49, %112 : tensor<32768x1xf32>
    %114 = stablehlo.subtract %111, %113 : tensor<32768x1xf32>
    %cst_32 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
    %115 = stablehlo.broadcast_in_dim %cst_32, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %116 = stablehlo.divide %50, %115 : tensor<32768x1xf32>
    %117 = stablehlo.add %114, %116 : tensor<32768x1xf32>
    %cst_33 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
    %118 = stablehlo.broadcast_in_dim %cst_33, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %119 = stablehlo.divide %11, %118 : tensor<32768x1xf32>
    %120 = stablehlo.negate %119 : tensor<32768x1xf32>
    %cst_34 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %121 = stablehlo.broadcast_in_dim %cst_34, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %122 = stablehlo.divide %47, %121 : tensor<32768x1xf32>
    %123 = stablehlo.subtract %120, %122 : tensor<32768x1xf32>
    %cst_35 = stablehlo.constant dense<7.000000e+00> : tensor<f32>
    %124 = stablehlo.broadcast_in_dim %cst_35, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %125 = stablehlo.multiply %124, %48 : tensor<32768x1xf32>
    %cst_36 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %126 = stablehlo.broadcast_in_dim %cst_36, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %127 = stablehlo.divide %125, %126 : tensor<32768x1xf32>
    %128 = stablehlo.add %123, %127 : tensor<32768x1xf32>
    %cst_37 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %129 = stablehlo.broadcast_in_dim %cst_37, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %130 = stablehlo.divide %49, %129 : tensor<32768x1xf32>
    %131 = stablehlo.add %128, %130 : tensor<32768x1xf32>
    %cst_38 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %132 = stablehlo.broadcast_in_dim %cst_38, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %133 = stablehlo.divide %50, %132 : tensor<32768x1xf32>
    %134 = stablehlo.subtract %131, %133 : tensor<32768x1xf32>
    %cst_39 = stablehlo.constant dense<3.000000e+01> : tensor<f32>
    %135 = stablehlo.broadcast_in_dim %cst_39, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %136 = stablehlo.divide %11, %135 : tensor<32768x1xf32>
    %cst_40 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
    %137 = stablehlo.broadcast_in_dim %cst_40, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %138 = stablehlo.divide %48, %137 : tensor<32768x1xf32>
    %139 = stablehlo.subtract %136, %138 : tensor<32768x1xf32>
    %cst_41 = stablehlo.constant dense<1.200000e+02> : tensor<f32>
    %140 = stablehlo.broadcast_in_dim %cst_41, dims = [] : (tensor<f32>) -> tensor<32768x1xf32>
    %141 = stablehlo.divide %50, %140 : tensor<32768x1xf32>
    %142 = stablehlo.add %139, %141 : tensor<32768x1xf32>
    %143 = stablehlo.slice %46 [0:32768, 0:32, 0:1] : (tensor<32768x32x6xf32>) -> tensor<32768x32x1xf32>
    %144 = stablehlo.reshape %143 : (tensor<32768x32x1xf32>) -> tensor<32768x32xf32>
    %145 = stablehlo.broadcast_in_dim %64, dims = [0, 1] : (tensor<32768x1xf32>) -> tensor<32768x32xf32>
    %146 = stablehlo.multiply %145, %144 : tensor<32768x32xf32>
    %147 = stablehlo.slice %46 [0:32768, 0:32, 1:2] : (tensor<32768x32x6xf32>) -> tensor<32768x32x1xf32>
    %148 = stablehlo.reshape %147 : (tensor<32768x32x1xf32>) -> tensor<32768x32xf32>
    %149 = stablehlo.broadcast_in_dim %81, dims = [0, 1] : (tensor<32768x1xf32>) -> tensor<32768x32xf32>
    %150 = stablehlo.multiply %149, %148 : tensor<32768x32xf32>
    %151 = stablehlo.add %146, %150 : tensor<32768x32xf32>
    %152 = stablehlo.slice %46 [0:32768, 0:32, 2:3] : (tensor<32768x32x6xf32>) -> tensor<32768x32x1xf32>
    %153 = stablehlo.reshape %152 : (tensor<32768x32x1xf32>) -> tensor<32768x32xf32>
    %154 = stablehlo.broadcast_in_dim %101, dims = [0, 1] : (tensor<32768x1xf32>) -> tensor<32768x32xf32>
    %155 = stablehlo.multiply %154, %153 : tensor<32768x32xf32>
    %156 = stablehlo.add %151, %155 : tensor<32768x32xf32>
    %157 = stablehlo.slice %46 [0:32768, 0:32, 3:4] : (tensor<32768x32x6xf32>) -> tensor<32768x32x1xf32>
    %158 = stablehlo.reshape %157 : (tensor<32768x32x1xf32>) -> tensor<32768x32xf32>
    %159 = stablehlo.broadcast_in_dim %117, dims = [0, 1] : (tensor<32768x1xf32>) -> tensor<32768x32xf32>
    %160 = stablehlo.multiply %159, %158 : tensor<32768x32xf32>
    %161 = stablehlo.add %156, %160 : tensor<32768x32xf32>
    %162 = stablehlo.slice %46 [0:32768, 0:32, 4:5] : (tensor<32768x32x6xf32>) -> tensor<32768x32x1xf32>
    %163 = stablehlo.reshape %162 : (tensor<32768x32x1xf32>) -> tensor<32768x32xf32>
    %164 = stablehlo.broadcast_in_dim %134, dims = [0, 1] : (tensor<32768x1xf32>) -> tensor<32768x32xf32>
    %165 = stablehlo.multiply %164, %163 : tensor<32768x32xf32>
    %166 = stablehlo.add %161, %165 : tensor<32768x32xf32>
    %167 = stablehlo.slice %46 [0:32768, 0:32, 5:6] : (tensor<32768x32x6xf32>) -> tensor<32768x32x1xf32>
    %168 = stablehlo.reshape %167 : (tensor<32768x32x1xf32>) -> tensor<32768x32xf32>
    %169 = stablehlo.broadcast_in_dim %142, dims = [0, 1] : (tensor<32768x1xf32>) -> tensor<32768x32xf32>
    %170 = stablehlo.multiply %169, %168 : tensor<32768x32xf32>
    %171 = stablehlo.add %166, %170 : tensor<32768x32xf32>
    return %171 : tensor<32768x32xf32>
  }
  func.func private @clip(%arg0: tensor<32768x32x6xi32>, %arg1: tensor<i32>, %arg2: tensor<i32>) -> tensor<32768x32x6xi32> {
    %0 = stablehlo.convert %arg1 : tensor<i32>
    %1 = stablehlo.broadcast_in_dim %0, dims = [] : (tensor<i32>) -> tensor<32768x32x6xi32>
    %2 = stablehlo.maximum %1, %arg0 : tensor<32768x32x6xi32>
    %3 = stablehlo.convert %arg2 : tensor<i32>
    %4 = stablehlo.broadcast_in_dim %3, dims = [] : (tensor<i32>) -> tensor<32768x32x6xi32>
    %5 = stablehlo.minimum %4, %2 : tensor<32768x32x6xi32>
    return %5 : tensor<32768x32x6xi32>
  }
  func.func private @_where_60(%arg0: tensor<32768x32x6xi1>, %arg1: tensor<32768x32x6xf32>, %arg2: tensor<f32>) -> tensor<32768x32x6xf32> {
    %0 = stablehlo.convert %arg2 : tensor<f32>
    %1 = stablehlo.broadcast_in_dim %0, dims = [] : (tensor<f32>) -> tensor<32768x32x6xf32>
    %2 = stablehlo.select %arg0, %arg1, %1 : tensor<32768x32x6xi1>, tensor<32768x32x6xf32>
    return %2 : tensor<32768x32x6xf32>
  }
}
