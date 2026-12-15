Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797355008;
	b=QQ1syorxH+5P5o6PyJHieOjaz5GocO/30hBg33X6rQeCR723/uQND5ds43LUzblV6sdv
	 tqtGQN9MJXWQlY8wPaH0w1uT7LEul5rBzsHfLpWcIt1ctDQU37G7kKz8YGydOfjecKPPW
	 qBX2DTiVHynnm0FPaLqgap9GWdU6kRQ0SeNIrQHx+5OMm7bRyqWd9cFP+JSjiZfVsZWFs
	 R2h8MF+F5XMxmEoEX9zogFp+KK8+1GoCH/7MtzHzJ2y9o2DYUAPYn5d7Bqmo8qTLr18w0
	 fmlqpzRF5fM2M+qayfzBXtDzlLraz9iC7fuQSi4meJUguzc1OxKmN8dKzAdzg7XZs1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355008;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TPLJW/RCvoTCvs0cQbVw5LONwsO1LXCrgn2NQgQrohM=;
	b=EQBb0BiWYY155q+oaCPHVu73COeZwK0S1XCxB4rqqeZbmRqcTScS3xFL7xd87is7Hf+j
	 rkXVkf2SW8lSyseGrGdeaungw9yPG+QNtlDba/G0Zamvp9eZsQ+fY8zEnmU34qmWhNheL
	 FgT54NrOMRaqlPxJ+qAzQxhLRGTI1mXxSeCaadXKSVMy6ZvH4TQIzYnUDWOQSFkTA73Wc
	 h9Vd1Z3TTzCDRor/56oqWMhW/fPTokmM0Ht6DgL46Izad/qt0zDgE8nEdBEybCBS+/03N
	 YXthUQmFENvT8iWvUZytN2nAOtKkitQ1fTMMlzDgpwpqHv2HS08k1koZSHdWBUXusgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fA3bsTeF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B501606A69C;
	Tue, 15 Dec 2026 17:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fA3bsTeF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797355008;
	b=DqQXV2qhpknA+MTDiuu7V7Gr1IdoeME4PEHZrn+jfOEatLaXvck6vN3lPszlCQvCwvS1
	 0TqEAf04otkPSs8I7AOvNdM4nUwKVWgoBhngFx5GvDE5sHriC5Be1ldVwU/tIfg+k1aoO
	 TD0ZXlJ00jI5ZfwMhxk+xzXHDylFg5FxtfpU65DzNUVVoLJM8zhu72I9VgHvV7i2sh838
	 38VSjCLyzzM1kXZwnwRaieSrZBpfgTlDi6EG4a8bJ7Z8OP+S1v+PCmzFQH/3bCdeLmDu8
	 6HoeU2JJxyaxzmxzd9tJWssSlHAKOS11KLMPzI9AM/MYcHeErPYDundeWKv3NyXaALA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797355008;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TPLJW/RCvoTCvs0cQbVw5LONwsO1LXCrgn2NQgQrohM=;
	b=oW1f3uWRVqRM03YRLbvf5vmOrKKiTZep4ncFR6AHYO1MihH9EEtrGY+Cyw9VI3woYWnk
	 GO1ROtEwWdWbZY/3UVwCQTI1TjohOkH3GA6BEyC4+esna8SUPB+eWPwzwU7WvMfgYW7MV
	 ErVbGN8GWL3O31LEogXqm2hz+6HWvFAGBXLOtCidlJciSPSB0rCSzXu5C6pE/ety0+ctR
	 GvradWkdJInhJCKA/3JxH6wULHyzQbqjfGIPC77qTJSzr0nJxtrhYY3ADzDGGHYagM1Aw
	 X+WhQKAGqPGM7fPduITA/yY+1mkzMGowmbUowHrBXG+668VNOeJc9mjVN2opbkLlyJg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C04341F01569;
	Tue, 15 Dec 2026 17:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355008;
	bh=TPLJW/RCvoTCvs0cQbVw5LONwsO1LXCrgn2NQgQrohM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fA3bsTeFtSYJDIpcIK4FHBGHefYc4BWuboFy/wNsadFgKKL2OdW8IMV1Ccj7Ytoi5
	 Ij4aY5HzIsPjLysExkAPQSOmzX/d1DO/Fh0w+BJAg46/Q+sGSEV9AqIFF9Jnr9P5m6
	 AYAXjrPccPfRmkndO3ldCcolU/QK4RElH6yo00IKgrx4VHtT5bfAe13PWdcbY+J0pW
	 yf8ZYcwNDDAsrn92zUeP1Il2gYmqlK9HV27mXcZEUzDpnDt26d9cyLO1KxY1NfkpKd
	 cY5wUh6wUcqgCQ57fU02U5/u+acR3nTVY8tMvBsBW0TFO6zTLXaDTfrHCVQb3DqgQh
	 ZyWTg3VxS51dw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C86C542A1;
	Tue, 15 Dec 2026 17:16:47 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 18:16:04 +0100
Subject: [PATCH v2 5/6] arm64: dts: qcom: sm8550-xiaomi-ishtar: Rename the
 VPH_PWR regulator node
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-upstream-ishtar-dts-fixes-v2-5-a5883c2ebbc4@gmail.com>
References: <20261215-upstream-ishtar-dts-fixes-v2-0-a5883c2ebbc4@gmail.com>
In-Reply-To: <20261215-upstream-ishtar-dts-fixes-v2-0-a5883c2ebbc4@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Zhongyuan Zhang <zhongyuan026@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797355004; l=1381;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=+i+KqgY/SkgqWb9ntQdThvXVshA4e9NNXBJsROQmP5M=;
 b=aRFeF0W+CUaXNcYF9bPXSHWD9AvbzeIAQ/qwCkkteHMjehq6N5p5/Wer1scEYHjPuXBmFWd3F
 z6RH2BgAOujD3AK+v060AmX5AYN19RqHgFhnwBL8Ot7JwkTNXA5/g1K
X-Developer-Key: i=zhongyuan026@gmail.com; a=ed25519;
 pk=LXUzJruFhHk72kGUipnMzWjZmowP81WocjfgTfEt5CU=
X-Endpoint-Received: by B4 Relay for zhongyuan026@gmail.com/20261204 with
 auth_id=1741
X-Original-From: Zhongyuan Zhang <zhongyuan026@gmail.com>
Reply-To: zhongyuan026@gmail.com
Content-Transfer-Encoding: 7bit

From: Zhongyuan Zhang <zhongyuan026@gmail.com>

Fixed regulator nodes are named regulator-*: rename vph-pwr-regulator
and move it into place.

Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts b/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
index 7c9d80a39be8..75d72cd1ff60 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
@@ -101,6 +101,16 @@ pmic_glink_sbu: endpoint {
 		};
 	};
 
+	vph_pwr: regulator-vph-pwr {
+		compatible = "regulator-fixed";
+		regulator-name = "vph_pwr";
+		regulator-min-microvolt = <3700000>;
+		regulator-max-microvolt = <3700000>;
+
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
 	reserved-memory {
 		xbl_ramdump_mem: xbl-ramdump-region@81200000 {
 			reg = <0x0 0x81200000 0x0 0x280000>;
@@ -131,16 +141,6 @@ thermal-zones {
 		/delete-node/ pm8010-n-thermal;
 	};
 
-	vph_pwr: vph-pwr-regulator {
-		compatible = "regulator-fixed";
-		regulator-name = "vph_pwr";
-		regulator-min-microvolt = <3700000>;
-		regulator-max-microvolt = <3700000>;
-
-		regulator-always-on;
-		regulator-boot-on;
-	};
-
 	wcn7850-pmu {
 		compatible = "qcom,wcn7850-pmu";
 

-- 
2.56.1


