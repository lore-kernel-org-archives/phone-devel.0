Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796840154;
	b=C6QgOKeXLi0NKzIcGgLqsfpFNtCsIiyEBFek0rlMrzIulfjpJpRWfHS8DhN0OaeiG3Qr
	 Hbf/ntusBVJhfIgzm/wUo6y+8HqCYBssQKyWhmzGSI+lN3+cw9/2UomCLrsGb9Cbycv1S
	 oHfI529DQXMvBJ7NO+9LzVKtW8w7O76Fa6YRgu5GxGtclUliAwt2k4nxpUIN+sOSKSiDa
	 Wlc7LJn+TAOqVPuv686KoongtZT0B5Etf7pdYA3AXbVCHBdCZ08ITErhmelAwQw698f/I
	 lDOLoOZmzZ00Ashccu4YjNWUz7ASufwBNR6UHfSiWrecCvXyomWRyz3O9lwUf0tak8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840154;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BsVs47/HoOwqcTDbeuu9IFYwCoeNpIZ4f6cx4glf6Co=;
	b=Y8Sc4wfgcgnJuznh2kILYK8XOsFxRHmdohTJr3qmIiso8Z6Yxz4EsW7u+ARcjSFXaMJC
	 N1kY/pge6i8S8ACSHa389KfrJYAuOsciVeMGqaZbk6+ZXlsUK1mlxBm92DL4mM0IRHaSW
	 CEXlwlY5SvajBZ3qlrZyGfCc+QNnu/WCUbwPfnxb7s33dBh+KolzKCG3bqZ14O/ah9fpz
	 R+dpkr3yIYK+H+3PsqGbiJCe0RJ94u4+EKUkl0fUzrRTza6h3NmE/QKDF27ckkJfLgXvI
	 oOPNMOiPKrPTuWTi0k+v4N8CFr/PrsPFiSspCILTvOQm+3QkW+nif8Y7kvMBqtMSOcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a/VnHbDY";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FE2606A323;
	Wed,  9 Dec 2026 18:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/VnHbDY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796840154;
	b=XxLa+2VqAwqK8CTqeMOEZ8s9DirjWk0CDA98W7QUg9YB8dy7ucm11hGxjw6/ecyaXUQ9
	 ehpzLp6PLjxkq+2pcAlJqOpZ8vhynIchczvzsoQIbukDBqhigsrM4HDTAagXldABMCnMK
	 jQ7ZVbEbhnygHxSdOoXTevkFNZ0wGfPHMl0aSsT3uj5wZp/+qTTaUC2lQPZe+sFmPCRdT
	 gLo5//ofjn0rQwJysI3l0LbCRan45Z24MmlUJDXfyQJ7vzVib70gehTk1+3pB2QCGKDrQ
	 eyNw4vVcsPFukW8Wk4PHlR95efy7qVE5vhXNV5HLUHTbvws9EEDwol8HwGymZX4l1uQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796840154;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BsVs47/HoOwqcTDbeuu9IFYwCoeNpIZ4f6cx4glf6Co=;
	b=fh/8jDSagFe6jH3YdaPCpLPUbDl1QWm0XhYwIJiIxVWN3QxtVUMkcIXLOi45XlpITOwo
	 bBfrm6sQaGAl2OdSqngBDsu3u05HrEc8OL1ENT+4lqQCBqwoj1X2TrrmuVf3p3B8TUHH0
	 akUt1eWd702KrsH98sgvPHq2t0HTuUdQs1E6gCO3Nx/Li1DdHRB+AzjQL2uG9/NHYDmXG
	 KQ1S3CAiXe4G4M3zSuD0vhHp4gi0XOxl6gNJNEsDu2tj4E2M6B2MzMJg2sC04lkE6UlNU
	 zvUlIC1SuaQ5YB7cwNkmJPqA3DEHG0j5A9bQiRfwj3nFqzrdcjmhcftNnTfvKx0QkZw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AB9E21F00A04;
	Wed,  9 Dec 2026 18:15:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840154;
	bh=BsVs47/HoOwqcTDbeuu9IFYwCoeNpIZ4f6cx4glf6Co=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a/VnHbDY4R7frajMfGyCf966Eyuz8R4JbUomqQn6Gz0dI3moY1syAyYBoC/PMfuyE
	 wDk4zyWPyFkI4FSiKCFoGxUuvhrAHCR/L5TZeGaDKAkCIWPglFfe5OCCLFYYHAx6Sk
	 23saVu1m4snMhIh2nmfJqyHdZ63hnZQ9QxKsIv4j9OAJyt6bkmC4B533SFQb0CiONV
	 xw1jU1yb/dS8dENqwyllhrf1Cvbfth7Pm9bUcPp2ewi9/+Rq7xuQDsq+Ic03w5rNTH
	 nSuW4qUiWRDGVnZ8Uxfu3S9pHfC0NoPLqcCtitIoU1OlchmPJVyF9tInl/NIQtFPAp
	 ufc/4x5LJuuEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3AF7451ADE;
	Wed,  9 Dec 2026 18:15:53 +0000 (UTC)
From: Zhongyuan Zhang via B4 Relay <devnull+zhongyuan026.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 19:15:47 +0100
Subject: [PATCH 2/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Enable the
 PM8550VS PMICs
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
Message-Id: <20261209-upstream-ishtar-dts-fixes-v1-2-361388b8e19c@gmail.com>
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Zhongyuan Zhang <zhongyuan026@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796840151; l=1316;
 i=zhongyuan026@gmail.com; s=20261204; h=from:subject:message-id;
 bh=2FFty74EO2v6u7f/aG+9BIk+3ia//ZiWg+hOsq/E/vg=;
 b=RMtoA+V0zTn/e8U4ytq+MsKTb4yqnN+LHFvhLzpox3MKGfbXC4AGsYEHYADm3anik+S0k6sdL
 LJ5wCDVD1vWByohIC05mk6/ICwTzA6Q40Ulq8jpImyY/CinQP8JdlZs
X-Developer-Key: i=zhongyuan026@gmail.com; a=ed25519;
 pk=LXUzJruFhHk72kGUipnMzWjZmowP81WocjfgTfEt5CU=
X-Endpoint-Received: by B4 Relay for zhongyuan026@gmail.com/20261204 with
 auth_id=1741
X-Original-From: Zhongyuan Zhang <zhongyuan026@gmail.com>
Reply-To: zhongyuan026@gmail.com
Content-Transfer-Encoding: 7bit

From: Zhongyuan Zhang <zhongyuan026@gmail.com>

The board has the four PM8550VS PMICs (C, D, E and G) whose RPMh
regulators it already describes, but their SPMI nodes stay disabled as
in pm8550vs.dtsi, so their temperature alarms and the thermal zones
that use them are not registered. Enable them, as the QRD does.

With this the temp-alarm devices on SPMI PMICs 2, 3, 4 and 6 probe and
the pm8550vs-{c,d,e,g}-thermal zones report their temperature.

Fixes: d8c28a57051b ("arm64: dts: qcom: Add Xiaomi 13 Ultra")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts b/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
index 52aca77b494a..700fec8ae629 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts
@@ -679,6 +679,22 @@ &pm8550b_eusb2_repeater {
 	vdd3-supply = <&vreg_l5b_3p1>;
 };
 
+&pm8550vs_c {
+	status = "okay";
+};
+
+&pm8550vs_d {
+	status = "okay";
+};
+
+&pm8550vs_e {
+	status = "okay";
+};
+
+&pm8550vs_g {
+	status = "okay";
+};
+
 &pmk8550_gpios {
 	pmk8550_sleep_clk: sleep-clk-state {
 		pins = "gpio3";

-- 
2.56.1


