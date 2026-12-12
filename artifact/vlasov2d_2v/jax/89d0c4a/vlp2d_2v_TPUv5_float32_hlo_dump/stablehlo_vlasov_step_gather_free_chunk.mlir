module @jit_run_chunk attributes {mhlo.num_partitions = 1 : i32, mhlo.num_replicas = 1 : i32} {
  func.func public @main(%arg0: tensor<32x32xf32>, %arg1: tensor<32x32xf32>, %arg2: tensor<32x32x32x32xf32>, %arg3: tensor<32x32xf32>, %arg4: tensor<f32>, %arg5: tensor<i32>) -> (tensor<32xf32> {jax.result_info = "result[0][0]"}, tensor<32xf32> {jax.result_info = "result[0][1]"}, tensor<32xf32> {jax.result_info = "result[0][2]"}, tensor<32xf32> {jax.result_info = "result[0][3]"}, tensor<32x1xf32> {jax.result_info = "result[0][4]"}, tensor<1x17xf32> {jax.result_info = "result[0][5]"}, tensor<32x17xf32> {jax.result_info = "result[0][6]"}, tensor<6xi32> {jax.result_info = "result[0][7]"}, tensor<32x32xf32> {jax.result_info = "result[1][0]"}, tensor<32x32xf32> {jax.result_info = "result[1][1]"}, tensor<32x32x32x32xf32> {jax.result_info = "result[2][0]"}, tensor<32x32xf32> {jax.result_info = "result[2][1]"}, tensor<f32> {jax.result_info = "result[3]"}, tensor<i32> {jax.result_info = "result[4]"}) {
    %cst = stablehlo.constant dense<[0.681690097, 0.702226221, 0.722762346, 0.74329847, 0.763834595, 0.78437072, 0.804906845, 0.825442969, 0.845979094, 0.866515159, 0.887051344, 0.907587468, 0.928123593, 0.948659658, 0.969195842, 0.989731907, 0.0102680512, 0.0308041684, 0.0513402857, 0.071876429, 0.0924125239, 0.112948641, 0.133484781, 0.154020905, 0.174557015, 0.19509314, 0.21562925, 0.236165375, 0.256701529, 0.277237624, 0.297773719, 0.318309873]> : tensor<32xf32>
    %cst_0 = stablehlo.constant dense<[0.681690097, 0.702226221, 0.722762346, 0.74329847, 0.763834595, 0.78437072, 0.804906845, 0.825442969, 0.845979094, 0.866515159, 0.887051344, 0.907587468, 0.928123593, 0.948659658, 0.969195842, 0.989731907, 0.0102680512, 0.0308041684, 0.0513402857, 0.071876429, 0.0924125239, 0.112948641, 0.133484781, 0.154020905, 0.174557015, 0.19509314, 0.21562925, 0.236165375, 0.256701529, 0.277237624, 0.297773719, 0.318309873]> : tensor<32xf32>
    %cst_1 = stablehlo.constant dense<[[0.000000e+00], [5.000000e-01], [1.000000e+00], [1.49999988], [2.000000e+00], [2.500000e+00], [2.99999976], [3.500000e+00], [4.000000e+00], [4.500000e+00], [5.000000e+00], [5.500000e+00], [5.99999952], [6.49999952], [7.000000e+00], [7.500000e+00], [-8.000000e+00], [-7.500000e+00], [-7.000000e+00], [-6.49999952], [-5.99999952], [-5.500000e+00], [-5.000000e+00], [-4.500000e+00], [-4.000000e+00], [-3.500000e+00], [-2.99999976], [-2.500000e+00], [-2.000000e+00], [-1.49999988], [-1.000000e+00], [-5.000000e-01]]> : tensor<32x1xf32>
    %cst_2 = stablehlo.constant dense<[[0.000000e+00, 5.000000e-01, 1.000000e+00, 1.49999988, 2.000000e+00, 2.500000e+00, 2.99999976, 3.500000e+00, 4.000000e+00, 4.500000e+00, 5.000000e+00, 5.500000e+00, 5.99999952, 6.49999952, 7.000000e+00, 7.500000e+00, 8.000000e+00]]> : tensor<1x17xf32>
    %cst_3 = stablehlo.constant dense<"0x00000000000080400000803F3B8EE33E0000803E0AD7233E3B8EE33D062FA73D0000803D89454A3D0AD7233DAB67073D3B8EE33CBEE4C13C062FA73CB4A2913C0000803C0000804000000040CDCC4C3FCFCCCC3EF1F0703ED9891D3ECA67DD3D0AD7A33DC10F7C3D0CCE473DC337223D8A4B063D7AFCE13CC3C0C03CC455A63CBCFD903CFF007F3C0000803FCDCC4C3F0000003FDA899D3ECDCC4C3ECB3D0D3ECFCCCC3DE8909A3DF1F0703DC1C0403DD9891D3D6F12033DCA67DD3C1269BD3C0AD7A33C7A178F3CC10F7C3C3B8EE33ECFCCCC3EDA899D3E3B8E633E0AD7233EF1F0F03D620BB63DCB3D8D3D3970603D610B363DDB4F163DC10FFC3C822BD63C0517B83C0AD89F3CC1088C3C3F4E773C0000803EF1F0703ECDCC4C3E0AD7233E0000003E0CCEC73DDA899D3DC10F7C3DCDCC4C3D3FE8283DCB3D0D3DB72EEF3CCFCCCC3CD61FB13CE8909A3C80F7873CF1F0703C0AD7233ED9891D3ECB3D0D3EF1F0F03D0CCEC73D0AD7A33D8B4B863DC9675D3D0317383DE8901A3D6F12033D3970E03CBDE4C13C41E8A83C8045943C6F12833C6539693C3B8EE33DCA67DD3DCFCCCC3D620BB63DDA899D3D8B4B863D3B8E633DC1C0403D0AD7233DC1080C3DF1F0F03CA0B6D03C620BB63C0BD89F3CCB3D8D3C85187B3C3970603C062FA73D0AD7A33DE8909A3DCB3D8D3DC10F7C3DC9675D3DC1C0403D062F273DBCFD103DC10FFC3C62EBDB3CC1C0C03C4BC8A93CDC4F963C37BF853CB72E6F3C44DF563C0000803DC10F7C3DF1F0703D3970603DCDCC4C3D0317383D0AD7233DBCFD103D0000003D78FCE13C0CCEC73CD31FB13CDA899D3C9DA28C3CC10F7C3CA7C4623CCDCC4C3C89454A3D0CCE473DC1C0403D610B363D3FE8283DE8901A3DC1080C3DC10FFC3C78FCE13C8945CA3CE709B53CC337A23CB4A2913C7012833C92976C3C812B563C0678423C0AD7233DC337223DD9891D3DDB4F163DCB3D0D3D6F12033DF1F0F03C62EBDB3C0CCEC73CE709B53C0AD7A33C8045943C8B4B863CD7A0733CC9675D3C35A6493C0317383CAB67073D8A4B063D6F12033DC10FFC3CB72EEF3C3970E03CA0B6D03CC1C0C03CD31FB13CC337A23C8045943CAB67873C3F4E773C7AFC613CF9BC4E3C10693D3CE6D52D3C3B8EE33C7AFCE13CCA67DD3C822BD63CCFCCCC3CBDE4C13C620BB63C4BC8A93CDA899D3CB4A2913C8B4B863C3F4E773C3B8E633C5761513CC1C0403CB59A313C0AD7233CBEE4C13CC3C0C03C1269BD3C0517B83CD61FB13C41E8A83C0BD89F3CDC4F963C9DA28C3C7012833CD7A0733C7AFC613C5761513CBEE4413CFB8C333CC555263CCE331A3C062FA73CC455A63C0AD7A33C0AD89F3CE8909A3C8045943CCB3D8D3C37BF853CC10F7C3C92976C3CC9675D3CF9BC4E3CC1C0403CFB8C333C062F273CDFAA1B3CBCFD103CB4A2913CBCFD903C7A178F3CC1088C3C80F7873C6F12833C85187B3CB72E6F3CA7C4623C812B563C35A6493C10693D3CB59A313CC555263CDFAA1B3CB4A2113CDD3F083C0000803CFF007F3CC10F7C3C3F4E773CF1F0703C6539693C3970603C44DF563CCDCC4C3C0678423C0317383CE6D52D3C0AD7233CCE331A3CBCFD103CDD3F083C0000003CB4A2913CBCFD903C7A178F3CC1088C3C80F7873C6F12833C85187B3CB72E6F3CA7C4623C812B563C35A6493C10693D3CB59A313CC555263CDFAA1B3CB4A2113CDD3F083C062FA73CC455A63C0AD7A33C0AD89F3CE8909A3C8045943CCB3D8D3C37BF853CC10F7C3C92976C3CC9675D3CF9BC4E3CC1C0403CFB8C333C062F273CDFAA1B3CBCFD103CBEE4C13CC3C0C03C1269BD3C0517B83CD61FB13C41E8A83C0BD89F3CDC4F963C9DA28C3C7012833CD7A0733C7AFC613C5761513CBEE4413CFB8C333CC555263CCE331A3C3B8EE33C7AFCE13CCA67DD3C822BD63CCFCCCC3CBDE4C13C620BB63C4BC8A93CDA899D3CB4A2913C8B4B863C3F4E773C3B8E633C5761513CC1C0403CB59A313C0AD7233CAB67073D8A4B063D6F12033DC10FFC3CB72EEF3C3970E03CA0B6D03CC1C0C03CD31FB13CC337A23C8045943CAB67873C3F4E773C7AFC613CF9BC4E3C10693D3CE6D52D3C0AD7233DC337223DD9891D3DDB4F163DCB3D0D3D6F12033DF1F0F03C62EBDB3C0CCEC73CE709B53C0AD7A33C8045943C8B4B863CD7A0733CC9675D3C35A6493C0317383C89454A3D0CCE473DC1C0403D610B363D3FE8283DE8901A3DC1080C3DC10FFC3C78FCE13C8945CA3CE709B53CC337A23CB4A2913C7012833C92976C3C812B563C0678423C0000803DC10F7C3DF1F0703D3970603DCDCC4C3D0317383D0AD7233DBCFD103D0000003D78FCE13C0CCEC73CD31FB13CDA899D3C9DA28C3CC10F7C3CA7C4623CCDCC4C3C062FA73D0AD7A33DE8909A3DCB3D8D3DC10F7C3DC9675D3DC1C0403D062F273DBCFD103DC10FFC3C62EBDB3CC1C0C03C4BC8A93CDC4F963C37BF853CB72E6F3C44DF563C3B8EE33DCA67DD3DCFCCCC3D620BB63DDA899D3D8B4B863D3B8E633DC1C0403D0AD7233DC1080C3DF1F0F03CA0B6D03C620BB63C0BD89F3CCB3D8D3C85187B3C3970603C0AD7233ED9891D3ECB3D0D3EF1F0F03D0CCEC73D0AD7A33D8B4B863DC9675D3D0317383DE8901A3D6F12033D3970E03CBDE4C13C41E8A83C8045943C6F12833C6539693C0000803EF1F0703ECDCC4C3E0AD7233E0000003E0CCEC73DDA899D3DC10F7C3DCDCC4C3D3FE8283DCB3D0D3DB72EEF3CCFCCCC3CD61FB13CE8909A3C80F7873CF1F0703C3B8EE33ECFCCCC3EDA899D3E3B8E633E0AD7233EF1F0F03D620BB63DCB3D8D3D3970603D610B363DDB4F163DC10FFC3C822BD63C0517B83C0AD89F3CC1088C3C3F4E773C0000803FCDCC4C3F0000003FDA899D3ECDCC4C3ECB3D0D3ECFCCCC3DE8909A3DF1F0703DC1C0403DD9891D3D6F12033DCA67DD3C1269BD3C0AD7A33C7A178F3CC10F7C3C0000804000000040CDCC4C3FCFCCCC3EF1F0703ED9891D3ECA67DD3D0AD7A33DC10F7C3D0CCE473DC337223D8A4B063D7AFCE13CC3C0C03CC455A63CBCFD903CFF007F3C"> : tensor<32x17xf32>
    %cst_4 = stablehlo.constant dense<[0.000000e+00, 0.392699093, 0.785398185, 1.17809725, 1.57079637, 1.96349549, 2.3561945, 2.74889374, 3.14159274, 3.53429174, 3.92699099, 4.319690e+00, 4.71238899, 5.10508823, 5.49778748, 5.89048624, 6.28318548, 6.67588472, 7.06858348, 7.46128273, 7.85398197, 8.24668121, 8.639380e+00, 9.03207874, 9.42477798, 9.81747722, 10.2101765, 10.6028757, 10.995575, 11.3882732, 11.7809725, 12.1736717]> : tensor<32xf32>
    %cst_5 = stablehlo.constant dense<[0.000000e+00, 0.392699093, 0.785398185, 1.17809725, 1.57079637, 1.96349549, 2.3561945, 2.74889374, 3.14159274, 3.53429174, 3.92699099, 4.319690e+00, 4.71238899, 5.10508823, 5.49778748, 5.89048624, 6.28318548, 6.67588472, 7.06858348, 7.46128273, 7.85398197, 8.24668121, 8.639380e+00, 9.03207874, 9.42477798, 9.81747722, 10.2101765, 10.6028757, 10.995575, 11.3882732, 11.7809725, 12.1736717]> : tensor<32xf32>
    %cst_6 = stablehlo.constant dense<[-5.000000e+00, -4.67741966, -4.35483837, -4.03225803, -3.7096777, -3.38709712, -3.06451607, -2.74193525, -2.41935492, -2.09677458, -1.77419376, -1.45161271, -1.12903225, -0.806451797, -0.483870983, -0.161290407, 0.161290169, 0.483870745, 0.80645132, 1.12903225, 1.45161259, 1.77419317, 2.0967741, 2.41935468, 2.74193525, 3.06451583, 3.38709641, 3.70967722, 4.03225803, 4.35483837, 4.67741871, 5.000000e+00]> : tensor<32xf32>
    %cst_7 = stablehlo.constant dense<[-5.000000e+00, -4.67741966, -4.35483837, -4.03225803, -3.7096777, -3.38709712, -3.06451607, -2.74193525, -2.41935492, -2.09677458, -1.77419376, -1.45161271, -1.12903225, -0.806451797, -0.483870983, -0.161290407, 0.161290169, 0.483870745, 0.80645132, 1.12903225, 1.45161259, 1.77419317, 2.0967741, 2.41935468, 2.74193525, 3.06451583, 3.38709641, 3.70967722, 4.03225803, 4.35483837, 4.67741871, 5.000000e+00]> : tensor<32xf32>
    %c = stablehlo.constant dense<[-2, -1, 0, 1, 2, 3]> : tensor<6xi32>
    %c_8 = stablehlo.constant dense<0> : tensor<i32>
    %0:9 = stablehlo.while(%iterArg = %cst, %iterArg_11 = %cst_0, %iterArg_12 = %cst_1, %iterArg_13 = %cst_2, %iterArg_14 = %cst_3, %iterArg_15 = %c_8, %iterArg_16 = %arg2, %iterArg_17 = %arg0, %iterArg_18 = %arg1) : tensor<32xf32>, tensor<32xf32>, tensor<32x1xf32>, tensor<1x17xf32>, tensor<32x17xf32>, tensor<i32>, tensor<32x32x32x32xf32>, tensor<32x32xf32>, tensor<32x32xf32>
    cond {
      %c_19 = stablehlo.constant dense<3> : tensor<i32>
      %3 = stablehlo.compare LT, %iterArg_15, %c_19, SIGNED : (tensor<i32>, tensor<i32>) -> tensor<i1>
      stablehlo.return %3 : tensor<i1>
    } do {
      %3 = stablehlo.multiply %iterArg, %iterArg : tensor<32xf32>
      %4 = stablehlo.multiply %3, %iterArg : tensor<32xf32>
      %5 = stablehlo.multiply %4, %iterArg : tensor<32xf32>
      %6 = stablehlo.multiply %5, %iterArg : tensor<32xf32>
      %cst_19 = stablehlo.constant dense<2.000000e+01> : tensor<f32>
      %7 = stablehlo.broadcast_in_dim %cst_19, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %8 = stablehlo.divide %iterArg, %7 : tensor<32xf32>
      %cst_20 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %9 = stablehlo.broadcast_in_dim %cst_20, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %10 = stablehlo.divide %3, %9 : tensor<32xf32>
      %11 = stablehlo.subtract %8, %10 : tensor<32xf32>
      %cst_21 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %12 = stablehlo.broadcast_in_dim %cst_21, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %13 = stablehlo.divide %4, %12 : tensor<32xf32>
      %14 = stablehlo.subtract %11, %13 : tensor<32xf32>
      %cst_22 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %15 = stablehlo.broadcast_in_dim %cst_22, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %16 = stablehlo.divide %5, %15 : tensor<32xf32>
      %17 = stablehlo.add %14, %16 : tensor<32xf32>
      %cst_23 = stablehlo.constant dense<1.200000e+02> : tensor<f32>
      %18 = stablehlo.broadcast_in_dim %cst_23, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %19 = stablehlo.divide %6, %18 : tensor<32xf32>
      %20 = stablehlo.subtract %17, %19 : tensor<32xf32>
      %cst_24 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
      %21 = stablehlo.broadcast_in_dim %cst_24, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %22 = stablehlo.divide %iterArg, %21 : tensor<32xf32>
      %23 = stablehlo.negate %22 : tensor<32xf32>
      %cst_25 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
      %24 = stablehlo.broadcast_in_dim %cst_25, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %25 = stablehlo.multiply %24, %3 : tensor<32xf32>
      %cst_26 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
      %26 = stablehlo.broadcast_in_dim %cst_26, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %27 = stablehlo.divide %25, %26 : tensor<32xf32>
      %28 = stablehlo.add %23, %27 : tensor<32xf32>
      %cst_27 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %29 = stablehlo.broadcast_in_dim %cst_27, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %30 = stablehlo.divide %4, %29 : tensor<32xf32>
      %31 = stablehlo.subtract %28, %30 : tensor<32xf32>
      %cst_28 = stablehlo.constant dense<6.000000e+00> : tensor<f32>
      %32 = stablehlo.broadcast_in_dim %cst_28, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %33 = stablehlo.divide %5, %32 : tensor<32xf32>
      %34 = stablehlo.subtract %31, %33 : tensor<32xf32>
      %cst_29 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %35 = stablehlo.broadcast_in_dim %cst_29, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %36 = stablehlo.divide %6, %35 : tensor<32xf32>
      %37 = stablehlo.add %34, %36 : tensor<32xf32>
      %cst_30 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
      %38 = stablehlo.broadcast_in_dim %cst_30, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %39 = stablehlo.divide %iterArg, %38 : tensor<32xf32>
      %cst_31 = stablehlo.constant dense<1.000000e+00> : tensor<f32>
      %40 = stablehlo.broadcast_in_dim %cst_31, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %41 = stablehlo.subtract %40, %39 : tensor<32xf32>
      %cst_32 = stablehlo.constant dense<5.000000e+00> : tensor<f32>
      %42 = stablehlo.broadcast_in_dim %cst_32, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %43 = stablehlo.multiply %42, %3 : tensor<32xf32>
      %cst_33 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
      %44 = stablehlo.broadcast_in_dim %cst_33, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %45 = stablehlo.divide %43, %44 : tensor<32xf32>
      %46 = stablehlo.subtract %41, %45 : tensor<32xf32>
      %cst_34 = stablehlo.constant dense<5.000000e+00> : tensor<f32>
      %47 = stablehlo.broadcast_in_dim %cst_34, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %48 = stablehlo.multiply %47, %4 : tensor<32xf32>
      %cst_35 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %49 = stablehlo.broadcast_in_dim %cst_35, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %50 = stablehlo.divide %48, %49 : tensor<32xf32>
      %51 = stablehlo.add %46, %50 : tensor<32xf32>
      %cst_36 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
      %52 = stablehlo.broadcast_in_dim %cst_36, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %53 = stablehlo.divide %5, %52 : tensor<32xf32>
      %54 = stablehlo.add %51, %53 : tensor<32xf32>
      %cst_37 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %55 = stablehlo.broadcast_in_dim %cst_37, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %56 = stablehlo.divide %6, %55 : tensor<32xf32>
      %57 = stablehlo.subtract %54, %56 : tensor<32xf32>
      %cst_38 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
      %58 = stablehlo.broadcast_in_dim %cst_38, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %59 = stablehlo.multiply %58, %3 : tensor<32xf32>
      %cst_39 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
      %60 = stablehlo.broadcast_in_dim %cst_39, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %61 = stablehlo.divide %59, %60 : tensor<32xf32>
      %62 = stablehlo.add %iterArg, %61 : tensor<32xf32>
      %cst_40 = stablehlo.constant dense<7.000000e+00> : tensor<f32>
      %63 = stablehlo.broadcast_in_dim %cst_40, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %64 = stablehlo.multiply %63, %4 : tensor<32xf32>
      %cst_41 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %65 = stablehlo.broadcast_in_dim %cst_41, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %66 = stablehlo.divide %64, %65 : tensor<32xf32>
      %67 = stablehlo.subtract %62, %66 : tensor<32xf32>
      %cst_42 = stablehlo.constant dense<6.000000e+00> : tensor<f32>
      %68 = stablehlo.broadcast_in_dim %cst_42, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %69 = stablehlo.divide %5, %68 : tensor<32xf32>
      %70 = stablehlo.subtract %67, %69 : tensor<32xf32>
      %cst_43 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %71 = stablehlo.broadcast_in_dim %cst_43, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %72 = stablehlo.divide %6, %71 : tensor<32xf32>
      %73 = stablehlo.add %70, %72 : tensor<32xf32>
      %cst_44 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
      %74 = stablehlo.broadcast_in_dim %cst_44, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %75 = stablehlo.divide %iterArg, %74 : tensor<32xf32>
      %76 = stablehlo.negate %75 : tensor<32xf32>
      %cst_45 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %77 = stablehlo.broadcast_in_dim %cst_45, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %78 = stablehlo.divide %3, %77 : tensor<32xf32>
      %79 = stablehlo.subtract %76, %78 : tensor<32xf32>
      %cst_46 = stablehlo.constant dense<7.000000e+00> : tensor<f32>
      %80 = stablehlo.broadcast_in_dim %cst_46, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %81 = stablehlo.multiply %80, %4 : tensor<32xf32>
      %cst_47 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %82 = stablehlo.broadcast_in_dim %cst_47, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %83 = stablehlo.divide %81, %82 : tensor<32xf32>
      %84 = stablehlo.add %79, %83 : tensor<32xf32>
      %cst_48 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %85 = stablehlo.broadcast_in_dim %cst_48, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %86 = stablehlo.divide %5, %85 : tensor<32xf32>
      %87 = stablehlo.add %84, %86 : tensor<32xf32>
      %cst_49 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %88 = stablehlo.broadcast_in_dim %cst_49, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %89 = stablehlo.divide %6, %88 : tensor<32xf32>
      %90 = stablehlo.subtract %87, %89 : tensor<32xf32>
      %cst_50 = stablehlo.constant dense<3.000000e+01> : tensor<f32>
      %91 = stablehlo.broadcast_in_dim %cst_50, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %92 = stablehlo.divide %iterArg, %91 : tensor<32xf32>
      %cst_51 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %93 = stablehlo.broadcast_in_dim %cst_51, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %94 = stablehlo.divide %4, %93 : tensor<32xf32>
      %95 = stablehlo.subtract %92, %94 : tensor<32xf32>
      %cst_52 = stablehlo.constant dense<1.200000e+02> : tensor<f32>
      %96 = stablehlo.broadcast_in_dim %cst_52, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %97 = stablehlo.divide %6, %96 : tensor<32xf32>
      %98 = stablehlo.add %95, %97 : tensor<32xf32>
      %99 = stablehlo.broadcast_in_dim %20, dims = [1] : (tensor<32xf32>) -> tensor<1x32xf32>
      %100 = stablehlo.broadcast_in_dim %37, dims = [1] : (tensor<32xf32>) -> tensor<1x32xf32>
      %101 = stablehlo.broadcast_in_dim %57, dims = [1] : (tensor<32xf32>) -> tensor<1x32xf32>
      %102 = stablehlo.broadcast_in_dim %73, dims = [1] : (tensor<32xf32>) -> tensor<1x32xf32>
      %103 = stablehlo.broadcast_in_dim %90, dims = [1] : (tensor<32xf32>) -> tensor<1x32xf32>
      %104 = stablehlo.broadcast_in_dim %98, dims = [1] : (tensor<32xf32>) -> tensor<1x32xf32>
      %105 = stablehlo.concatenate %99, %100, %101, %102, %103, %104, dim = 0 : (tensor<1x32xf32>, tensor<1x32xf32>, tensor<1x32xf32>, tensor<1x32xf32>, tensor<1x32xf32>, tensor<1x32xf32>) -> tensor<6x32xf32>
      %106 = stablehlo.multiply %iterArg_11, %iterArg_11 : tensor<32xf32>
      %107 = stablehlo.multiply %106, %iterArg_11 : tensor<32xf32>
      %108 = stablehlo.multiply %107, %iterArg_11 : tensor<32xf32>
      %109 = stablehlo.multiply %108, %iterArg_11 : tensor<32xf32>
      %cst_53 = stablehlo.constant dense<2.000000e+01> : tensor<f32>
      %110 = stablehlo.broadcast_in_dim %cst_53, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %111 = stablehlo.divide %iterArg_11, %110 : tensor<32xf32>
      %cst_54 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %112 = stablehlo.broadcast_in_dim %cst_54, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %113 = stablehlo.divide %106, %112 : tensor<32xf32>
      %114 = stablehlo.subtract %111, %113 : tensor<32xf32>
      %cst_55 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %115 = stablehlo.broadcast_in_dim %cst_55, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %116 = stablehlo.divide %107, %115 : tensor<32xf32>
      %117 = stablehlo.subtract %114, %116 : tensor<32xf32>
      %cst_56 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %118 = stablehlo.broadcast_in_dim %cst_56, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %119 = stablehlo.divide %108, %118 : tensor<32xf32>
      %120 = stablehlo.add %117, %119 : tensor<32xf32>
      %cst_57 = stablehlo.constant dense<1.200000e+02> : tensor<f32>
      %121 = stablehlo.broadcast_in_dim %cst_57, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %122 = stablehlo.divide %109, %121 : tensor<32xf32>
      %123 = stablehlo.subtract %120, %122 : tensor<32xf32>
      %cst_58 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
      %124 = stablehlo.broadcast_in_dim %cst_58, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %125 = stablehlo.divide %iterArg_11, %124 : tensor<32xf32>
      %126 = stablehlo.negate %125 : tensor<32xf32>
      %cst_59 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
      %127 = stablehlo.broadcast_in_dim %cst_59, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %128 = stablehlo.multiply %127, %106 : tensor<32xf32>
      %cst_60 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
      %129 = stablehlo.broadcast_in_dim %cst_60, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %130 = stablehlo.divide %128, %129 : tensor<32xf32>
      %131 = stablehlo.add %126, %130 : tensor<32xf32>
      %cst_61 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %132 = stablehlo.broadcast_in_dim %cst_61, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %133 = stablehlo.divide %107, %132 : tensor<32xf32>
      %134 = stablehlo.subtract %131, %133 : tensor<32xf32>
      %cst_62 = stablehlo.constant dense<6.000000e+00> : tensor<f32>
      %135 = stablehlo.broadcast_in_dim %cst_62, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %136 = stablehlo.divide %108, %135 : tensor<32xf32>
      %137 = stablehlo.subtract %134, %136 : tensor<32xf32>
      %cst_63 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %138 = stablehlo.broadcast_in_dim %cst_63, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %139 = stablehlo.divide %109, %138 : tensor<32xf32>
      %140 = stablehlo.add %137, %139 : tensor<32xf32>
      %cst_64 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
      %141 = stablehlo.broadcast_in_dim %cst_64, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %142 = stablehlo.divide %iterArg_11, %141 : tensor<32xf32>
      %cst_65 = stablehlo.constant dense<1.000000e+00> : tensor<f32>
      %143 = stablehlo.broadcast_in_dim %cst_65, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %144 = stablehlo.subtract %143, %142 : tensor<32xf32>
      %cst_66 = stablehlo.constant dense<5.000000e+00> : tensor<f32>
      %145 = stablehlo.broadcast_in_dim %cst_66, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %146 = stablehlo.multiply %145, %106 : tensor<32xf32>
      %cst_67 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
      %147 = stablehlo.broadcast_in_dim %cst_67, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %148 = stablehlo.divide %146, %147 : tensor<32xf32>
      %149 = stablehlo.subtract %144, %148 : tensor<32xf32>
      %cst_68 = stablehlo.constant dense<5.000000e+00> : tensor<f32>
      %150 = stablehlo.broadcast_in_dim %cst_68, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %151 = stablehlo.multiply %150, %107 : tensor<32xf32>
      %cst_69 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %152 = stablehlo.broadcast_in_dim %cst_69, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %153 = stablehlo.divide %151, %152 : tensor<32xf32>
      %154 = stablehlo.add %149, %153 : tensor<32xf32>
      %cst_70 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
      %155 = stablehlo.broadcast_in_dim %cst_70, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %156 = stablehlo.divide %108, %155 : tensor<32xf32>
      %157 = stablehlo.add %154, %156 : tensor<32xf32>
      %cst_71 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %158 = stablehlo.broadcast_in_dim %cst_71, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %159 = stablehlo.divide %109, %158 : tensor<32xf32>
      %160 = stablehlo.subtract %157, %159 : tensor<32xf32>
      %cst_72 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
      %161 = stablehlo.broadcast_in_dim %cst_72, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %162 = stablehlo.multiply %161, %106 : tensor<32xf32>
      %cst_73 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
      %163 = stablehlo.broadcast_in_dim %cst_73, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %164 = stablehlo.divide %162, %163 : tensor<32xf32>
      %165 = stablehlo.add %iterArg_11, %164 : tensor<32xf32>
      %cst_74 = stablehlo.constant dense<7.000000e+00> : tensor<f32>
      %166 = stablehlo.broadcast_in_dim %cst_74, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %167 = stablehlo.multiply %166, %107 : tensor<32xf32>
      %cst_75 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %168 = stablehlo.broadcast_in_dim %cst_75, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %169 = stablehlo.divide %167, %168 : tensor<32xf32>
      %170 = stablehlo.subtract %165, %169 : tensor<32xf32>
      %cst_76 = stablehlo.constant dense<6.000000e+00> : tensor<f32>
      %171 = stablehlo.broadcast_in_dim %cst_76, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %172 = stablehlo.divide %108, %171 : tensor<32xf32>
      %173 = stablehlo.subtract %170, %172 : tensor<32xf32>
      %cst_77 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %174 = stablehlo.broadcast_in_dim %cst_77, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %175 = stablehlo.divide %109, %174 : tensor<32xf32>
      %176 = stablehlo.add %173, %175 : tensor<32xf32>
      %cst_78 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
      %177 = stablehlo.broadcast_in_dim %cst_78, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %178 = stablehlo.divide %iterArg_11, %177 : tensor<32xf32>
      %179 = stablehlo.negate %178 : tensor<32xf32>
      %cst_79 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %180 = stablehlo.broadcast_in_dim %cst_79, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %181 = stablehlo.divide %106, %180 : tensor<32xf32>
      %182 = stablehlo.subtract %179, %181 : tensor<32xf32>
      %cst_80 = stablehlo.constant dense<7.000000e+00> : tensor<f32>
      %183 = stablehlo.broadcast_in_dim %cst_80, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %184 = stablehlo.multiply %183, %107 : tensor<32xf32>
      %cst_81 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %185 = stablehlo.broadcast_in_dim %cst_81, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %186 = stablehlo.divide %184, %185 : tensor<32xf32>
      %187 = stablehlo.add %182, %186 : tensor<32xf32>
      %cst_82 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %188 = stablehlo.broadcast_in_dim %cst_82, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %189 = stablehlo.divide %108, %188 : tensor<32xf32>
      %190 = stablehlo.add %187, %189 : tensor<32xf32>
      %cst_83 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %191 = stablehlo.broadcast_in_dim %cst_83, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %192 = stablehlo.divide %109, %191 : tensor<32xf32>
      %193 = stablehlo.subtract %190, %192 : tensor<32xf32>
      %cst_84 = stablehlo.constant dense<3.000000e+01> : tensor<f32>
      %194 = stablehlo.broadcast_in_dim %cst_84, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %195 = stablehlo.divide %iterArg_11, %194 : tensor<32xf32>
      %cst_85 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %196 = stablehlo.broadcast_in_dim %cst_85, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %197 = stablehlo.divide %107, %196 : tensor<32xf32>
      %198 = stablehlo.subtract %195, %197 : tensor<32xf32>
      %cst_86 = stablehlo.constant dense<1.200000e+02> : tensor<f32>
      %199 = stablehlo.broadcast_in_dim %cst_86, dims = [] : (tensor<f32>) -> tensor<32xf32>
      %200 = stablehlo.divide %109, %199 : tensor<32xf32>
      %201 = stablehlo.add %198, %200 : tensor<32xf32>
      %202 = stablehlo.broadcast_in_dim %123, dims = [1] : (tensor<32xf32>) -> tensor<1x32xf32>
      %203 = stablehlo.broadcast_in_dim %140, dims = [1] : (tensor<32xf32>) -> tensor<1x32xf32>
      %204 = stablehlo.broadcast_in_dim %160, dims = [1] : (tensor<32xf32>) -> tensor<1x32xf32>
      %205 = stablehlo.broadcast_in_dim %176, dims = [1] : (tensor<32xf32>) -> tensor<1x32xf32>
      %206 = stablehlo.broadcast_in_dim %193, dims = [1] : (tensor<32xf32>) -> tensor<1x32xf32>
      %207 = stablehlo.broadcast_in_dim %201, dims = [1] : (tensor<32xf32>) -> tensor<1x32xf32>
      %208 = stablehlo.concatenate %202, %203, %204, %205, %206, %207, dim = 0 : (tensor<1x32xf32>, tensor<1x32xf32>, tensor<1x32xf32>, tensor<1x32xf32>, tensor<1x32xf32>, tensor<1x32xf32>) -> tensor<6x32xf32>
      %209 = stablehlo.slice %iterArg_16 [0:32, 0:32, 0:16, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<32x32x16x32xf32>
      %210 = func.call @_roll_static(%209) : (tensor<32x32x16x32xf32>) -> tensor<32x32x16x32xf32>
      %211 = stablehlo.slice %iterArg_16 [0:32, 0:32, 16:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<32x32x16x32xf32>
      %212 = func.call @_roll_static_0(%211) : (tensor<32x32x16x32xf32>) -> tensor<32x32x16x32xf32>
      %213 = stablehlo.concatenate %210, %212, dim = 2 : (tensor<32x32x16x32xf32>, tensor<32x32x16x32xf32>) -> tensor<32x32x32x32xf32>
      %cst_87 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %214 = stablehlo.broadcast_in_dim %cst_87, dims = [] : (tensor<f32>) -> tensor<32x32x32x32xf32>
      %215 = func.call @_roll_static_1(%213) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %216 = stablehlo.slice %105 [0:1, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %217 = stablehlo.reshape %216 : (tensor<1x32xf32>) -> tensor<32xf32>
      %218 = stablehlo.reshape %217 : (tensor<32xf32>) -> tensor<1x1x32x1xf32>
      %219 = stablehlo.broadcast_in_dim %218, dims = [0, 1, 2, 3] : (tensor<1x1x32x1xf32>) -> tensor<32x32x32x32xf32>
      %220 = stablehlo.multiply %215, %219 : tensor<32x32x32x32xf32>
      %221 = stablehlo.add %214, %220 : tensor<32x32x32x32xf32>
      %222 = func.call @_roll_static_2(%213) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %223 = stablehlo.slice %105 [1:2, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %224 = stablehlo.reshape %223 : (tensor<1x32xf32>) -> tensor<32xf32>
      %225 = stablehlo.reshape %224 : (tensor<32xf32>) -> tensor<1x1x32x1xf32>
      %226 = stablehlo.broadcast_in_dim %225, dims = [0, 1, 2, 3] : (tensor<1x1x32x1xf32>) -> tensor<32x32x32x32xf32>
      %227 = stablehlo.multiply %222, %226 : tensor<32x32x32x32xf32>
      %228 = stablehlo.add %221, %227 : tensor<32x32x32x32xf32>
      %229 = func.call @_roll_static_3(%213) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %230 = stablehlo.slice %105 [2:3, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %231 = stablehlo.reshape %230 : (tensor<1x32xf32>) -> tensor<32xf32>
      %232 = stablehlo.reshape %231 : (tensor<32xf32>) -> tensor<1x1x32x1xf32>
      %233 = stablehlo.broadcast_in_dim %232, dims = [0, 1, 2, 3] : (tensor<1x1x32x1xf32>) -> tensor<32x32x32x32xf32>
      %234 = stablehlo.multiply %229, %233 : tensor<32x32x32x32xf32>
      %235 = stablehlo.add %228, %234 : tensor<32x32x32x32xf32>
      %236 = func.call @_roll_static_4(%213) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %237 = stablehlo.slice %105 [3:4, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %238 = stablehlo.reshape %237 : (tensor<1x32xf32>) -> tensor<32xf32>
      %239 = stablehlo.reshape %238 : (tensor<32xf32>) -> tensor<1x1x32x1xf32>
      %240 = stablehlo.broadcast_in_dim %239, dims = [0, 1, 2, 3] : (tensor<1x1x32x1xf32>) -> tensor<32x32x32x32xf32>
      %241 = stablehlo.multiply %236, %240 : tensor<32x32x32x32xf32>
      %242 = stablehlo.add %235, %241 : tensor<32x32x32x32xf32>
      %243 = func.call @_roll_static_5(%213) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %244 = stablehlo.slice %105 [4:5, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %245 = stablehlo.reshape %244 : (tensor<1x32xf32>) -> tensor<32xf32>
      %246 = stablehlo.reshape %245 : (tensor<32xf32>) -> tensor<1x1x32x1xf32>
      %247 = stablehlo.broadcast_in_dim %246, dims = [0, 1, 2, 3] : (tensor<1x1x32x1xf32>) -> tensor<32x32x32x32xf32>
      %248 = stablehlo.multiply %243, %247 : tensor<32x32x32x32xf32>
      %249 = stablehlo.add %242, %248 : tensor<32x32x32x32xf32>
      %250 = func.call @_roll_static_6(%213) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %251 = stablehlo.slice %105 [5:6, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %252 = stablehlo.reshape %251 : (tensor<1x32xf32>) -> tensor<32xf32>
      %253 = stablehlo.reshape %252 : (tensor<32xf32>) -> tensor<1x1x32x1xf32>
      %254 = stablehlo.broadcast_in_dim %253, dims = [0, 1, 2, 3] : (tensor<1x1x32x1xf32>) -> tensor<32x32x32x32xf32>
      %255 = stablehlo.multiply %250, %254 : tensor<32x32x32x32xf32>
      %256 = stablehlo.add %249, %255 : tensor<32x32x32x32xf32>
      %257 = stablehlo.slice %256 [0:32, 0:32, 0:32, 0:16] : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x16xf32>
      %258 = func.call @_roll_static_7(%257) : (tensor<32x32x32x16xf32>) -> tensor<32x32x32x16xf32>
      %259 = stablehlo.slice %256 [0:32, 0:32, 0:32, 16:32] : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x16xf32>
      %260 = func.call @_roll_static_8(%259) : (tensor<32x32x32x16xf32>) -> tensor<32x32x32x16xf32>
      %261 = stablehlo.concatenate %258, %260, dim = 3 : (tensor<32x32x32x16xf32>, tensor<32x32x32x16xf32>) -> tensor<32x32x32x32xf32>
      %cst_88 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %262 = stablehlo.broadcast_in_dim %cst_88, dims = [] : (tensor<f32>) -> tensor<32x32x32x32xf32>
      %263 = func.call @_roll_static_9(%261) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %264 = stablehlo.slice %208 [0:1, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %265 = stablehlo.reshape %264 : (tensor<1x32xf32>) -> tensor<32xf32>
      %266 = stablehlo.reshape %265 : (tensor<32xf32>) -> tensor<1x1x1x32xf32>
      %267 = stablehlo.broadcast_in_dim %266, dims = [0, 1, 2, 3] : (tensor<1x1x1x32xf32>) -> tensor<32x32x32x32xf32>
      %268 = stablehlo.multiply %263, %267 : tensor<32x32x32x32xf32>
      %269 = stablehlo.add %262, %268 : tensor<32x32x32x32xf32>
      %270 = func.call @_roll_static_10(%261) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %271 = stablehlo.slice %208 [1:2, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %272 = stablehlo.reshape %271 : (tensor<1x32xf32>) -> tensor<32xf32>
      %273 = stablehlo.reshape %272 : (tensor<32xf32>) -> tensor<1x1x1x32xf32>
      %274 = stablehlo.broadcast_in_dim %273, dims = [0, 1, 2, 3] : (tensor<1x1x1x32xf32>) -> tensor<32x32x32x32xf32>
      %275 = stablehlo.multiply %270, %274 : tensor<32x32x32x32xf32>
      %276 = stablehlo.add %269, %275 : tensor<32x32x32x32xf32>
      %277 = func.call @_roll_static_11(%261) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %278 = stablehlo.slice %208 [2:3, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %279 = stablehlo.reshape %278 : (tensor<1x32xf32>) -> tensor<32xf32>
      %280 = stablehlo.reshape %279 : (tensor<32xf32>) -> tensor<1x1x1x32xf32>
      %281 = stablehlo.broadcast_in_dim %280, dims = [0, 1, 2, 3] : (tensor<1x1x1x32xf32>) -> tensor<32x32x32x32xf32>
      %282 = stablehlo.multiply %277, %281 : tensor<32x32x32x32xf32>
      %283 = stablehlo.add %276, %282 : tensor<32x32x32x32xf32>
      %284 = func.call @_roll_static_12(%261) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %285 = stablehlo.slice %208 [3:4, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %286 = stablehlo.reshape %285 : (tensor<1x32xf32>) -> tensor<32xf32>
      %287 = stablehlo.reshape %286 : (tensor<32xf32>) -> tensor<1x1x1x32xf32>
      %288 = stablehlo.broadcast_in_dim %287, dims = [0, 1, 2, 3] : (tensor<1x1x1x32xf32>) -> tensor<32x32x32x32xf32>
      %289 = stablehlo.multiply %284, %288 : tensor<32x32x32x32xf32>
      %290 = stablehlo.add %283, %289 : tensor<32x32x32x32xf32>
      %291 = func.call @_roll_static_13(%261) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %292 = stablehlo.slice %208 [4:5, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %293 = stablehlo.reshape %292 : (tensor<1x32xf32>) -> tensor<32xf32>
      %294 = stablehlo.reshape %293 : (tensor<32xf32>) -> tensor<1x1x1x32xf32>
      %295 = stablehlo.broadcast_in_dim %294, dims = [0, 1, 2, 3] : (tensor<1x1x1x32xf32>) -> tensor<32x32x32x32xf32>
      %296 = stablehlo.multiply %291, %295 : tensor<32x32x32x32xf32>
      %297 = stablehlo.add %290, %296 : tensor<32x32x32x32xf32>
      %298 = func.call @_roll_static_14(%261) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %299 = stablehlo.slice %208 [5:6, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %300 = stablehlo.reshape %299 : (tensor<1x32xf32>) -> tensor<32xf32>
      %301 = stablehlo.reshape %300 : (tensor<32xf32>) -> tensor<1x1x1x32xf32>
      %302 = stablehlo.broadcast_in_dim %301, dims = [0, 1, 2, 3] : (tensor<1x1x1x32xf32>) -> tensor<32x32x32x32xf32>
      %303 = stablehlo.multiply %298, %302 : tensor<32x32x32x32xf32>
      %304 = stablehlo.add %297, %303 : tensor<32x32x32x32xf32>
      %cst_89 = stablehlo.constant dense<0.322580636> : tensor<f32>
      %cst_90 = stablehlo.constant dense<0.322580636> : tensor<f32>
      %305:4 = func.call @solve_poisson(%304, %iterArg_12, %iterArg_13, %iterArg_14, %cst_89, %cst_90) : (tensor<32x32x32x32xf32>, tensor<32x1xf32>, tensor<1x17xf32>, tensor<32x17xf32>, tensor<f32>, tensor<f32>) -> (tensor<32x32xf32>, tensor<32x32xf32>, tensor<32x32xf32>, tensor<32x32xf32>)
      %cst_91 = stablehlo.constant dense<5.000000e-02> : tensor<f32>
      %306 = stablehlo.broadcast_in_dim %cst_91, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %307 = stablehlo.multiply %305#0, %306 : tensor<32x32xf32>
      %cst_92 = stablehlo.constant dense<0.322580636> : tensor<f32>
      %308 = stablehlo.broadcast_in_dim %cst_92, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %309 = stablehlo.divide %307, %308 : tensor<32x32xf32>
      %310 = stablehlo.floor %309 : tensor<32x32xf32>
      %311 = stablehlo.subtract %309, %310 : tensor<32x32xf32>
      %312 = stablehlo.convert %310 : (tensor<32x32xf32>) -> tensor<32x32xi32>
      %313 = stablehlo.multiply %311, %311 : tensor<32x32xf32>
      %314 = stablehlo.multiply %313, %311 : tensor<32x32xf32>
      %315 = stablehlo.multiply %314, %311 : tensor<32x32xf32>
      %316 = stablehlo.multiply %315, %311 : tensor<32x32xf32>
      %cst_93 = stablehlo.constant dense<2.000000e+01> : tensor<f32>
      %317 = stablehlo.broadcast_in_dim %cst_93, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %318 = stablehlo.divide %311, %317 : tensor<32x32xf32>
      %cst_94 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %319 = stablehlo.broadcast_in_dim %cst_94, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %320 = stablehlo.divide %313, %319 : tensor<32x32xf32>
      %321 = stablehlo.subtract %318, %320 : tensor<32x32xf32>
      %cst_95 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %322 = stablehlo.broadcast_in_dim %cst_95, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %323 = stablehlo.divide %314, %322 : tensor<32x32xf32>
      %324 = stablehlo.subtract %321, %323 : tensor<32x32xf32>
      %cst_96 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %325 = stablehlo.broadcast_in_dim %cst_96, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %326 = stablehlo.divide %315, %325 : tensor<32x32xf32>
      %327 = stablehlo.add %324, %326 : tensor<32x32xf32>
      %cst_97 = stablehlo.constant dense<1.200000e+02> : tensor<f32>
      %328 = stablehlo.broadcast_in_dim %cst_97, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %329 = stablehlo.divide %316, %328 : tensor<32x32xf32>
      %330 = stablehlo.subtract %327, %329 : tensor<32x32xf32>
      %cst_98 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
      %331 = stablehlo.broadcast_in_dim %cst_98, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %332 = stablehlo.divide %311, %331 : tensor<32x32xf32>
      %333 = stablehlo.negate %332 : tensor<32x32xf32>
      %cst_99 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
      %334 = stablehlo.broadcast_in_dim %cst_99, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %335 = stablehlo.multiply %334, %313 : tensor<32x32xf32>
      %cst_100 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
      %336 = stablehlo.broadcast_in_dim %cst_100, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %337 = stablehlo.divide %335, %336 : tensor<32x32xf32>
      %338 = stablehlo.add %333, %337 : tensor<32x32xf32>
      %cst_101 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %339 = stablehlo.broadcast_in_dim %cst_101, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %340 = stablehlo.divide %314, %339 : tensor<32x32xf32>
      %341 = stablehlo.subtract %338, %340 : tensor<32x32xf32>
      %cst_102 = stablehlo.constant dense<6.000000e+00> : tensor<f32>
      %342 = stablehlo.broadcast_in_dim %cst_102, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %343 = stablehlo.divide %315, %342 : tensor<32x32xf32>
      %344 = stablehlo.subtract %341, %343 : tensor<32x32xf32>
      %cst_103 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %345 = stablehlo.broadcast_in_dim %cst_103, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %346 = stablehlo.divide %316, %345 : tensor<32x32xf32>
      %347 = stablehlo.add %344, %346 : tensor<32x32xf32>
      %cst_104 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
      %348 = stablehlo.broadcast_in_dim %cst_104, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %349 = stablehlo.divide %311, %348 : tensor<32x32xf32>
      %cst_105 = stablehlo.constant dense<1.000000e+00> : tensor<f32>
      %350 = stablehlo.broadcast_in_dim %cst_105, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %351 = stablehlo.subtract %350, %349 : tensor<32x32xf32>
      %cst_106 = stablehlo.constant dense<5.000000e+00> : tensor<f32>
      %352 = stablehlo.broadcast_in_dim %cst_106, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %353 = stablehlo.multiply %352, %313 : tensor<32x32xf32>
      %cst_107 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
      %354 = stablehlo.broadcast_in_dim %cst_107, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %355 = stablehlo.divide %353, %354 : tensor<32x32xf32>
      %356 = stablehlo.subtract %351, %355 : tensor<32x32xf32>
      %cst_108 = stablehlo.constant dense<5.000000e+00> : tensor<f32>
      %357 = stablehlo.broadcast_in_dim %cst_108, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %358 = stablehlo.multiply %357, %314 : tensor<32x32xf32>
      %cst_109 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %359 = stablehlo.broadcast_in_dim %cst_109, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %360 = stablehlo.divide %358, %359 : tensor<32x32xf32>
      %361 = stablehlo.add %356, %360 : tensor<32x32xf32>
      %cst_110 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
      %362 = stablehlo.broadcast_in_dim %cst_110, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %363 = stablehlo.divide %315, %362 : tensor<32x32xf32>
      %364 = stablehlo.add %361, %363 : tensor<32x32xf32>
      %cst_111 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %365 = stablehlo.broadcast_in_dim %cst_111, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %366 = stablehlo.divide %316, %365 : tensor<32x32xf32>
      %367 = stablehlo.subtract %364, %366 : tensor<32x32xf32>
      %cst_112 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
      %368 = stablehlo.broadcast_in_dim %cst_112, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %369 = stablehlo.multiply %368, %313 : tensor<32x32xf32>
      %cst_113 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
      %370 = stablehlo.broadcast_in_dim %cst_113, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %371 = stablehlo.divide %369, %370 : tensor<32x32xf32>
      %372 = stablehlo.add %311, %371 : tensor<32x32xf32>
      %cst_114 = stablehlo.constant dense<7.000000e+00> : tensor<f32>
      %373 = stablehlo.broadcast_in_dim %cst_114, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %374 = stablehlo.multiply %373, %314 : tensor<32x32xf32>
      %cst_115 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %375 = stablehlo.broadcast_in_dim %cst_115, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %376 = stablehlo.divide %374, %375 : tensor<32x32xf32>
      %377 = stablehlo.subtract %372, %376 : tensor<32x32xf32>
      %cst_116 = stablehlo.constant dense<6.000000e+00> : tensor<f32>
      %378 = stablehlo.broadcast_in_dim %cst_116, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %379 = stablehlo.divide %315, %378 : tensor<32x32xf32>
      %380 = stablehlo.subtract %377, %379 : tensor<32x32xf32>
      %cst_117 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %381 = stablehlo.broadcast_in_dim %cst_117, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %382 = stablehlo.divide %316, %381 : tensor<32x32xf32>
      %383 = stablehlo.add %380, %382 : tensor<32x32xf32>
      %cst_118 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
      %384 = stablehlo.broadcast_in_dim %cst_118, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %385 = stablehlo.divide %311, %384 : tensor<32x32xf32>
      %386 = stablehlo.negate %385 : tensor<32x32xf32>
      %cst_119 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %387 = stablehlo.broadcast_in_dim %cst_119, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %388 = stablehlo.divide %313, %387 : tensor<32x32xf32>
      %389 = stablehlo.subtract %386, %388 : tensor<32x32xf32>
      %cst_120 = stablehlo.constant dense<7.000000e+00> : tensor<f32>
      %390 = stablehlo.broadcast_in_dim %cst_120, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %391 = stablehlo.multiply %390, %314 : tensor<32x32xf32>
      %cst_121 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %392 = stablehlo.broadcast_in_dim %cst_121, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %393 = stablehlo.divide %391, %392 : tensor<32x32xf32>
      %394 = stablehlo.add %389, %393 : tensor<32x32xf32>
      %cst_122 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %395 = stablehlo.broadcast_in_dim %cst_122, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %396 = stablehlo.divide %315, %395 : tensor<32x32xf32>
      %397 = stablehlo.add %394, %396 : tensor<32x32xf32>
      %cst_123 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %398 = stablehlo.broadcast_in_dim %cst_123, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %399 = stablehlo.divide %316, %398 : tensor<32x32xf32>
      %400 = stablehlo.subtract %397, %399 : tensor<32x32xf32>
      %cst_124 = stablehlo.constant dense<3.000000e+01> : tensor<f32>
      %401 = stablehlo.broadcast_in_dim %cst_124, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %402 = stablehlo.divide %311, %401 : tensor<32x32xf32>
      %cst_125 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %403 = stablehlo.broadcast_in_dim %cst_125, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %404 = stablehlo.divide %314, %403 : tensor<32x32xf32>
      %405 = stablehlo.subtract %402, %404 : tensor<32x32xf32>
      %cst_126 = stablehlo.constant dense<1.200000e+02> : tensor<f32>
      %406 = stablehlo.broadcast_in_dim %cst_126, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %407 = stablehlo.divide %316, %406 : tensor<32x32xf32>
      %408 = stablehlo.add %405, %407 : tensor<32x32xf32>
      %409 = stablehlo.broadcast_in_dim %330, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %410 = stablehlo.broadcast_in_dim %347, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %411 = stablehlo.broadcast_in_dim %367, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %412 = stablehlo.broadcast_in_dim %383, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %413 = stablehlo.broadcast_in_dim %400, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %414 = stablehlo.broadcast_in_dim %408, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %415 = stablehlo.concatenate %409, %410, %411, %412, %413, %414, dim = 0 : (tensor<1x32x32xf32>, tensor<1x32x32xf32>, tensor<1x32x32xf32>, tensor<1x32x32xf32>, tensor<1x32x32xf32>, tensor<1x32x32xf32>) -> tensor<6x32x32xf32>
      %cst_127 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %416 = stablehlo.broadcast_in_dim %cst_127, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %c_128 = stablehlo.constant dense<-1> : tensor<i32>
      %417 = stablehlo.broadcast_in_dim %c_128, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %418 = stablehlo.compare EQ, %312, %417, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %419 = stablehlo.slice %415 [0:1, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %420 = stablehlo.reshape %419 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_129 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %421 = func.call @_where(%418, %420, %cst_129) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %422 = stablehlo.add %416, %421 : tensor<32x32xf32>
      %c_130 = stablehlo.constant dense<-2> : tensor<i32>
      %423 = stablehlo.broadcast_in_dim %c_130, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %424 = stablehlo.compare EQ, %312, %423, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %425 = stablehlo.slice %415 [1:2, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %426 = stablehlo.reshape %425 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_131 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %427 = func.call @_where(%424, %426, %cst_131) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %428 = stablehlo.add %422, %427 : tensor<32x32xf32>
      %c_132 = stablehlo.constant dense<-3> : tensor<i32>
      %429 = stablehlo.broadcast_in_dim %c_132, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %430 = stablehlo.compare EQ, %312, %429, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %431 = stablehlo.slice %415 [2:3, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %432 = stablehlo.reshape %431 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_133 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %433 = func.call @_where(%430, %432, %cst_133) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %434 = stablehlo.add %428, %433 : tensor<32x32xf32>
      %c_134 = stablehlo.constant dense<-4> : tensor<i32>
      %435 = stablehlo.broadcast_in_dim %c_134, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %436 = stablehlo.compare EQ, %312, %435, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %437 = stablehlo.slice %415 [3:4, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %438 = stablehlo.reshape %437 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_135 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %439 = func.call @_where(%436, %438, %cst_135) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %440 = stablehlo.add %434, %439 : tensor<32x32xf32>
      %c_136 = stablehlo.constant dense<-5> : tensor<i32>
      %441 = stablehlo.broadcast_in_dim %c_136, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %442 = stablehlo.compare EQ, %312, %441, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %443 = stablehlo.slice %415 [4:5, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %444 = stablehlo.reshape %443 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_137 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %445 = func.call @_where(%442, %444, %cst_137) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %446 = stablehlo.add %440, %445 : tensor<32x32xf32>
      %c_138 = stablehlo.constant dense<-6> : tensor<i32>
      %447 = stablehlo.broadcast_in_dim %c_138, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %448 = stablehlo.compare EQ, %312, %447, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %449 = stablehlo.slice %415 [5:6, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %450 = stablehlo.reshape %449 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_139 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %451 = func.call @_where(%448, %450, %cst_139) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %452 = stablehlo.add %446, %451 : tensor<32x32xf32>
      %cst_140 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %453 = stablehlo.broadcast_in_dim %cst_140, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %c_141 = stablehlo.constant dense<0> : tensor<i32>
      %454 = stablehlo.broadcast_in_dim %c_141, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %455 = stablehlo.compare EQ, %312, %454, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %456 = stablehlo.slice %415 [0:1, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %457 = stablehlo.reshape %456 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_142 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %458 = func.call @_where(%455, %457, %cst_142) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %459 = stablehlo.add %453, %458 : tensor<32x32xf32>
      %c_143 = stablehlo.constant dense<-1> : tensor<i32>
      %460 = stablehlo.broadcast_in_dim %c_143, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %461 = stablehlo.compare EQ, %312, %460, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %462 = stablehlo.slice %415 [1:2, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %463 = stablehlo.reshape %462 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_144 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %464 = func.call @_where(%461, %463, %cst_144) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %465 = stablehlo.add %459, %464 : tensor<32x32xf32>
      %c_145 = stablehlo.constant dense<-2> : tensor<i32>
      %466 = stablehlo.broadcast_in_dim %c_145, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %467 = stablehlo.compare EQ, %312, %466, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %468 = stablehlo.slice %415 [2:3, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %469 = stablehlo.reshape %468 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_146 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %470 = func.call @_where(%467, %469, %cst_146) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %471 = stablehlo.add %465, %470 : tensor<32x32xf32>
      %c_147 = stablehlo.constant dense<-3> : tensor<i32>
      %472 = stablehlo.broadcast_in_dim %c_147, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %473 = stablehlo.compare EQ, %312, %472, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %474 = stablehlo.slice %415 [3:4, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %475 = stablehlo.reshape %474 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_148 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %476 = func.call @_where(%473, %475, %cst_148) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %477 = stablehlo.add %471, %476 : tensor<32x32xf32>
      %c_149 = stablehlo.constant dense<-4> : tensor<i32>
      %478 = stablehlo.broadcast_in_dim %c_149, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %479 = stablehlo.compare EQ, %312, %478, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %480 = stablehlo.slice %415 [4:5, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %481 = stablehlo.reshape %480 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_150 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %482 = func.call @_where(%479, %481, %cst_150) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %483 = stablehlo.add %477, %482 : tensor<32x32xf32>
      %c_151 = stablehlo.constant dense<-5> : tensor<i32>
      %484 = stablehlo.broadcast_in_dim %c_151, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %485 = stablehlo.compare EQ, %312, %484, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %486 = stablehlo.slice %415 [5:6, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %487 = stablehlo.reshape %486 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_152 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %488 = func.call @_where(%485, %487, %cst_152) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %489 = stablehlo.add %483, %488 : tensor<32x32xf32>
      %cst_153 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %490 = stablehlo.broadcast_in_dim %cst_153, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %c_154 = stablehlo.constant dense<1> : tensor<i32>
      %491 = stablehlo.broadcast_in_dim %c_154, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %492 = stablehlo.compare EQ, %312, %491, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %493 = stablehlo.slice %415 [0:1, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %494 = stablehlo.reshape %493 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_155 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %495 = func.call @_where(%492, %494, %cst_155) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %496 = stablehlo.add %490, %495 : tensor<32x32xf32>
      %c_156 = stablehlo.constant dense<0> : tensor<i32>
      %497 = stablehlo.broadcast_in_dim %c_156, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %498 = stablehlo.compare EQ, %312, %497, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %499 = stablehlo.slice %415 [1:2, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %500 = stablehlo.reshape %499 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_157 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %501 = func.call @_where(%498, %500, %cst_157) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %502 = stablehlo.add %496, %501 : tensor<32x32xf32>
      %c_158 = stablehlo.constant dense<-1> : tensor<i32>
      %503 = stablehlo.broadcast_in_dim %c_158, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %504 = stablehlo.compare EQ, %312, %503, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %505 = stablehlo.slice %415 [2:3, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %506 = stablehlo.reshape %505 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_159 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %507 = func.call @_where(%504, %506, %cst_159) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %508 = stablehlo.add %502, %507 : tensor<32x32xf32>
      %c_160 = stablehlo.constant dense<-2> : tensor<i32>
      %509 = stablehlo.broadcast_in_dim %c_160, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %510 = stablehlo.compare EQ, %312, %509, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %511 = stablehlo.slice %415 [3:4, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %512 = stablehlo.reshape %511 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_161 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %513 = func.call @_where(%510, %512, %cst_161) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %514 = stablehlo.add %508, %513 : tensor<32x32xf32>
      %c_162 = stablehlo.constant dense<-3> : tensor<i32>
      %515 = stablehlo.broadcast_in_dim %c_162, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %516 = stablehlo.compare EQ, %312, %515, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %517 = stablehlo.slice %415 [4:5, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %518 = stablehlo.reshape %517 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_163 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %519 = func.call @_where(%516, %518, %cst_163) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %520 = stablehlo.add %514, %519 : tensor<32x32xf32>
      %c_164 = stablehlo.constant dense<-4> : tensor<i32>
      %521 = stablehlo.broadcast_in_dim %c_164, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %522 = stablehlo.compare EQ, %312, %521, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %523 = stablehlo.slice %415 [5:6, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %524 = stablehlo.reshape %523 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_165 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %525 = func.call @_where(%522, %524, %cst_165) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %526 = stablehlo.add %520, %525 : tensor<32x32xf32>
      %cst_166 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %527 = stablehlo.broadcast_in_dim %cst_166, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %c_167 = stablehlo.constant dense<2> : tensor<i32>
      %528 = stablehlo.broadcast_in_dim %c_167, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %529 = stablehlo.compare EQ, %312, %528, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %530 = stablehlo.slice %415 [0:1, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %531 = stablehlo.reshape %530 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_168 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %532 = func.call @_where(%529, %531, %cst_168) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %533 = stablehlo.add %527, %532 : tensor<32x32xf32>
      %c_169 = stablehlo.constant dense<1> : tensor<i32>
      %534 = stablehlo.broadcast_in_dim %c_169, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %535 = stablehlo.compare EQ, %312, %534, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %536 = stablehlo.slice %415 [1:2, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %537 = stablehlo.reshape %536 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_170 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %538 = func.call @_where(%535, %537, %cst_170) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %539 = stablehlo.add %533, %538 : tensor<32x32xf32>
      %c_171 = stablehlo.constant dense<0> : tensor<i32>
      %540 = stablehlo.broadcast_in_dim %c_171, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %541 = stablehlo.compare EQ, %312, %540, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %542 = stablehlo.slice %415 [2:3, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %543 = stablehlo.reshape %542 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_172 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %544 = func.call @_where(%541, %543, %cst_172) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %545 = stablehlo.add %539, %544 : tensor<32x32xf32>
      %c_173 = stablehlo.constant dense<-1> : tensor<i32>
      %546 = stablehlo.broadcast_in_dim %c_173, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %547 = stablehlo.compare EQ, %312, %546, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %548 = stablehlo.slice %415 [3:4, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %549 = stablehlo.reshape %548 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_174 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %550 = func.call @_where(%547, %549, %cst_174) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %551 = stablehlo.add %545, %550 : tensor<32x32xf32>
      %c_175 = stablehlo.constant dense<-2> : tensor<i32>
      %552 = stablehlo.broadcast_in_dim %c_175, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %553 = stablehlo.compare EQ, %312, %552, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %554 = stablehlo.slice %415 [4:5, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %555 = stablehlo.reshape %554 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_176 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %556 = func.call @_where(%553, %555, %cst_176) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %557 = stablehlo.add %551, %556 : tensor<32x32xf32>
      %c_177 = stablehlo.constant dense<-3> : tensor<i32>
      %558 = stablehlo.broadcast_in_dim %c_177, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %559 = stablehlo.compare EQ, %312, %558, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %560 = stablehlo.slice %415 [5:6, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %561 = stablehlo.reshape %560 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_178 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %562 = func.call @_where(%559, %561, %cst_178) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %563 = stablehlo.add %557, %562 : tensor<32x32xf32>
      %cst_179 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %564 = stablehlo.broadcast_in_dim %cst_179, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %c_180 = stablehlo.constant dense<3> : tensor<i32>
      %565 = stablehlo.broadcast_in_dim %c_180, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %566 = stablehlo.compare EQ, %312, %565, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %567 = stablehlo.slice %415 [0:1, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %568 = stablehlo.reshape %567 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_181 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %569 = func.call @_where(%566, %568, %cst_181) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %570 = stablehlo.add %564, %569 : tensor<32x32xf32>
      %c_182 = stablehlo.constant dense<2> : tensor<i32>
      %571 = stablehlo.broadcast_in_dim %c_182, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %572 = stablehlo.compare EQ, %312, %571, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %573 = stablehlo.slice %415 [1:2, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %574 = stablehlo.reshape %573 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_183 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %575 = func.call @_where(%572, %574, %cst_183) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %576 = stablehlo.add %570, %575 : tensor<32x32xf32>
      %c_184 = stablehlo.constant dense<1> : tensor<i32>
      %577 = stablehlo.broadcast_in_dim %c_184, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %578 = stablehlo.compare EQ, %312, %577, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %579 = stablehlo.slice %415 [2:3, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %580 = stablehlo.reshape %579 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_185 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %581 = func.call @_where(%578, %580, %cst_185) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %582 = stablehlo.add %576, %581 : tensor<32x32xf32>
      %c_186 = stablehlo.constant dense<0> : tensor<i32>
      %583 = stablehlo.broadcast_in_dim %c_186, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %584 = stablehlo.compare EQ, %312, %583, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %585 = stablehlo.slice %415 [3:4, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %586 = stablehlo.reshape %585 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_187 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %587 = func.call @_where(%584, %586, %cst_187) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %588 = stablehlo.add %582, %587 : tensor<32x32xf32>
      %c_188 = stablehlo.constant dense<-1> : tensor<i32>
      %589 = stablehlo.broadcast_in_dim %c_188, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %590 = stablehlo.compare EQ, %312, %589, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %591 = stablehlo.slice %415 [4:5, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %592 = stablehlo.reshape %591 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_189 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %593 = func.call @_where(%590, %592, %cst_189) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %594 = stablehlo.add %588, %593 : tensor<32x32xf32>
      %c_190 = stablehlo.constant dense<-2> : tensor<i32>
      %595 = stablehlo.broadcast_in_dim %c_190, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %596 = stablehlo.compare EQ, %312, %595, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %597 = stablehlo.slice %415 [5:6, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %598 = stablehlo.reshape %597 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_191 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %599 = func.call @_where(%596, %598, %cst_191) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %600 = stablehlo.add %594, %599 : tensor<32x32xf32>
      %cst_192 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %601 = stablehlo.broadcast_in_dim %cst_192, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %c_193 = stablehlo.constant dense<4> : tensor<i32>
      %602 = stablehlo.broadcast_in_dim %c_193, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %603 = stablehlo.compare EQ, %312, %602, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %604 = stablehlo.slice %415 [0:1, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %605 = stablehlo.reshape %604 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_194 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %606 = func.call @_where(%603, %605, %cst_194) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %607 = stablehlo.add %601, %606 : tensor<32x32xf32>
      %c_195 = stablehlo.constant dense<3> : tensor<i32>
      %608 = stablehlo.broadcast_in_dim %c_195, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %609 = stablehlo.compare EQ, %312, %608, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %610 = stablehlo.slice %415 [1:2, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %611 = stablehlo.reshape %610 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_196 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %612 = func.call @_where(%609, %611, %cst_196) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %613 = stablehlo.add %607, %612 : tensor<32x32xf32>
      %c_197 = stablehlo.constant dense<2> : tensor<i32>
      %614 = stablehlo.broadcast_in_dim %c_197, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %615 = stablehlo.compare EQ, %312, %614, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %616 = stablehlo.slice %415 [2:3, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %617 = stablehlo.reshape %616 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_198 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %618 = func.call @_where(%615, %617, %cst_198) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %619 = stablehlo.add %613, %618 : tensor<32x32xf32>
      %c_199 = stablehlo.constant dense<1> : tensor<i32>
      %620 = stablehlo.broadcast_in_dim %c_199, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %621 = stablehlo.compare EQ, %312, %620, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %622 = stablehlo.slice %415 [3:4, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %623 = stablehlo.reshape %622 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_200 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %624 = func.call @_where(%621, %623, %cst_200) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %625 = stablehlo.add %619, %624 : tensor<32x32xf32>
      %c_201 = stablehlo.constant dense<0> : tensor<i32>
      %626 = stablehlo.broadcast_in_dim %c_201, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %627 = stablehlo.compare EQ, %312, %626, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %628 = stablehlo.slice %415 [4:5, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %629 = stablehlo.reshape %628 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_202 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %630 = func.call @_where(%627, %629, %cst_202) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %631 = stablehlo.add %625, %630 : tensor<32x32xf32>
      %c_203 = stablehlo.constant dense<-1> : tensor<i32>
      %632 = stablehlo.broadcast_in_dim %c_203, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %633 = stablehlo.compare EQ, %312, %632, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %634 = stablehlo.slice %415 [5:6, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %635 = stablehlo.reshape %634 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_204 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %636 = func.call @_where(%633, %635, %cst_204) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %637 = stablehlo.add %631, %636 : tensor<32x32xf32>
      %cst_205 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %638 = stablehlo.broadcast_in_dim %cst_205, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %c_206 = stablehlo.constant dense<5> : tensor<i32>
      %639 = stablehlo.broadcast_in_dim %c_206, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %640 = stablehlo.compare EQ, %312, %639, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %641 = stablehlo.slice %415 [0:1, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %642 = stablehlo.reshape %641 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_207 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %643 = func.call @_where(%640, %642, %cst_207) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %644 = stablehlo.add %638, %643 : tensor<32x32xf32>
      %c_208 = stablehlo.constant dense<4> : tensor<i32>
      %645 = stablehlo.broadcast_in_dim %c_208, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %646 = stablehlo.compare EQ, %312, %645, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %647 = stablehlo.slice %415 [1:2, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %648 = stablehlo.reshape %647 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_209 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %649 = func.call @_where(%646, %648, %cst_209) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %650 = stablehlo.add %644, %649 : tensor<32x32xf32>
      %c_210 = stablehlo.constant dense<3> : tensor<i32>
      %651 = stablehlo.broadcast_in_dim %c_210, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %652 = stablehlo.compare EQ, %312, %651, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %653 = stablehlo.slice %415 [2:3, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %654 = stablehlo.reshape %653 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_211 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %655 = func.call @_where(%652, %654, %cst_211) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %656 = stablehlo.add %650, %655 : tensor<32x32xf32>
      %c_212 = stablehlo.constant dense<2> : tensor<i32>
      %657 = stablehlo.broadcast_in_dim %c_212, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %658 = stablehlo.compare EQ, %312, %657, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %659 = stablehlo.slice %415 [3:4, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %660 = stablehlo.reshape %659 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_213 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %661 = func.call @_where(%658, %660, %cst_213) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %662 = stablehlo.add %656, %661 : tensor<32x32xf32>
      %c_214 = stablehlo.constant dense<1> : tensor<i32>
      %663 = stablehlo.broadcast_in_dim %c_214, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %664 = stablehlo.compare EQ, %312, %663, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %665 = stablehlo.slice %415 [4:5, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %666 = stablehlo.reshape %665 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_215 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %667 = func.call @_where(%664, %666, %cst_215) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %668 = stablehlo.add %662, %667 : tensor<32x32xf32>
      %c_216 = stablehlo.constant dense<0> : tensor<i32>
      %669 = stablehlo.broadcast_in_dim %c_216, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %670 = stablehlo.compare EQ, %312, %669, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %671 = stablehlo.slice %415 [5:6, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %672 = stablehlo.reshape %671 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_217 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %673 = func.call @_where(%670, %672, %cst_217) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %674 = stablehlo.add %668, %673 : tensor<32x32xf32>
      %675 = stablehlo.broadcast_in_dim %452, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %676 = stablehlo.broadcast_in_dim %489, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %677 = stablehlo.broadcast_in_dim %526, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %678 = stablehlo.broadcast_in_dim %563, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %679 = stablehlo.broadcast_in_dim %600, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %680 = stablehlo.broadcast_in_dim %637, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %681 = stablehlo.broadcast_in_dim %674, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %682 = stablehlo.concatenate %675, %676, %677, %678, %679, %680, %681, dim = 0 : (tensor<1x32x32xf32>, tensor<1x32x32xf32>, tensor<1x32x32xf32>, tensor<1x32x32xf32>, tensor<1x32x32xf32>, tensor<1x32x32xf32>, tensor<1x32x32xf32>) -> tensor<7x32x32xf32>
      %c_218 = stablehlo.constant dense<0> : tensor<i32>
      %683 = func.call @_pad(%304, %c_218) : (tensor<32x32x32x32xf32>, tensor<i32>) -> tensor<32x32x38x32xf32>
      %cst_219 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %684 = stablehlo.broadcast_in_dim %cst_219, dims = [] : (tensor<f32>) -> tensor<32x32x32x32xf32>
      %685 = stablehlo.slice %683 [0:32, 0:32, 6:38, 0:32] : (tensor<32x32x38x32xf32>) -> tensor<32x32x32x32xf32>
      %686 = stablehlo.slice %682 [0:1, 0:32, 0:32] : (tensor<7x32x32xf32>) -> tensor<1x32x32xf32>
      %687 = stablehlo.reshape %686 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %688 = stablehlo.broadcast_in_dim %687, dims = [0, 1] : (tensor<32x32xf32>) -> tensor<32x32x1x1xf32>
      %689 = stablehlo.broadcast_in_dim %688, dims = [0, 1, 2, 3] : (tensor<32x32x1x1xf32>) -> tensor<32x32x32x32xf32>
      %690 = stablehlo.multiply %689, %685 : tensor<32x32x32x32xf32>
      %691 = stablehlo.add %684, %690 : tensor<32x32x32x32xf32>
      %692 = stablehlo.slice %683 [0:32, 0:32, 5:37, 0:32] : (tensor<32x32x38x32xf32>) -> tensor<32x32x32x32xf32>
      %693 = stablehlo.slice %682 [1:2, 0:32, 0:32] : (tensor<7x32x32xf32>) -> tensor<1x32x32xf32>
      %694 = stablehlo.reshape %693 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %695 = stablehlo.broadcast_in_dim %694, dims = [0, 1] : (tensor<32x32xf32>) -> tensor<32x32x1x1xf32>
      %696 = stablehlo.broadcast_in_dim %695, dims = [0, 1, 2, 3] : (tensor<32x32x1x1xf32>) -> tensor<32x32x32x32xf32>
      %697 = stablehlo.multiply %696, %692 : tensor<32x32x32x32xf32>
      %698 = stablehlo.add %691, %697 : tensor<32x32x32x32xf32>
      %699 = stablehlo.slice %683 [0:32, 0:32, 4:36, 0:32] : (tensor<32x32x38x32xf32>) -> tensor<32x32x32x32xf32>
      %700 = stablehlo.slice %682 [2:3, 0:32, 0:32] : (tensor<7x32x32xf32>) -> tensor<1x32x32xf32>
      %701 = stablehlo.reshape %700 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %702 = stablehlo.broadcast_in_dim %701, dims = [0, 1] : (tensor<32x32xf32>) -> tensor<32x32x1x1xf32>
      %703 = stablehlo.broadcast_in_dim %702, dims = [0, 1, 2, 3] : (tensor<32x32x1x1xf32>) -> tensor<32x32x32x32xf32>
      %704 = stablehlo.multiply %703, %699 : tensor<32x32x32x32xf32>
      %705 = stablehlo.add %698, %704 : tensor<32x32x32x32xf32>
      %706 = stablehlo.slice %683 [0:32, 0:32, 3:35, 0:32] : (tensor<32x32x38x32xf32>) -> tensor<32x32x32x32xf32>
      %707 = stablehlo.slice %682 [3:4, 0:32, 0:32] : (tensor<7x32x32xf32>) -> tensor<1x32x32xf32>
      %708 = stablehlo.reshape %707 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %709 = stablehlo.broadcast_in_dim %708, dims = [0, 1] : (tensor<32x32xf32>) -> tensor<32x32x1x1xf32>
      %710 = stablehlo.broadcast_in_dim %709, dims = [0, 1, 2, 3] : (tensor<32x32x1x1xf32>) -> tensor<32x32x32x32xf32>
      %711 = stablehlo.multiply %710, %706 : tensor<32x32x32x32xf32>
      %712 = stablehlo.add %705, %711 : tensor<32x32x32x32xf32>
      %713 = stablehlo.slice %683 [0:32, 0:32, 2:34, 0:32] : (tensor<32x32x38x32xf32>) -> tensor<32x32x32x32xf32>
      %714 = stablehlo.slice %682 [4:5, 0:32, 0:32] : (tensor<7x32x32xf32>) -> tensor<1x32x32xf32>
      %715 = stablehlo.reshape %714 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %716 = stablehlo.broadcast_in_dim %715, dims = [0, 1] : (tensor<32x32xf32>) -> tensor<32x32x1x1xf32>
      %717 = stablehlo.broadcast_in_dim %716, dims = [0, 1, 2, 3] : (tensor<32x32x1x1xf32>) -> tensor<32x32x32x32xf32>
      %718 = stablehlo.multiply %717, %713 : tensor<32x32x32x32xf32>
      %719 = stablehlo.add %712, %718 : tensor<32x32x32x32xf32>
      %720 = stablehlo.slice %683 [0:32, 0:32, 1:33, 0:32] : (tensor<32x32x38x32xf32>) -> tensor<32x32x32x32xf32>
      %721 = stablehlo.slice %682 [5:6, 0:32, 0:32] : (tensor<7x32x32xf32>) -> tensor<1x32x32xf32>
      %722 = stablehlo.reshape %721 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %723 = stablehlo.broadcast_in_dim %722, dims = [0, 1] : (tensor<32x32xf32>) -> tensor<32x32x1x1xf32>
      %724 = stablehlo.broadcast_in_dim %723, dims = [0, 1, 2, 3] : (tensor<32x32x1x1xf32>) -> tensor<32x32x32x32xf32>
      %725 = stablehlo.multiply %724, %720 : tensor<32x32x32x32xf32>
      %726 = stablehlo.add %719, %725 : tensor<32x32x32x32xf32>
      %727 = stablehlo.slice %683 [0:32, 0:32, 0:32, 0:32] : (tensor<32x32x38x32xf32>) -> tensor<32x32x32x32xf32>
      %728 = stablehlo.slice %682 [6:7, 0:32, 0:32] : (tensor<7x32x32xf32>) -> tensor<1x32x32xf32>
      %729 = stablehlo.reshape %728 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %730 = stablehlo.broadcast_in_dim %729, dims = [0, 1] : (tensor<32x32xf32>) -> tensor<32x32x1x1xf32>
      %731 = stablehlo.broadcast_in_dim %730, dims = [0, 1, 2, 3] : (tensor<32x32x1x1xf32>) -> tensor<32x32x32x32xf32>
      %732 = stablehlo.multiply %731, %727 : tensor<32x32x32x32xf32>
      %733 = stablehlo.add %726, %732 : tensor<32x32x32x32xf32>
      %cst_220 = stablehlo.constant dense<5.000000e-02> : tensor<f32>
      %734 = stablehlo.broadcast_in_dim %cst_220, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %735 = stablehlo.multiply %305#1, %734 : tensor<32x32xf32>
      %cst_221 = stablehlo.constant dense<0.322580636> : tensor<f32>
      %736 = stablehlo.broadcast_in_dim %cst_221, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %737 = stablehlo.divide %735, %736 : tensor<32x32xf32>
      %738 = stablehlo.floor %737 : tensor<32x32xf32>
      %739 = stablehlo.subtract %737, %738 : tensor<32x32xf32>
      %740 = stablehlo.convert %738 : (tensor<32x32xf32>) -> tensor<32x32xi32>
      %741 = stablehlo.multiply %739, %739 : tensor<32x32xf32>
      %742 = stablehlo.multiply %741, %739 : tensor<32x32xf32>
      %743 = stablehlo.multiply %742, %739 : tensor<32x32xf32>
      %744 = stablehlo.multiply %743, %739 : tensor<32x32xf32>
      %cst_222 = stablehlo.constant dense<2.000000e+01> : tensor<f32>
      %745 = stablehlo.broadcast_in_dim %cst_222, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %746 = stablehlo.divide %739, %745 : tensor<32x32xf32>
      %cst_223 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %747 = stablehlo.broadcast_in_dim %cst_223, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %748 = stablehlo.divide %741, %747 : tensor<32x32xf32>
      %749 = stablehlo.subtract %746, %748 : tensor<32x32xf32>
      %cst_224 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %750 = stablehlo.broadcast_in_dim %cst_224, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %751 = stablehlo.divide %742, %750 : tensor<32x32xf32>
      %752 = stablehlo.subtract %749, %751 : tensor<32x32xf32>
      %cst_225 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %753 = stablehlo.broadcast_in_dim %cst_225, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %754 = stablehlo.divide %743, %753 : tensor<32x32xf32>
      %755 = stablehlo.add %752, %754 : tensor<32x32xf32>
      %cst_226 = stablehlo.constant dense<1.200000e+02> : tensor<f32>
      %756 = stablehlo.broadcast_in_dim %cst_226, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %757 = stablehlo.divide %744, %756 : tensor<32x32xf32>
      %758 = stablehlo.subtract %755, %757 : tensor<32x32xf32>
      %cst_227 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
      %759 = stablehlo.broadcast_in_dim %cst_227, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %760 = stablehlo.divide %739, %759 : tensor<32x32xf32>
      %761 = stablehlo.negate %760 : tensor<32x32xf32>
      %cst_228 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
      %762 = stablehlo.broadcast_in_dim %cst_228, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %763 = stablehlo.multiply %762, %741 : tensor<32x32xf32>
      %cst_229 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
      %764 = stablehlo.broadcast_in_dim %cst_229, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %765 = stablehlo.divide %763, %764 : tensor<32x32xf32>
      %766 = stablehlo.add %761, %765 : tensor<32x32xf32>
      %cst_230 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %767 = stablehlo.broadcast_in_dim %cst_230, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %768 = stablehlo.divide %742, %767 : tensor<32x32xf32>
      %769 = stablehlo.subtract %766, %768 : tensor<32x32xf32>
      %cst_231 = stablehlo.constant dense<6.000000e+00> : tensor<f32>
      %770 = stablehlo.broadcast_in_dim %cst_231, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %771 = stablehlo.divide %743, %770 : tensor<32x32xf32>
      %772 = stablehlo.subtract %769, %771 : tensor<32x32xf32>
      %cst_232 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %773 = stablehlo.broadcast_in_dim %cst_232, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %774 = stablehlo.divide %744, %773 : tensor<32x32xf32>
      %775 = stablehlo.add %772, %774 : tensor<32x32xf32>
      %cst_233 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
      %776 = stablehlo.broadcast_in_dim %cst_233, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %777 = stablehlo.divide %739, %776 : tensor<32x32xf32>
      %cst_234 = stablehlo.constant dense<1.000000e+00> : tensor<f32>
      %778 = stablehlo.broadcast_in_dim %cst_234, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %779 = stablehlo.subtract %778, %777 : tensor<32x32xf32>
      %cst_235 = stablehlo.constant dense<5.000000e+00> : tensor<f32>
      %780 = stablehlo.broadcast_in_dim %cst_235, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %781 = stablehlo.multiply %780, %741 : tensor<32x32xf32>
      %cst_236 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
      %782 = stablehlo.broadcast_in_dim %cst_236, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %783 = stablehlo.divide %781, %782 : tensor<32x32xf32>
      %784 = stablehlo.subtract %779, %783 : tensor<32x32xf32>
      %cst_237 = stablehlo.constant dense<5.000000e+00> : tensor<f32>
      %785 = stablehlo.broadcast_in_dim %cst_237, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %786 = stablehlo.multiply %785, %742 : tensor<32x32xf32>
      %cst_238 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %787 = stablehlo.broadcast_in_dim %cst_238, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %788 = stablehlo.divide %786, %787 : tensor<32x32xf32>
      %789 = stablehlo.add %784, %788 : tensor<32x32xf32>
      %cst_239 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
      %790 = stablehlo.broadcast_in_dim %cst_239, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %791 = stablehlo.divide %743, %790 : tensor<32x32xf32>
      %792 = stablehlo.add %789, %791 : tensor<32x32xf32>
      %cst_240 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %793 = stablehlo.broadcast_in_dim %cst_240, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %794 = stablehlo.divide %744, %793 : tensor<32x32xf32>
      %795 = stablehlo.subtract %792, %794 : tensor<32x32xf32>
      %cst_241 = stablehlo.constant dense<2.000000e+00> : tensor<f32>
      %796 = stablehlo.broadcast_in_dim %cst_241, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %797 = stablehlo.multiply %796, %741 : tensor<32x32xf32>
      %cst_242 = stablehlo.constant dense<3.000000e+00> : tensor<f32>
      %798 = stablehlo.broadcast_in_dim %cst_242, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %799 = stablehlo.divide %797, %798 : tensor<32x32xf32>
      %800 = stablehlo.add %739, %799 : tensor<32x32xf32>
      %cst_243 = stablehlo.constant dense<7.000000e+00> : tensor<f32>
      %801 = stablehlo.broadcast_in_dim %cst_243, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %802 = stablehlo.multiply %801, %742 : tensor<32x32xf32>
      %cst_244 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %803 = stablehlo.broadcast_in_dim %cst_244, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %804 = stablehlo.divide %802, %803 : tensor<32x32xf32>
      %805 = stablehlo.subtract %800, %804 : tensor<32x32xf32>
      %cst_245 = stablehlo.constant dense<6.000000e+00> : tensor<f32>
      %806 = stablehlo.broadcast_in_dim %cst_245, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %807 = stablehlo.divide %743, %806 : tensor<32x32xf32>
      %808 = stablehlo.subtract %805, %807 : tensor<32x32xf32>
      %cst_246 = stablehlo.constant dense<1.200000e+01> : tensor<f32>
      %809 = stablehlo.broadcast_in_dim %cst_246, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %810 = stablehlo.divide %744, %809 : tensor<32x32xf32>
      %811 = stablehlo.add %808, %810 : tensor<32x32xf32>
      %cst_247 = stablehlo.constant dense<4.000000e+00> : tensor<f32>
      %812 = stablehlo.broadcast_in_dim %cst_247, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %813 = stablehlo.divide %739, %812 : tensor<32x32xf32>
      %814 = stablehlo.negate %813 : tensor<32x32xf32>
      %cst_248 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %815 = stablehlo.broadcast_in_dim %cst_248, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %816 = stablehlo.divide %741, %815 : tensor<32x32xf32>
      %817 = stablehlo.subtract %814, %816 : tensor<32x32xf32>
      %cst_249 = stablehlo.constant dense<7.000000e+00> : tensor<f32>
      %818 = stablehlo.broadcast_in_dim %cst_249, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %819 = stablehlo.multiply %818, %742 : tensor<32x32xf32>
      %cst_250 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %820 = stablehlo.broadcast_in_dim %cst_250, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %821 = stablehlo.divide %819, %820 : tensor<32x32xf32>
      %822 = stablehlo.add %817, %821 : tensor<32x32xf32>
      %cst_251 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %823 = stablehlo.broadcast_in_dim %cst_251, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %824 = stablehlo.divide %743, %823 : tensor<32x32xf32>
      %825 = stablehlo.add %822, %824 : tensor<32x32xf32>
      %cst_252 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %826 = stablehlo.broadcast_in_dim %cst_252, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %827 = stablehlo.divide %744, %826 : tensor<32x32xf32>
      %828 = stablehlo.subtract %825, %827 : tensor<32x32xf32>
      %cst_253 = stablehlo.constant dense<3.000000e+01> : tensor<f32>
      %829 = stablehlo.broadcast_in_dim %cst_253, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %830 = stablehlo.divide %739, %829 : tensor<32x32xf32>
      %cst_254 = stablehlo.constant dense<2.400000e+01> : tensor<f32>
      %831 = stablehlo.broadcast_in_dim %cst_254, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %832 = stablehlo.divide %742, %831 : tensor<32x32xf32>
      %833 = stablehlo.subtract %830, %832 : tensor<32x32xf32>
      %cst_255 = stablehlo.constant dense<1.200000e+02> : tensor<f32>
      %834 = stablehlo.broadcast_in_dim %cst_255, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %835 = stablehlo.divide %744, %834 : tensor<32x32xf32>
      %836 = stablehlo.add %833, %835 : tensor<32x32xf32>
      %837 = stablehlo.broadcast_in_dim %758, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %838 = stablehlo.broadcast_in_dim %775, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %839 = stablehlo.broadcast_in_dim %795, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %840 = stablehlo.broadcast_in_dim %811, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %841 = stablehlo.broadcast_in_dim %828, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %842 = stablehlo.broadcast_in_dim %836, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %843 = stablehlo.concatenate %837, %838, %839, %840, %841, %842, dim = 0 : (tensor<1x32x32xf32>, tensor<1x32x32xf32>, tensor<1x32x32xf32>, tensor<1x32x32xf32>, tensor<1x32x32xf32>, tensor<1x32x32xf32>) -> tensor<6x32x32xf32>
      %cst_256 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %844 = stablehlo.broadcast_in_dim %cst_256, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %c_257 = stablehlo.constant dense<-1> : tensor<i32>
      %845 = stablehlo.broadcast_in_dim %c_257, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %846 = stablehlo.compare EQ, %740, %845, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %847 = stablehlo.slice %843 [0:1, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %848 = stablehlo.reshape %847 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_258 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %849 = func.call @_where(%846, %848, %cst_258) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %850 = stablehlo.add %844, %849 : tensor<32x32xf32>
      %c_259 = stablehlo.constant dense<-2> : tensor<i32>
      %851 = stablehlo.broadcast_in_dim %c_259, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %852 = stablehlo.compare EQ, %740, %851, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %853 = stablehlo.slice %843 [1:2, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %854 = stablehlo.reshape %853 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_260 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %855 = func.call @_where(%852, %854, %cst_260) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %856 = stablehlo.add %850, %855 : tensor<32x32xf32>
      %c_261 = stablehlo.constant dense<-3> : tensor<i32>
      %857 = stablehlo.broadcast_in_dim %c_261, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %858 = stablehlo.compare EQ, %740, %857, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %859 = stablehlo.slice %843 [2:3, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %860 = stablehlo.reshape %859 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_262 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %861 = func.call @_where(%858, %860, %cst_262) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %862 = stablehlo.add %856, %861 : tensor<32x32xf32>
      %c_263 = stablehlo.constant dense<-4> : tensor<i32>
      %863 = stablehlo.broadcast_in_dim %c_263, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %864 = stablehlo.compare EQ, %740, %863, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %865 = stablehlo.slice %843 [3:4, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %866 = stablehlo.reshape %865 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_264 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %867 = func.call @_where(%864, %866, %cst_264) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %868 = stablehlo.add %862, %867 : tensor<32x32xf32>
      %c_265 = stablehlo.constant dense<-5> : tensor<i32>
      %869 = stablehlo.broadcast_in_dim %c_265, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %870 = stablehlo.compare EQ, %740, %869, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %871 = stablehlo.slice %843 [4:5, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %872 = stablehlo.reshape %871 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_266 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %873 = func.call @_where(%870, %872, %cst_266) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %874 = stablehlo.add %868, %873 : tensor<32x32xf32>
      %c_267 = stablehlo.constant dense<-6> : tensor<i32>
      %875 = stablehlo.broadcast_in_dim %c_267, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %876 = stablehlo.compare EQ, %740, %875, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %877 = stablehlo.slice %843 [5:6, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %878 = stablehlo.reshape %877 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_268 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %879 = func.call @_where(%876, %878, %cst_268) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %880 = stablehlo.add %874, %879 : tensor<32x32xf32>
      %cst_269 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %881 = stablehlo.broadcast_in_dim %cst_269, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %c_270 = stablehlo.constant dense<0> : tensor<i32>
      %882 = stablehlo.broadcast_in_dim %c_270, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %883 = stablehlo.compare EQ, %740, %882, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %884 = stablehlo.slice %843 [0:1, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %885 = stablehlo.reshape %884 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_271 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %886 = func.call @_where(%883, %885, %cst_271) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %887 = stablehlo.add %881, %886 : tensor<32x32xf32>
      %c_272 = stablehlo.constant dense<-1> : tensor<i32>
      %888 = stablehlo.broadcast_in_dim %c_272, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %889 = stablehlo.compare EQ, %740, %888, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %890 = stablehlo.slice %843 [1:2, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %891 = stablehlo.reshape %890 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_273 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %892 = func.call @_where(%889, %891, %cst_273) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %893 = stablehlo.add %887, %892 : tensor<32x32xf32>
      %c_274 = stablehlo.constant dense<-2> : tensor<i32>
      %894 = stablehlo.broadcast_in_dim %c_274, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %895 = stablehlo.compare EQ, %740, %894, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %896 = stablehlo.slice %843 [2:3, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %897 = stablehlo.reshape %896 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_275 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %898 = func.call @_where(%895, %897, %cst_275) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %899 = stablehlo.add %893, %898 : tensor<32x32xf32>
      %c_276 = stablehlo.constant dense<-3> : tensor<i32>
      %900 = stablehlo.broadcast_in_dim %c_276, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %901 = stablehlo.compare EQ, %740, %900, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %902 = stablehlo.slice %843 [3:4, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %903 = stablehlo.reshape %902 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_277 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %904 = func.call @_where(%901, %903, %cst_277) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %905 = stablehlo.add %899, %904 : tensor<32x32xf32>
      %c_278 = stablehlo.constant dense<-4> : tensor<i32>
      %906 = stablehlo.broadcast_in_dim %c_278, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %907 = stablehlo.compare EQ, %740, %906, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %908 = stablehlo.slice %843 [4:5, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %909 = stablehlo.reshape %908 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_279 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %910 = func.call @_where(%907, %909, %cst_279) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %911 = stablehlo.add %905, %910 : tensor<32x32xf32>
      %c_280 = stablehlo.constant dense<-5> : tensor<i32>
      %912 = stablehlo.broadcast_in_dim %c_280, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %913 = stablehlo.compare EQ, %740, %912, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %914 = stablehlo.slice %843 [5:6, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %915 = stablehlo.reshape %914 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_281 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %916 = func.call @_where(%913, %915, %cst_281) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %917 = stablehlo.add %911, %916 : tensor<32x32xf32>
      %cst_282 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %918 = stablehlo.broadcast_in_dim %cst_282, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %c_283 = stablehlo.constant dense<1> : tensor<i32>
      %919 = stablehlo.broadcast_in_dim %c_283, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %920 = stablehlo.compare EQ, %740, %919, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %921 = stablehlo.slice %843 [0:1, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %922 = stablehlo.reshape %921 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_284 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %923 = func.call @_where(%920, %922, %cst_284) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %924 = stablehlo.add %918, %923 : tensor<32x32xf32>
      %c_285 = stablehlo.constant dense<0> : tensor<i32>
      %925 = stablehlo.broadcast_in_dim %c_285, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %926 = stablehlo.compare EQ, %740, %925, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %927 = stablehlo.slice %843 [1:2, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %928 = stablehlo.reshape %927 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_286 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %929 = func.call @_where(%926, %928, %cst_286) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %930 = stablehlo.add %924, %929 : tensor<32x32xf32>
      %c_287 = stablehlo.constant dense<-1> : tensor<i32>
      %931 = stablehlo.broadcast_in_dim %c_287, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %932 = stablehlo.compare EQ, %740, %931, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %933 = stablehlo.slice %843 [2:3, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %934 = stablehlo.reshape %933 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_288 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %935 = func.call @_where(%932, %934, %cst_288) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %936 = stablehlo.add %930, %935 : tensor<32x32xf32>
      %c_289 = stablehlo.constant dense<-2> : tensor<i32>
      %937 = stablehlo.broadcast_in_dim %c_289, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %938 = stablehlo.compare EQ, %740, %937, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %939 = stablehlo.slice %843 [3:4, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %940 = stablehlo.reshape %939 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_290 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %941 = func.call @_where(%938, %940, %cst_290) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %942 = stablehlo.add %936, %941 : tensor<32x32xf32>
      %c_291 = stablehlo.constant dense<-3> : tensor<i32>
      %943 = stablehlo.broadcast_in_dim %c_291, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %944 = stablehlo.compare EQ, %740, %943, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %945 = stablehlo.slice %843 [4:5, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %946 = stablehlo.reshape %945 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_292 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %947 = func.call @_where(%944, %946, %cst_292) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %948 = stablehlo.add %942, %947 : tensor<32x32xf32>
      %c_293 = stablehlo.constant dense<-4> : tensor<i32>
      %949 = stablehlo.broadcast_in_dim %c_293, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %950 = stablehlo.compare EQ, %740, %949, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %951 = stablehlo.slice %843 [5:6, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %952 = stablehlo.reshape %951 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_294 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %953 = func.call @_where(%950, %952, %cst_294) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %954 = stablehlo.add %948, %953 : tensor<32x32xf32>
      %cst_295 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %955 = stablehlo.broadcast_in_dim %cst_295, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %c_296 = stablehlo.constant dense<2> : tensor<i32>
      %956 = stablehlo.broadcast_in_dim %c_296, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %957 = stablehlo.compare EQ, %740, %956, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %958 = stablehlo.slice %843 [0:1, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %959 = stablehlo.reshape %958 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_297 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %960 = func.call @_where(%957, %959, %cst_297) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %961 = stablehlo.add %955, %960 : tensor<32x32xf32>
      %c_298 = stablehlo.constant dense<1> : tensor<i32>
      %962 = stablehlo.broadcast_in_dim %c_298, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %963 = stablehlo.compare EQ, %740, %962, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %964 = stablehlo.slice %843 [1:2, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %965 = stablehlo.reshape %964 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_299 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %966 = func.call @_where(%963, %965, %cst_299) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %967 = stablehlo.add %961, %966 : tensor<32x32xf32>
      %c_300 = stablehlo.constant dense<0> : tensor<i32>
      %968 = stablehlo.broadcast_in_dim %c_300, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %969 = stablehlo.compare EQ, %740, %968, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %970 = stablehlo.slice %843 [2:3, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %971 = stablehlo.reshape %970 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_301 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %972 = func.call @_where(%969, %971, %cst_301) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %973 = stablehlo.add %967, %972 : tensor<32x32xf32>
      %c_302 = stablehlo.constant dense<-1> : tensor<i32>
      %974 = stablehlo.broadcast_in_dim %c_302, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %975 = stablehlo.compare EQ, %740, %974, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %976 = stablehlo.slice %843 [3:4, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %977 = stablehlo.reshape %976 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_303 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %978 = func.call @_where(%975, %977, %cst_303) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %979 = stablehlo.add %973, %978 : tensor<32x32xf32>
      %c_304 = stablehlo.constant dense<-2> : tensor<i32>
      %980 = stablehlo.broadcast_in_dim %c_304, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %981 = stablehlo.compare EQ, %740, %980, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %982 = stablehlo.slice %843 [4:5, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %983 = stablehlo.reshape %982 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_305 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %984 = func.call @_where(%981, %983, %cst_305) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %985 = stablehlo.add %979, %984 : tensor<32x32xf32>
      %c_306 = stablehlo.constant dense<-3> : tensor<i32>
      %986 = stablehlo.broadcast_in_dim %c_306, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %987 = stablehlo.compare EQ, %740, %986, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %988 = stablehlo.slice %843 [5:6, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %989 = stablehlo.reshape %988 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_307 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %990 = func.call @_where(%987, %989, %cst_307) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %991 = stablehlo.add %985, %990 : tensor<32x32xf32>
      %cst_308 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %992 = stablehlo.broadcast_in_dim %cst_308, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %c_309 = stablehlo.constant dense<3> : tensor<i32>
      %993 = stablehlo.broadcast_in_dim %c_309, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %994 = stablehlo.compare EQ, %740, %993, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %995 = stablehlo.slice %843 [0:1, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %996 = stablehlo.reshape %995 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_310 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %997 = func.call @_where(%994, %996, %cst_310) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %998 = stablehlo.add %992, %997 : tensor<32x32xf32>
      %c_311 = stablehlo.constant dense<2> : tensor<i32>
      %999 = stablehlo.broadcast_in_dim %c_311, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %1000 = stablehlo.compare EQ, %740, %999, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %1001 = stablehlo.slice %843 [1:2, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %1002 = stablehlo.reshape %1001 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_312 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1003 = func.call @_where(%1000, %1002, %cst_312) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %1004 = stablehlo.add %998, %1003 : tensor<32x32xf32>
      %c_313 = stablehlo.constant dense<1> : tensor<i32>
      %1005 = stablehlo.broadcast_in_dim %c_313, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %1006 = stablehlo.compare EQ, %740, %1005, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %1007 = stablehlo.slice %843 [2:3, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %1008 = stablehlo.reshape %1007 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_314 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1009 = func.call @_where(%1006, %1008, %cst_314) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %1010 = stablehlo.add %1004, %1009 : tensor<32x32xf32>
      %c_315 = stablehlo.constant dense<0> : tensor<i32>
      %1011 = stablehlo.broadcast_in_dim %c_315, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %1012 = stablehlo.compare EQ, %740, %1011, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %1013 = stablehlo.slice %843 [3:4, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %1014 = stablehlo.reshape %1013 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_316 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1015 = func.call @_where(%1012, %1014, %cst_316) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %1016 = stablehlo.add %1010, %1015 : tensor<32x32xf32>
      %c_317 = stablehlo.constant dense<-1> : tensor<i32>
      %1017 = stablehlo.broadcast_in_dim %c_317, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %1018 = stablehlo.compare EQ, %740, %1017, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %1019 = stablehlo.slice %843 [4:5, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %1020 = stablehlo.reshape %1019 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_318 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1021 = func.call @_where(%1018, %1020, %cst_318) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %1022 = stablehlo.add %1016, %1021 : tensor<32x32xf32>
      %c_319 = stablehlo.constant dense<-2> : tensor<i32>
      %1023 = stablehlo.broadcast_in_dim %c_319, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %1024 = stablehlo.compare EQ, %740, %1023, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %1025 = stablehlo.slice %843 [5:6, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %1026 = stablehlo.reshape %1025 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_320 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1027 = func.call @_where(%1024, %1026, %cst_320) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %1028 = stablehlo.add %1022, %1027 : tensor<32x32xf32>
      %cst_321 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1029 = stablehlo.broadcast_in_dim %cst_321, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %c_322 = stablehlo.constant dense<4> : tensor<i32>
      %1030 = stablehlo.broadcast_in_dim %c_322, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %1031 = stablehlo.compare EQ, %740, %1030, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %1032 = stablehlo.slice %843 [0:1, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %1033 = stablehlo.reshape %1032 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_323 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1034 = func.call @_where(%1031, %1033, %cst_323) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %1035 = stablehlo.add %1029, %1034 : tensor<32x32xf32>
      %c_324 = stablehlo.constant dense<3> : tensor<i32>
      %1036 = stablehlo.broadcast_in_dim %c_324, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %1037 = stablehlo.compare EQ, %740, %1036, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %1038 = stablehlo.slice %843 [1:2, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %1039 = stablehlo.reshape %1038 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_325 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1040 = func.call @_where(%1037, %1039, %cst_325) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %1041 = stablehlo.add %1035, %1040 : tensor<32x32xf32>
      %c_326 = stablehlo.constant dense<2> : tensor<i32>
      %1042 = stablehlo.broadcast_in_dim %c_326, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %1043 = stablehlo.compare EQ, %740, %1042, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %1044 = stablehlo.slice %843 [2:3, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %1045 = stablehlo.reshape %1044 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_327 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1046 = func.call @_where(%1043, %1045, %cst_327) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %1047 = stablehlo.add %1041, %1046 : tensor<32x32xf32>
      %c_328 = stablehlo.constant dense<1> : tensor<i32>
      %1048 = stablehlo.broadcast_in_dim %c_328, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %1049 = stablehlo.compare EQ, %740, %1048, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %1050 = stablehlo.slice %843 [3:4, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %1051 = stablehlo.reshape %1050 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_329 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1052 = func.call @_where(%1049, %1051, %cst_329) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %1053 = stablehlo.add %1047, %1052 : tensor<32x32xf32>
      %c_330 = stablehlo.constant dense<0> : tensor<i32>
      %1054 = stablehlo.broadcast_in_dim %c_330, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %1055 = stablehlo.compare EQ, %740, %1054, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %1056 = stablehlo.slice %843 [4:5, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %1057 = stablehlo.reshape %1056 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_331 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1058 = func.call @_where(%1055, %1057, %cst_331) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %1059 = stablehlo.add %1053, %1058 : tensor<32x32xf32>
      %c_332 = stablehlo.constant dense<-1> : tensor<i32>
      %1060 = stablehlo.broadcast_in_dim %c_332, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %1061 = stablehlo.compare EQ, %740, %1060, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %1062 = stablehlo.slice %843 [5:6, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %1063 = stablehlo.reshape %1062 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_333 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1064 = func.call @_where(%1061, %1063, %cst_333) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %1065 = stablehlo.add %1059, %1064 : tensor<32x32xf32>
      %cst_334 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1066 = stablehlo.broadcast_in_dim %cst_334, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
      %c_335 = stablehlo.constant dense<5> : tensor<i32>
      %1067 = stablehlo.broadcast_in_dim %c_335, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %1068 = stablehlo.compare EQ, %740, %1067, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %1069 = stablehlo.slice %843 [0:1, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %1070 = stablehlo.reshape %1069 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_336 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1071 = func.call @_where(%1068, %1070, %cst_336) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %1072 = stablehlo.add %1066, %1071 : tensor<32x32xf32>
      %c_337 = stablehlo.constant dense<4> : tensor<i32>
      %1073 = stablehlo.broadcast_in_dim %c_337, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %1074 = stablehlo.compare EQ, %740, %1073, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %1075 = stablehlo.slice %843 [1:2, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %1076 = stablehlo.reshape %1075 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_338 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1077 = func.call @_where(%1074, %1076, %cst_338) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %1078 = stablehlo.add %1072, %1077 : tensor<32x32xf32>
      %c_339 = stablehlo.constant dense<3> : tensor<i32>
      %1079 = stablehlo.broadcast_in_dim %c_339, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %1080 = stablehlo.compare EQ, %740, %1079, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %1081 = stablehlo.slice %843 [2:3, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %1082 = stablehlo.reshape %1081 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_340 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1083 = func.call @_where(%1080, %1082, %cst_340) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %1084 = stablehlo.add %1078, %1083 : tensor<32x32xf32>
      %c_341 = stablehlo.constant dense<2> : tensor<i32>
      %1085 = stablehlo.broadcast_in_dim %c_341, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %1086 = stablehlo.compare EQ, %740, %1085, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %1087 = stablehlo.slice %843 [3:4, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %1088 = stablehlo.reshape %1087 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_342 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1089 = func.call @_where(%1086, %1088, %cst_342) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %1090 = stablehlo.add %1084, %1089 : tensor<32x32xf32>
      %c_343 = stablehlo.constant dense<1> : tensor<i32>
      %1091 = stablehlo.broadcast_in_dim %c_343, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %1092 = stablehlo.compare EQ, %740, %1091, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %1093 = stablehlo.slice %843 [4:5, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %1094 = stablehlo.reshape %1093 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_344 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1095 = func.call @_where(%1092, %1094, %cst_344) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %1096 = stablehlo.add %1090, %1095 : tensor<32x32xf32>
      %c_345 = stablehlo.constant dense<0> : tensor<i32>
      %1097 = stablehlo.broadcast_in_dim %c_345, dims = [] : (tensor<i32>) -> tensor<32x32xi32>
      %1098 = stablehlo.compare EQ, %740, %1097, SIGNED : (tensor<32x32xi32>, tensor<32x32xi32>) -> tensor<32x32xi1>
      %1099 = stablehlo.slice %843 [5:6, 0:32, 0:32] : (tensor<6x32x32xf32>) -> tensor<1x32x32xf32>
      %1100 = stablehlo.reshape %1099 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %cst_346 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1101 = func.call @_where(%1098, %1100, %cst_346) : (tensor<32x32xi1>, tensor<32x32xf32>, tensor<f32>) -> tensor<32x32xf32>
      %1102 = stablehlo.add %1096, %1101 : tensor<32x32xf32>
      %1103 = stablehlo.broadcast_in_dim %880, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %1104 = stablehlo.broadcast_in_dim %917, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %1105 = stablehlo.broadcast_in_dim %954, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %1106 = stablehlo.broadcast_in_dim %991, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %1107 = stablehlo.broadcast_in_dim %1028, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %1108 = stablehlo.broadcast_in_dim %1065, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %1109 = stablehlo.broadcast_in_dim %1102, dims = [1, 2] : (tensor<32x32xf32>) -> tensor<1x32x32xf32>
      %1110 = stablehlo.concatenate %1103, %1104, %1105, %1106, %1107, %1108, %1109, dim = 0 : (tensor<1x32x32xf32>, tensor<1x32x32xf32>, tensor<1x32x32xf32>, tensor<1x32x32xf32>, tensor<1x32x32xf32>, tensor<1x32x32xf32>, tensor<1x32x32xf32>) -> tensor<7x32x32xf32>
      %c_347 = stablehlo.constant dense<0> : tensor<i32>
      %1111 = func.call @_pad_16(%733, %c_347) : (tensor<32x32x32x32xf32>, tensor<i32>) -> tensor<32x32x32x38xf32>
      %cst_348 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1112 = stablehlo.broadcast_in_dim %cst_348, dims = [] : (tensor<f32>) -> tensor<32x32x32x32xf32>
      %1113 = stablehlo.slice %1111 [0:32, 0:32, 0:32, 6:38] : (tensor<32x32x32x38xf32>) -> tensor<32x32x32x32xf32>
      %1114 = stablehlo.slice %1110 [0:1, 0:32, 0:32] : (tensor<7x32x32xf32>) -> tensor<1x32x32xf32>
      %1115 = stablehlo.reshape %1114 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %1116 = stablehlo.broadcast_in_dim %1115, dims = [0, 1] : (tensor<32x32xf32>) -> tensor<32x32x1x1xf32>
      %1117 = stablehlo.broadcast_in_dim %1116, dims = [0, 1, 2, 3] : (tensor<32x32x1x1xf32>) -> tensor<32x32x32x32xf32>
      %1118 = stablehlo.multiply %1117, %1113 : tensor<32x32x32x32xf32>
      %1119 = stablehlo.add %1112, %1118 : tensor<32x32x32x32xf32>
      %1120 = stablehlo.slice %1111 [0:32, 0:32, 0:32, 5:37] : (tensor<32x32x32x38xf32>) -> tensor<32x32x32x32xf32>
      %1121 = stablehlo.slice %1110 [1:2, 0:32, 0:32] : (tensor<7x32x32xf32>) -> tensor<1x32x32xf32>
      %1122 = stablehlo.reshape %1121 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %1123 = stablehlo.broadcast_in_dim %1122, dims = [0, 1] : (tensor<32x32xf32>) -> tensor<32x32x1x1xf32>
      %1124 = stablehlo.broadcast_in_dim %1123, dims = [0, 1, 2, 3] : (tensor<32x32x1x1xf32>) -> tensor<32x32x32x32xf32>
      %1125 = stablehlo.multiply %1124, %1120 : tensor<32x32x32x32xf32>
      %1126 = stablehlo.add %1119, %1125 : tensor<32x32x32x32xf32>
      %1127 = stablehlo.slice %1111 [0:32, 0:32, 0:32, 4:36] : (tensor<32x32x32x38xf32>) -> tensor<32x32x32x32xf32>
      %1128 = stablehlo.slice %1110 [2:3, 0:32, 0:32] : (tensor<7x32x32xf32>) -> tensor<1x32x32xf32>
      %1129 = stablehlo.reshape %1128 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %1130 = stablehlo.broadcast_in_dim %1129, dims = [0, 1] : (tensor<32x32xf32>) -> tensor<32x32x1x1xf32>
      %1131 = stablehlo.broadcast_in_dim %1130, dims = [0, 1, 2, 3] : (tensor<32x32x1x1xf32>) -> tensor<32x32x32x32xf32>
      %1132 = stablehlo.multiply %1131, %1127 : tensor<32x32x32x32xf32>
      %1133 = stablehlo.add %1126, %1132 : tensor<32x32x32x32xf32>
      %1134 = stablehlo.slice %1111 [0:32, 0:32, 0:32, 3:35] : (tensor<32x32x32x38xf32>) -> tensor<32x32x32x32xf32>
      %1135 = stablehlo.slice %1110 [3:4, 0:32, 0:32] : (tensor<7x32x32xf32>) -> tensor<1x32x32xf32>
      %1136 = stablehlo.reshape %1135 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %1137 = stablehlo.broadcast_in_dim %1136, dims = [0, 1] : (tensor<32x32xf32>) -> tensor<32x32x1x1xf32>
      %1138 = stablehlo.broadcast_in_dim %1137, dims = [0, 1, 2, 3] : (tensor<32x32x1x1xf32>) -> tensor<32x32x32x32xf32>
      %1139 = stablehlo.multiply %1138, %1134 : tensor<32x32x32x32xf32>
      %1140 = stablehlo.add %1133, %1139 : tensor<32x32x32x32xf32>
      %1141 = stablehlo.slice %1111 [0:32, 0:32, 0:32, 2:34] : (tensor<32x32x32x38xf32>) -> tensor<32x32x32x32xf32>
      %1142 = stablehlo.slice %1110 [4:5, 0:32, 0:32] : (tensor<7x32x32xf32>) -> tensor<1x32x32xf32>
      %1143 = stablehlo.reshape %1142 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %1144 = stablehlo.broadcast_in_dim %1143, dims = [0, 1] : (tensor<32x32xf32>) -> tensor<32x32x1x1xf32>
      %1145 = stablehlo.broadcast_in_dim %1144, dims = [0, 1, 2, 3] : (tensor<32x32x1x1xf32>) -> tensor<32x32x32x32xf32>
      %1146 = stablehlo.multiply %1145, %1141 : tensor<32x32x32x32xf32>
      %1147 = stablehlo.add %1140, %1146 : tensor<32x32x32x32xf32>
      %1148 = stablehlo.slice %1111 [0:32, 0:32, 0:32, 1:33] : (tensor<32x32x32x38xf32>) -> tensor<32x32x32x32xf32>
      %1149 = stablehlo.slice %1110 [5:6, 0:32, 0:32] : (tensor<7x32x32xf32>) -> tensor<1x32x32xf32>
      %1150 = stablehlo.reshape %1149 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %1151 = stablehlo.broadcast_in_dim %1150, dims = [0, 1] : (tensor<32x32xf32>) -> tensor<32x32x1x1xf32>
      %1152 = stablehlo.broadcast_in_dim %1151, dims = [0, 1, 2, 3] : (tensor<32x32x1x1xf32>) -> tensor<32x32x32x32xf32>
      %1153 = stablehlo.multiply %1152, %1148 : tensor<32x32x32x32xf32>
      %1154 = stablehlo.add %1147, %1153 : tensor<32x32x32x32xf32>
      %1155 = stablehlo.slice %1111 [0:32, 0:32, 0:32, 0:32] : (tensor<32x32x32x38xf32>) -> tensor<32x32x32x32xf32>
      %1156 = stablehlo.slice %1110 [6:7, 0:32, 0:32] : (tensor<7x32x32xf32>) -> tensor<1x32x32xf32>
      %1157 = stablehlo.reshape %1156 : (tensor<1x32x32xf32>) -> tensor<32x32xf32>
      %1158 = stablehlo.broadcast_in_dim %1157, dims = [0, 1] : (tensor<32x32xf32>) -> tensor<32x32x1x1xf32>
      %1159 = stablehlo.broadcast_in_dim %1158, dims = [0, 1, 2, 3] : (tensor<32x32x1x1xf32>) -> tensor<32x32x32x32xf32>
      %1160 = stablehlo.multiply %1159, %1155 : tensor<32x32x32x32xf32>
      %1161 = stablehlo.add %1154, %1160 : tensor<32x32x32x32xf32>
      %1162 = stablehlo.slice %1161 [0:32, 0:32, 0:32, 0:16] : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x16xf32>
      %1163 = func.call @_roll_static_7(%1162) : (tensor<32x32x32x16xf32>) -> tensor<32x32x32x16xf32>
      %1164 = stablehlo.slice %1161 [0:32, 0:32, 0:32, 16:32] : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x16xf32>
      %1165 = func.call @_roll_static_8(%1164) : (tensor<32x32x32x16xf32>) -> tensor<32x32x32x16xf32>
      %1166 = stablehlo.concatenate %1163, %1165, dim = 3 : (tensor<32x32x32x16xf32>, tensor<32x32x32x16xf32>) -> tensor<32x32x32x32xf32>
      %cst_349 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1167 = stablehlo.broadcast_in_dim %cst_349, dims = [] : (tensor<f32>) -> tensor<32x32x32x32xf32>
      %1168 = func.call @_roll_static_9(%1166) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %1169 = stablehlo.slice %208 [0:1, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %1170 = stablehlo.reshape %1169 : (tensor<1x32xf32>) -> tensor<32xf32>
      %1171 = stablehlo.reshape %1170 : (tensor<32xf32>) -> tensor<1x1x1x32xf32>
      %1172 = stablehlo.broadcast_in_dim %1171, dims = [0, 1, 2, 3] : (tensor<1x1x1x32xf32>) -> tensor<32x32x32x32xf32>
      %1173 = stablehlo.multiply %1168, %1172 : tensor<32x32x32x32xf32>
      %1174 = stablehlo.add %1167, %1173 : tensor<32x32x32x32xf32>
      %1175 = func.call @_roll_static_10(%1166) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %1176 = stablehlo.slice %208 [1:2, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %1177 = stablehlo.reshape %1176 : (tensor<1x32xf32>) -> tensor<32xf32>
      %1178 = stablehlo.reshape %1177 : (tensor<32xf32>) -> tensor<1x1x1x32xf32>
      %1179 = stablehlo.broadcast_in_dim %1178, dims = [0, 1, 2, 3] : (tensor<1x1x1x32xf32>) -> tensor<32x32x32x32xf32>
      %1180 = stablehlo.multiply %1175, %1179 : tensor<32x32x32x32xf32>
      %1181 = stablehlo.add %1174, %1180 : tensor<32x32x32x32xf32>
      %1182 = func.call @_roll_static_11(%1166) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %1183 = stablehlo.slice %208 [2:3, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %1184 = stablehlo.reshape %1183 : (tensor<1x32xf32>) -> tensor<32xf32>
      %1185 = stablehlo.reshape %1184 : (tensor<32xf32>) -> tensor<1x1x1x32xf32>
      %1186 = stablehlo.broadcast_in_dim %1185, dims = [0, 1, 2, 3] : (tensor<1x1x1x32xf32>) -> tensor<32x32x32x32xf32>
      %1187 = stablehlo.multiply %1182, %1186 : tensor<32x32x32x32xf32>
      %1188 = stablehlo.add %1181, %1187 : tensor<32x32x32x32xf32>
      %1189 = func.call @_roll_static_12(%1166) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %1190 = stablehlo.slice %208 [3:4, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %1191 = stablehlo.reshape %1190 : (tensor<1x32xf32>) -> tensor<32xf32>
      %1192 = stablehlo.reshape %1191 : (tensor<32xf32>) -> tensor<1x1x1x32xf32>
      %1193 = stablehlo.broadcast_in_dim %1192, dims = [0, 1, 2, 3] : (tensor<1x1x1x32xf32>) -> tensor<32x32x32x32xf32>
      %1194 = stablehlo.multiply %1189, %1193 : tensor<32x32x32x32xf32>
      %1195 = stablehlo.add %1188, %1194 : tensor<32x32x32x32xf32>
      %1196 = func.call @_roll_static_13(%1166) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %1197 = stablehlo.slice %208 [4:5, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %1198 = stablehlo.reshape %1197 : (tensor<1x32xf32>) -> tensor<32xf32>
      %1199 = stablehlo.reshape %1198 : (tensor<32xf32>) -> tensor<1x1x1x32xf32>
      %1200 = stablehlo.broadcast_in_dim %1199, dims = [0, 1, 2, 3] : (tensor<1x1x1x32xf32>) -> tensor<32x32x32x32xf32>
      %1201 = stablehlo.multiply %1196, %1200 : tensor<32x32x32x32xf32>
      %1202 = stablehlo.add %1195, %1201 : tensor<32x32x32x32xf32>
      %1203 = func.call @_roll_static_14(%1166) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %1204 = stablehlo.slice %208 [5:6, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %1205 = stablehlo.reshape %1204 : (tensor<1x32xf32>) -> tensor<32xf32>
      %1206 = stablehlo.reshape %1205 : (tensor<32xf32>) -> tensor<1x1x1x32xf32>
      %1207 = stablehlo.broadcast_in_dim %1206, dims = [0, 1, 2, 3] : (tensor<1x1x1x32xf32>) -> tensor<32x32x32x32xf32>
      %1208 = stablehlo.multiply %1203, %1207 : tensor<32x32x32x32xf32>
      %1209 = stablehlo.add %1202, %1208 : tensor<32x32x32x32xf32>
      %1210 = stablehlo.slice %1209 [0:32, 0:32, 0:16, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<32x32x16x32xf32>
      %1211 = func.call @_roll_static(%1210) : (tensor<32x32x16x32xf32>) -> tensor<32x32x16x32xf32>
      %1212 = stablehlo.slice %1209 [0:32, 0:32, 16:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<32x32x16x32xf32>
      %1213 = func.call @_roll_static_0(%1212) : (tensor<32x32x16x32xf32>) -> tensor<32x32x16x32xf32>
      %1214 = stablehlo.concatenate %1211, %1213, dim = 2 : (tensor<32x32x16x32xf32>, tensor<32x32x16x32xf32>) -> tensor<32x32x32x32xf32>
      %cst_350 = stablehlo.constant dense<0.000000e+00> : tensor<f32>
      %1215 = stablehlo.broadcast_in_dim %cst_350, dims = [] : (tensor<f32>) -> tensor<32x32x32x32xf32>
      %1216 = func.call @_roll_static_1(%1214) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %1217 = stablehlo.slice %105 [0:1, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %1218 = stablehlo.reshape %1217 : (tensor<1x32xf32>) -> tensor<32xf32>
      %1219 = stablehlo.reshape %1218 : (tensor<32xf32>) -> tensor<1x1x32x1xf32>
      %1220 = stablehlo.broadcast_in_dim %1219, dims = [0, 1, 2, 3] : (tensor<1x1x32x1xf32>) -> tensor<32x32x32x32xf32>
      %1221 = stablehlo.multiply %1216, %1220 : tensor<32x32x32x32xf32>
      %1222 = stablehlo.add %1215, %1221 : tensor<32x32x32x32xf32>
      %1223 = func.call @_roll_static_2(%1214) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %1224 = stablehlo.slice %105 [1:2, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %1225 = stablehlo.reshape %1224 : (tensor<1x32xf32>) -> tensor<32xf32>
      %1226 = stablehlo.reshape %1225 : (tensor<32xf32>) -> tensor<1x1x32x1xf32>
      %1227 = stablehlo.broadcast_in_dim %1226, dims = [0, 1, 2, 3] : (tensor<1x1x32x1xf32>) -> tensor<32x32x32x32xf32>
      %1228 = stablehlo.multiply %1223, %1227 : tensor<32x32x32x32xf32>
      %1229 = stablehlo.add %1222, %1228 : tensor<32x32x32x32xf32>
      %1230 = func.call @_roll_static_3(%1214) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %1231 = stablehlo.slice %105 [2:3, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %1232 = stablehlo.reshape %1231 : (tensor<1x32xf32>) -> tensor<32xf32>
      %1233 = stablehlo.reshape %1232 : (tensor<32xf32>) -> tensor<1x1x32x1xf32>
      %1234 = stablehlo.broadcast_in_dim %1233, dims = [0, 1, 2, 3] : (tensor<1x1x32x1xf32>) -> tensor<32x32x32x32xf32>
      %1235 = stablehlo.multiply %1230, %1234 : tensor<32x32x32x32xf32>
      %1236 = stablehlo.add %1229, %1235 : tensor<32x32x32x32xf32>
      %1237 = func.call @_roll_static_4(%1214) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %1238 = stablehlo.slice %105 [3:4, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %1239 = stablehlo.reshape %1238 : (tensor<1x32xf32>) -> tensor<32xf32>
      %1240 = stablehlo.reshape %1239 : (tensor<32xf32>) -> tensor<1x1x32x1xf32>
      %1241 = stablehlo.broadcast_in_dim %1240, dims = [0, 1, 2, 3] : (tensor<1x1x32x1xf32>) -> tensor<32x32x32x32xf32>
      %1242 = stablehlo.multiply %1237, %1241 : tensor<32x32x32x32xf32>
      %1243 = stablehlo.add %1236, %1242 : tensor<32x32x32x32xf32>
      %1244 = func.call @_roll_static_5(%1214) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %1245 = stablehlo.slice %105 [4:5, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %1246 = stablehlo.reshape %1245 : (tensor<1x32xf32>) -> tensor<32xf32>
      %1247 = stablehlo.reshape %1246 : (tensor<32xf32>) -> tensor<1x1x32x1xf32>
      %1248 = stablehlo.broadcast_in_dim %1247, dims = [0, 1, 2, 3] : (tensor<1x1x32x1xf32>) -> tensor<32x32x32x32xf32>
      %1249 = stablehlo.multiply %1244, %1248 : tensor<32x32x32x32xf32>
      %1250 = stablehlo.add %1243, %1249 : tensor<32x32x32x32xf32>
      %1251 = func.call @_roll_static_6(%1214) : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
      %1252 = stablehlo.slice %105 [5:6, 0:32] : (tensor<6x32xf32>) -> tensor<1x32xf32>
      %1253 = stablehlo.reshape %1252 : (tensor<1x32xf32>) -> tensor<32xf32>
      %1254 = stablehlo.reshape %1253 : (tensor<32xf32>) -> tensor<1x1x32x1xf32>
      %1255 = stablehlo.broadcast_in_dim %1254, dims = [0, 1, 2, 3] : (tensor<1x1x32x1xf32>) -> tensor<32x32x32x32xf32>
      %1256 = stablehlo.multiply %1251, %1255 : tensor<32x32x32x32xf32>
      %1257 = stablehlo.add %1250, %1256 : tensor<32x32x32x32xf32>
      %c_351 = stablehlo.constant dense<1> : tensor<i32>
      %1258 = stablehlo.add %iterArg_15, %c_351 : tensor<i32>
      stablehlo.return %iterArg, %iterArg_11, %iterArg_12, %iterArg_13, %iterArg_14, %1258, %1257, %305#2, %305#3 : tensor<32xf32>, tensor<32xf32>, tensor<32x1xf32>, tensor<1x17xf32>, tensor<32x17xf32>, tensor<i32>, tensor<32x32x32x32xf32>, tensor<32x32xf32>, tensor<32x32xf32>
    }
    %cst_9 = stablehlo.constant dense<1.500000e-01> : tensor<f32>
    %1 = stablehlo.add %arg4, %cst_9 : tensor<f32>
    %c_10 = stablehlo.constant dense<3> : tensor<i32>
    %2 = stablehlo.add %arg5, %c_10 : tensor<i32>
    return %cst_4, %cst_5, %cst_6, %cst_7, %cst_1, %cst_2, %cst_3, %c, %0#7, %0#8, %0#6, %arg3, %1, %2 : tensor<32xf32>, tensor<32xf32>, tensor<32xf32>, tensor<32xf32>, tensor<32x1xf32>, tensor<1x17xf32>, tensor<32x17xf32>, tensor<6xi32>, tensor<32x32xf32>, tensor<32x32xf32>, tensor<32x32x32x32xf32>, tensor<32x32xf32>, tensor<f32>, tensor<i32>
  }
  func.func private @_roll_static(%arg0: tensor<32x32x16x32xf32>) -> tensor<32x32x16x32xf32> {
    %0 = stablehlo.slice %arg0 [1:32, 0:32, 0:16, 0:32] : (tensor<32x32x16x32xf32>) -> tensor<31x32x16x32xf32>
    %1 = stablehlo.slice %arg0 [0:1, 0:32, 0:16, 0:32] : (tensor<32x32x16x32xf32>) -> tensor<1x32x16x32xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 0 : (tensor<31x32x16x32xf32>, tensor<1x32x16x32xf32>) -> tensor<32x32x16x32xf32>
    return %2 : tensor<32x32x16x32xf32>
  }
  func.func private @_roll_static_0(%arg0: tensor<32x32x16x32xf32>) -> tensor<32x32x16x32xf32> {
    %0 = stablehlo.slice %arg0 [0:32, 0:32, 0:16, 0:32] : (tensor<32x32x16x32xf32>) -> tensor<32x32x16x32xf32>
    %1 = stablehlo.slice %arg0 [0:0, 0:32, 0:16, 0:32] : (tensor<32x32x16x32xf32>) -> tensor<0x32x16x32xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 0 : (tensor<32x32x16x32xf32>, tensor<0x32x16x32xf32>) -> tensor<32x32x16x32xf32>
    return %2 : tensor<32x32x16x32xf32>
  }
  func.func private @_roll_static_1(%arg0: tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32> {
    %0 = stablehlo.slice %arg0 [2:32, 0:32, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<30x32x32x32xf32>
    %1 = stablehlo.slice %arg0 [0:2, 0:32, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<2x32x32x32xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 0 : (tensor<30x32x32x32xf32>, tensor<2x32x32x32xf32>) -> tensor<32x32x32x32xf32>
    return %2 : tensor<32x32x32x32xf32>
  }
  func.func private @_roll_static_2(%arg0: tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32> {
    %0 = stablehlo.slice %arg0 [1:32, 0:32, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<31x32x32x32xf32>
    %1 = stablehlo.slice %arg0 [0:1, 0:32, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<1x32x32x32xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 0 : (tensor<31x32x32x32xf32>, tensor<1x32x32x32xf32>) -> tensor<32x32x32x32xf32>
    return %2 : tensor<32x32x32x32xf32>
  }
  func.func private @_roll_static_3(%arg0: tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32> {
    %0 = stablehlo.slice %arg0 [0:32, 0:32, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
    %1 = stablehlo.slice %arg0 [0:0, 0:32, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<0x32x32x32xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 0 : (tensor<32x32x32x32xf32>, tensor<0x32x32x32xf32>) -> tensor<32x32x32x32xf32>
    return %2 : tensor<32x32x32x32xf32>
  }
  func.func private @_roll_static_4(%arg0: tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32> {
    %0 = stablehlo.slice %arg0 [31:32, 0:32, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<1x32x32x32xf32>
    %1 = stablehlo.slice %arg0 [0:31, 0:32, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<31x32x32x32xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 0 : (tensor<1x32x32x32xf32>, tensor<31x32x32x32xf32>) -> tensor<32x32x32x32xf32>
    return %2 : tensor<32x32x32x32xf32>
  }
  func.func private @_roll_static_5(%arg0: tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32> {
    %0 = stablehlo.slice %arg0 [30:32, 0:32, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<2x32x32x32xf32>
    %1 = stablehlo.slice %arg0 [0:30, 0:32, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<30x32x32x32xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 0 : (tensor<2x32x32x32xf32>, tensor<30x32x32x32xf32>) -> tensor<32x32x32x32xf32>
    return %2 : tensor<32x32x32x32xf32>
  }
  func.func private @_roll_static_6(%arg0: tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32> {
    %0 = stablehlo.slice %arg0 [29:32, 0:32, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<3x32x32x32xf32>
    %1 = stablehlo.slice %arg0 [0:29, 0:32, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<29x32x32x32xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 0 : (tensor<3x32x32x32xf32>, tensor<29x32x32x32xf32>) -> tensor<32x32x32x32xf32>
    return %2 : tensor<32x32x32x32xf32>
  }
  func.func private @_roll_static_7(%arg0: tensor<32x32x32x16xf32>) -> tensor<32x32x32x16xf32> {
    %0 = stablehlo.slice %arg0 [0:32, 1:32, 0:32, 0:16] : (tensor<32x32x32x16xf32>) -> tensor<32x31x32x16xf32>
    %1 = stablehlo.slice %arg0 [0:32, 0:1, 0:32, 0:16] : (tensor<32x32x32x16xf32>) -> tensor<32x1x32x16xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 1 : (tensor<32x31x32x16xf32>, tensor<32x1x32x16xf32>) -> tensor<32x32x32x16xf32>
    return %2 : tensor<32x32x32x16xf32>
  }
  func.func private @_roll_static_8(%arg0: tensor<32x32x32x16xf32>) -> tensor<32x32x32x16xf32> {
    %0 = stablehlo.slice %arg0 [0:32, 0:32, 0:32, 0:16] : (tensor<32x32x32x16xf32>) -> tensor<32x32x32x16xf32>
    %1 = stablehlo.slice %arg0 [0:32, 0:0, 0:32, 0:16] : (tensor<32x32x32x16xf32>) -> tensor<32x0x32x16xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 1 : (tensor<32x32x32x16xf32>, tensor<32x0x32x16xf32>) -> tensor<32x32x32x16xf32>
    return %2 : tensor<32x32x32x16xf32>
  }
  func.func private @_roll_static_9(%arg0: tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32> {
    %0 = stablehlo.slice %arg0 [0:32, 2:32, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<32x30x32x32xf32>
    %1 = stablehlo.slice %arg0 [0:32, 0:2, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<32x2x32x32xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 1 : (tensor<32x30x32x32xf32>, tensor<32x2x32x32xf32>) -> tensor<32x32x32x32xf32>
    return %2 : tensor<32x32x32x32xf32>
  }
  func.func private @_roll_static_10(%arg0: tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32> {
    %0 = stablehlo.slice %arg0 [0:32, 1:32, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<32x31x32x32xf32>
    %1 = stablehlo.slice %arg0 [0:32, 0:1, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<32x1x32x32xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 1 : (tensor<32x31x32x32xf32>, tensor<32x1x32x32xf32>) -> tensor<32x32x32x32xf32>
    return %2 : tensor<32x32x32x32xf32>
  }
  func.func private @_roll_static_11(%arg0: tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32> {
    %0 = stablehlo.slice %arg0 [0:32, 0:32, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32>
    %1 = stablehlo.slice %arg0 [0:32, 0:0, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<32x0x32x32xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 1 : (tensor<32x32x32x32xf32>, tensor<32x0x32x32xf32>) -> tensor<32x32x32x32xf32>
    return %2 : tensor<32x32x32x32xf32>
  }
  func.func private @_roll_static_12(%arg0: tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32> {
    %0 = stablehlo.slice %arg0 [0:32, 31:32, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<32x1x32x32xf32>
    %1 = stablehlo.slice %arg0 [0:32, 0:31, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<32x31x32x32xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 1 : (tensor<32x1x32x32xf32>, tensor<32x31x32x32xf32>) -> tensor<32x32x32x32xf32>
    return %2 : tensor<32x32x32x32xf32>
  }
  func.func private @_roll_static_13(%arg0: tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32> {
    %0 = stablehlo.slice %arg0 [0:32, 30:32, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<32x2x32x32xf32>
    %1 = stablehlo.slice %arg0 [0:32, 0:30, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<32x30x32x32xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 1 : (tensor<32x2x32x32xf32>, tensor<32x30x32x32xf32>) -> tensor<32x32x32x32xf32>
    return %2 : tensor<32x32x32x32xf32>
  }
  func.func private @_roll_static_14(%arg0: tensor<32x32x32x32xf32>) -> tensor<32x32x32x32xf32> {
    %0 = stablehlo.slice %arg0 [0:32, 29:32, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<32x3x32x32xf32>
    %1 = stablehlo.slice %arg0 [0:32, 0:29, 0:32, 0:32] : (tensor<32x32x32x32xf32>) -> tensor<32x29x32x32xf32>
    %2 = stablehlo.concatenate %0, %1, dim = 1 : (tensor<32x3x32x32xf32>, tensor<32x29x32x32xf32>) -> tensor<32x32x32x32xf32>
    return %2 : tensor<32x32x32x32xf32>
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
    %12 = call @fft_15(%11) : (tensor<32x17xcomplex<f32>>) -> tensor<32x32xf32>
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
    %23 = call @fft_15(%17) : (tensor<32x17xcomplex<f32>>) -> tensor<32x32xf32>
    %24 = call @fft_15(%22) : (tensor<32x17xcomplex<f32>>) -> tensor<32x32xf32>
    return %23, %24, %8, %12 : tensor<32x32xf32>, tensor<32x32xf32>, tensor<32x32xf32>, tensor<32x32xf32>
  }
  func.func private @fft(%arg0: tensor<32x32xf32>) -> tensor<32x17xcomplex<f32>> {
    %0 = stablehlo.fft %arg0, type = RFFT, length = [32, 32] : (tensor<32x32xf32>) -> tensor<32x17xcomplex<f32>>
    return %0 : tensor<32x17xcomplex<f32>>
  }
  func.func private @fft_15(%arg0: tensor<32x17xcomplex<f32>>) -> tensor<32x32xf32> {
    %0 = stablehlo.fft %arg0, type = IRFFT, length = [32, 32] : (tensor<32x17xcomplex<f32>>) -> tensor<32x32xf32>
    return %0 : tensor<32x32xf32>
  }
  func.func private @_where(%arg0: tensor<32x32xi1>, %arg1: tensor<32x32xf32>, %arg2: tensor<f32>) -> tensor<32x32xf32> {
    %0 = stablehlo.convert %arg2 : tensor<f32>
    %1 = stablehlo.broadcast_in_dim %0, dims = [] : (tensor<f32>) -> tensor<32x32xf32>
    %2 = stablehlo.select %arg0, %arg1, %1 : tensor<32x32xi1>, tensor<32x32xf32>
    return %2 : tensor<32x32xf32>
  }
  func.func private @_pad(%arg0: tensor<32x32x32x32xf32>, %arg1: tensor<i32>) -> tensor<32x32x38x32xf32> {
    %0 = stablehlo.convert %arg1 : (tensor<i32>) -> tensor<f32>
    %1 = stablehlo.pad %arg0, %0, low = [0, 0, 3, 0], high = [0, 0, 3, 0], interior = [0, 0, 0, 0] : (tensor<32x32x32x32xf32>, tensor<f32>) -> tensor<32x32x38x32xf32>
    return %1 : tensor<32x32x38x32xf32>
  }
  func.func private @_pad_16(%arg0: tensor<32x32x32x32xf32>, %arg1: tensor<i32>) -> tensor<32x32x32x38xf32> {
    %0 = stablehlo.convert %arg1 : (tensor<i32>) -> tensor<f32>
    %1 = stablehlo.pad %arg0, %0, low = [0, 0, 0, 3], high = [0, 0, 0, 3], interior = [0, 0, 0, 0] : (tensor<32x32x32x32xf32>, tensor<f32>) -> tensor<32x32x32x38xf32>
    return %1 : tensor<32x32x32x38xf32>
  }
}
