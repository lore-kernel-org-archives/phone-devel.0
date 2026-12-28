Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798472350;
	b=bfRsTyhQoIKjpZPTde6hhQg2Cp2eqhLH/SEUrV38tcvpT2NrDjL7ZZqGg33RxhBtVVj9
	 D8qfjuTssho4rPp+U01aMu9Ys+rXUX2VVIyAMr/va9FutgOFYHpfK4kJJ0PKuC093apJe
	 qRgCyqRj4P1QsVq4kclo9sfylD4WjYgSxim4Kd9cQU8csDiEHgDOFxecrQTlHEjg5cyF+
	 gPgZWnN1DtvGxua09m/y73NUirLARRpTDM16tG94uSGxnVfdlztMpOhFqapD+kjhcA9bQ
	 AstwwGM5aQEm93AF/YT6fkTzSe2RVUT+RdJTAtNeq5FQdqMp0Ts8vdZvqGsbnZdOONA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472350;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PEbA3hXeKJ1wluFcj1JnJ4fF+itI8qek6G/1ZDihUq8=;
	b=ebCMoRugOMMje4EjdTt/PRuPMQlAJAfzWQs1uWUV+gEclcV750+CgVy9xqPSRCD5fmZj
	 TWoL3rYCBRmfOm7p8pXM0kxN79j0S8gxpC8ZbC1b2l29HmrTJANT7JrT5PylMwpj4q3Xa
	 AnnCXF6Vs7lvaay4IGFQ7460ioiDWT3VAOmLRNDermKIbV8teh58a1fXW5y6clQXeS8kJ
	 K2290wRwEuEkKRktDWaMxTZhu+hIv8Sh3+ofhMzJUKBDAp/Rx68+tcXkS8PN8mycL9tuT
	 F13F5NcggY86xJBu2SaCcaPxKcLUadOsPUB6spn13gymcj/92W9YbPy0/42tyrYfoXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=AnjaTESO;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=uifGy9de;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4682C606A31F;
	Mon, 28 Dec 2026 15:39:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4682C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=AnjaTESO;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=uifGy9de
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798472321; bh=PEbA3hXeKJ1wluFcj1JnJ4f
	F+itI8qek6G/1ZDihUq8=; b=AnjaTESOg3Ydayz0vIroB4ZZEuVgZE+WM8zShEFuSgrRTMJg9G
	c7qnh6oNDnw/+Ukf/bFAIFt2dTW/OgVTPWBA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798472321; bh=PEbA3hXeKJ1wluFcj1JnJ4f
	F+itI8qek6G/1ZDihUq8=; b=uifGy9deVAUmSNs8ZxyCIwGPpQcq3Y03J7m7sCTYTx61kmI6pw
	BYPG7ICRT2SFTQQYFUTo0CnOXJ8zQQX9NsL17KizHIA6DLEt53weWyll9rSgehf5YSkmaccOACT
	B/w15LNqdQZG3ywzJ44iA/o7Wa1Rgwgijky9j0TLLVPfPGA/coL3dNNPDPt7JXx2s3f3H79JcwP
	2+jj+5BIPMNkampR105GGf1duxYqkgwdBkzie33RZljZprr1u5GRN8+aQ9zvkk4wmoQ2GvbA/g+
	KI5PMt9ObGcX0ObmPRg4HpISmZQn9F3HPhS2pvYrT7zYkX+vvCJ6kRmlr21mVHpLZzg==;
Message-Instance: m=1; h=sha256:m1KnHppQ4dFQWOS3COudF63hnKQQCZlVRMIIQQBd
	oeY=:x2PdO3CwXx+Upft5J6m6wztJWWYDSjlV4Z84e3qAKUw=;
DKIM2-Signature: i=1; m=1; t=1798472321; d=mainlining.org; mf=PGJhcm5hYmFz
	LmN6ZW1hbkBtYWlubGluaW5nLm9yZz4=; rt=PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFuZGVy
	c3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtl
	cm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PH5wb3N0
	bWFya2V0b3MvdXBzdHJlYW1pbmdAbGlzdHMuc3IuaHQ+,PGJhcm5hYmFzLmN6ZW1hbkBtYWlu
	bGluaW5nLm9yZz4=,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWFybS1t
	c21Admdlci5rZXJuZWwub3JnPg==,PHBob25lLWRldmVsQHZnZXIua2VybmVsLm9yZz4=; s=
	v2-ed25519-20261206:ed25519-sha256:oAeiN5a6KXZ7YNY8y+61q1xbeHrI0nlJckclzWxG
	yAB7rvroUIwBsXPXLv8jnjJ+qttOiV1W2WLZrtVbDkwrCQ==|v2-mldsa44-20261206:
	mldsa44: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|
	v2-rsa-20261206:rsa-sha256:Qq2Qm7VNjm86zdd8n4NgalBdf7MNg2iv+3ZTK5V5y4ThMHgB
	BnReOItEpALBL7MmNE7/tJIbJi+NSUg81pE2MwxcFsSHlrmsn6zxTFOqKSZytXeG4yIIIOHx
	eM23sCmSw4x/QXjbdgfLNjriIg+RSCSltvkgk7VIpfZrtiIPKuyeHH/32psODgxzcEj/21tZ
	UYEyRxDV2bnrNLWTQB2odj7dz/1WoO5ILYe8Na6cehqHwUkzfBh9GLEVmGV5FAylddbVJHt3
	SiRzZheCpJPZj+fzd2eBDgY8MBUl8PWwKOTEHHOjCgS4nX4nBEKz18XY9kzIVkI8tbJ5yTnf
	BAG5Vg==;
From: =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
Date: Mon, 28 Dec 2026 16:38:25 +0100
Subject: [PATCH] arm64: dts: qcom: msm8953: Consolidate SDC pinctrl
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261228-msm8953-pinctrls-v1-1-295eed64394a@mainlining.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6DIBBA0auYWUsitEjxKsYFpUM7TaWGscaEe
 HexLt/i/wyMiZChqzIkXIjpGwtkXYF/ufhEQY9iUI1qpVJGjDzerL6IiaKf04dFMGh1MI125go
 lmxIGWv/LfjjNv/sb/Xx8YNt2HCNaU3QAAAA=
X-Change-ID: 20261227-msm8953-pinctrls-f7e95f705a74
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798472321; l=12065;
 i=barnabas.czeman@mainlining.org; s=20240730; h=from:subject:message-id;
 bh=x2PdO3CwXx+Upft5J6m6wztJWWYDSjlV4Z84e3qAKUw=;
 b=klJTUMn0+S6tlIqv2WZsSvzyHEpVIkI/Pze6ZZyaIlvt5N4aIhpy/Q1f2yM9LSI41Ssj7BHlj
 Kf3CSx3WnVLCA7AKoTsLnnFcelfG/LYrN1z+Q8geYYBNOSh9TsIembG
X-Developer-Key: i=barnabas.czeman@mainlining.org; a=ed25519;
 pk=TWUSIGgwW/Sn4xnX25nw+lszj1AT/A3bzkahn7EhOFc=

Consolidated MSM8953 SDC pnctrl in two &sdcN_default and
&sdcN_sleep like on similar SoCs (MSM8937, MSM8939).

Use this as a chance to define default pinctrl in the msm8953.dtsi and only
let boards that add additional definitions (such as cd-gpios) override it.

Signed-off-by: Barnabás Czémán <barnabas.czeman@mainlining.org>
---
 .../arm64/boot/dts/qcom/msm8953-flipkart-rimob.dts |   4 +-
 arch/arm64/boot/dts/qcom/msm8953-motorola-deen.dts |   4 +-
 .../boot/dts/qcom/msm8953-motorola-potter.dts      |   4 +-
 arch/arm64/boot/dts/qcom/msm8953-xiaomi-daisy.dts  |   4 +-
 arch/arm64/boot/dts/qcom/msm8953-xiaomi-mido.dts   |   4 +-
 arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts |   4 +-
 arch/arm64/boot/dts/qcom/msm8953-xiaomi-vince.dts  |   4 +-
 arch/arm64/boot/dts/qcom/msm8953.dtsi              | 160 +++++++++++----------
 arch/arm64/boot/dts/qcom/sdm450-lenovo-tbx605f.dts |   4 +-
 arch/arm64/boot/dts/qcom/sdm450-motorola-ali.dts   |   4 +-
 arch/arm64/boot/dts/qcom/sdm632-motorola-ocean.dts |   4 +-
 11 files changed, 104 insertions(+), 96 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/msm8953-flipkart-rimob.dts b/arch/arm64/boot/dts/qcom/msm8953-flipkart-rimob.dts
index 07f9ee868105..86240811864d 100644
--- a/arch/arm64/boot/dts/qcom/msm8953-flipkart-rimob.dts
+++ b/arch/arm64/boot/dts/qcom/msm8953-flipkart-rimob.dts
@@ -329,8 +329,8 @@ &sdhc_2 {
 
 	cd-gpios = <&tlmm 133 GPIO_ACTIVE_HIGH>;
 
-	pinctrl-0 = <&sdc2_clk_on &sdc2_cmd_on &sdc2_data_on &sdc2_cd_on>;
-	pinctrl-1 = <&sdc2_clk_off &sdc2_cmd_off &sdc2_data_off>;
+	pinctrl-0 = <&sdc2_default &sdc2_cd_on>;
+	pinctrl-1 = <&sdc2_sleep>;
 	pinctrl-names = "default", "sleep";
 
 	status = "okay";
diff --git a/arch/arm64/boot/dts/qcom/msm8953-motorola-deen.dts b/arch/arm64/boot/dts/qcom/msm8953-motorola-deen.dts
index 4bc407e23580..f52c8e21ad16 100644
--- a/arch/arm64/boot/dts/qcom/msm8953-motorola-deen.dts
+++ b/arch/arm64/boot/dts/qcom/msm8953-motorola-deen.dts
@@ -317,8 +317,8 @@ &sdhc_1 {
 &sdhc_2 {
 	cd-gpios = <&tlmm 133 GPIO_ACTIVE_LOW>;
 
-	pinctrl-0 = <&sdc2_clk_on &sdc2_cmd_on &sdc2_data_on &sdc2_cd_off>;
-	pinctrl-1 = <&sdc2_clk_off &sdc2_cmd_off &sdc2_data_off &sdc2_cd_off>;
+	pinctrl-0 = <&sdc2_default &sdc2_cd_off>;
+	pinctrl-1 = <&sdc2_sleep &sdc2_cd_off>;
 	pinctrl-names = "default", "sleep";
 
 	vmmc-supply = <&pm8953_l11>;
diff --git a/arch/arm64/boot/dts/qcom/msm8953-motorola-potter.dts b/arch/arm64/boot/dts/qcom/msm8953-motorola-potter.dts
index 2edf804eb7c9..cc960f189c9f 100644
--- a/arch/arm64/boot/dts/qcom/msm8953-motorola-potter.dts
+++ b/arch/arm64/boot/dts/qcom/msm8953-motorola-potter.dts
@@ -279,8 +279,8 @@ &sdhc_2 {
 	cd-gpios = <&tlmm 133 GPIO_ACTIVE_LOW>;
 
 	pinctrl-names = "default", "sleep";
-	pinctrl-0 = <&sdc2_clk_on &sdc2_cmd_on &sdc2_data_on &sdc2_cd_off>;
-	pinctrl-1 = <&sdc2_clk_off &sdc2_cmd_off &sdc2_data_off &sdc2_cd_off>;
+	pinctrl-0 = <&sdc2_default &sdc2_cd_off>;
+	pinctrl-1 = <&sdc2_sleep &sdc2_cd_off>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/msm8953-xiaomi-daisy.dts b/arch/arm64/boot/dts/qcom/msm8953-xiaomi-daisy.dts
index 59f873a06e4d..033e70df90b4 100644
--- a/arch/arm64/boot/dts/qcom/msm8953-xiaomi-daisy.dts
+++ b/arch/arm64/boot/dts/qcom/msm8953-xiaomi-daisy.dts
@@ -299,8 +299,8 @@ &sdhc_2 {
 	cd-gpios = <&tlmm 133 GPIO_ACTIVE_HIGH>;
 
 	pinctrl-names = "default", "sleep";
-	pinctrl-0 = <&sdc2_clk_on &sdc2_cmd_on &sdc2_data_on &sdc2_cd_on>;
-	pinctrl-1 = <&sdc2_clk_off &sdc2_cmd_off &sdc2_data_off &sdc2_cd_off>;
+	pinctrl-0 = <&sdc2_default &sdc2_cd_on>;
+	pinctrl-1 = <&sdc2_sleep &sdc2_cd_off>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/msm8953-xiaomi-mido.dts b/arch/arm64/boot/dts/qcom/msm8953-xiaomi-mido.dts
index bdf1bfc79c56..676d86cc5a96 100644
--- a/arch/arm64/boot/dts/qcom/msm8953-xiaomi-mido.dts
+++ b/arch/arm64/boot/dts/qcom/msm8953-xiaomi-mido.dts
@@ -304,8 +304,8 @@ &sdhc_2 {
 	cd-gpios = <&tlmm 133 GPIO_ACTIVE_LOW>;
 
 	pinctrl-names = "default", "sleep";
-	pinctrl-0 = <&sdc2_clk_on &sdc2_cmd_on &sdc2_data_on &sdc2_cd_on>;
-	pinctrl-1 = <&sdc2_clk_off &sdc2_cmd_off &sdc2_data_off &sdc2_cd_off>;
+	pinctrl-0 = <&sdc2_default &sdc2_cd_on>;
+	pinctrl-1 = <&sdc2_sleep &sdc2_cd_off>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts b/arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts
index fccb9c4360ca..bf51f17427db 100644
--- a/arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts
+++ b/arch/arm64/boot/dts/qcom/msm8953-xiaomi-tissot.dts
@@ -286,8 +286,8 @@ &sdhc_2 {
 	cd-gpios = <&tlmm 133 GPIO_ACTIVE_HIGH>;
 
 	pinctrl-names = "default", "sleep";
-	pinctrl-0 = <&sdc2_clk_on &sdc2_cmd_on &sdc2_data_on &sdc2_cd_on>;
-	pinctrl-1 = <&sdc2_clk_off &sdc2_cmd_off &sdc2_data_off &sdc2_cd_off>;
+	pinctrl-0 = <&sdc2_default &sdc2_cd_on>;
+	pinctrl-1 = <&sdc2_sleep &sdc2_cd_off>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/msm8953-xiaomi-vince.dts b/arch/arm64/boot/dts/qcom/msm8953-xiaomi-vince.dts
index c2a290bf493c..94fe881682ca 100644
--- a/arch/arm64/boot/dts/qcom/msm8953-xiaomi-vince.dts
+++ b/arch/arm64/boot/dts/qcom/msm8953-xiaomi-vince.dts
@@ -307,8 +307,8 @@ &sdhc_2 {
 	vqmmc-supply = <&pm8953_l12>;
 
 	pinctrl-names = "default", "sleep";
-	pinctrl-0 = <&sdc2_clk_on &sdc2_cmd_on &sdc2_data_on &sdc2_cd_on>;
-	pinctrl-1 = <&sdc2_clk_off &sdc2_cmd_off &sdc2_data_off &sdc2_cd_off>;
+	pinctrl-0 = <&sdc2_default &sdc2_cd_on>;
+	pinctrl-1 = <&sdc2_sleep &sdc2_cd_off>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/msm8953.dtsi b/arch/arm64/boot/dts/qcom/msm8953.dtsi
index 99a1bca8e13a..6995810cf5ca 100644
--- a/arch/arm64/boot/dts/qcom/msm8953.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8953.dtsi
@@ -878,86 +878,94 @@ spi-pins {
 				};
 			};
 
-			sdc1_clk_on: sdc1-clk-on-state {
-				pins = "sdc1_clk";
-				bias-disable;
-				drive-strength = <16>;
+			sdc1_default: sdc1-default-state {
+				clk-pins {
+					pins = "sdc1_clk";
+					bias-disable;
+					drive-strength = <16>;
+				};
+
+				cmd-pins {
+					pins = "sdc1_cmd";
+					bias-disable;
+					drive-strength = <10>;
+				};
+
+				data-pins {
+					pins = "sdc1_data";
+					bias-pull-up;
+					drive-strength = <10>;
+				};
+
+				rclk-pins {
+					pins = "sdc1_rclk";
+					bias-pull-down;
+				};
 			};
 
-			sdc1_clk_off: sdc1-clk-off-state {
-				pins = "sdc1_clk";
-				bias-disable;
-				drive-strength = <2>;
+			sdc1_sleep: sdc1-sleep-state {
+				clk-pins {
+					pins = "sdc1_clk";
+					bias-disable;
+					drive-strength = <2>;
+				};
+
+				cmd-pins {
+					pins = "sdc1_cmd";
+					bias-disable;
+					drive-strength = <2>;
+				};
+
+				data-pins {
+					pins = "sdc1_data";
+					bias-pull-up;
+					drive-strength = <2>;
+				};
+
+				rclk-pins {
+					pins = "sdc1_rclk";
+					bias-pull-down;
+				};
 			};
 
-			sdc1_cmd_on: sdc1-cmd-on-state {
-				pins = "sdc1_cmd";
-				bias-disable;
-				drive-strength = <10>;
+			sdc2_default: sdc2-default-state {
+				clk-pins {
+					pins = "sdc2_clk";
+					drive-strength = <16>;
+					bias-disable;
+				};
+
+				cmd-pins {
+					pins = "sdc2_cmd";
+					bias-pull-up;
+					drive-strength = <10>;
+				};
+
+				data-pins {
+					pins = "sdc2_data";
+					bias-pull-up;
+					drive-strength = <10>;
+				};
 			};
 
-			sdc1_cmd_off: sdc1-cmd-off-state {
-				pins = "sdc1_cmd";
-				bias-disable;
-				drive-strength = <2>;
-			};
+			sdc2_sleep: sdc2-sleep-state {
+				clk-pins {
+					pins = "sdc2_clk";
+					bias-disable;
+					drive-strength = <2>;
+				};
 
-			sdc1_data_on: sdc1-data-on-state {
-				pins = "sdc1_data";
-				bias-pull-up;
-				drive-strength = <10>;
-			};
+				cmd-pins {
+					pins = "sdc2_cmd";
+					bias-pull-up;
+					drive-strength = <2>;
+				};
 
-			sdc1_data_off: sdc1-data-off-state {
-				pins = "sdc1_data";
-				bias-pull-up;
-				drive-strength = <2>;
-			};
-
-			sdc1_rclk_on: sdc1-rclk-on-state {
-				pins = "sdc1_rclk";
-				bias-pull-down;
-			};
-
-			sdc1_rclk_off: sdc1-rclk-off-state {
-				pins = "sdc1_rclk";
-				bias-pull-down;
-			};
-
-			sdc2_clk_on: sdc2-clk-on-state {
-				pins = "sdc2_clk";
-				drive-strength = <16>;
-				bias-disable;
-			};
-
-			sdc2_clk_off: sdc2-clk-off-state {
-				pins = "sdc2_clk";
-				bias-disable;
-				drive-strength = <2>;
-			};
-
-			sdc2_cmd_on: sdc2-cmd-on-state {
-				pins = "sdc2_cmd";
-				bias-pull-up;
-				drive-strength = <10>;
-			};
-
-			sdc2_cmd_off: sdc2-cmd-off-state {
-				pins = "sdc2_cmd";
-				bias-pull-up;
-				drive-strength = <2>;
-			};
-
-			sdc2_data_on: sdc2-data-on-state {
-				pins = "sdc2_data";
-				bias-pull-up;
-				drive-strength = <10>;
-			};
-
-			sdc2_data_off: sdc2-data-off-state {
-				pins = "sdc2_data";
-				bias-pull-up;
-				drive-strength = <2>;
+				data-pins {
+					pins = "sdc2_data";
+					bias-pull-up;
+					drive-strength = <2>;
+				};
 			};
 		};
 
@@ -1589,8 +1597,8 @@ &bimc SLV_EBI RPM_ALWAYS_TAG>,
 			operating-points-v2 = <&sdhc1_opp_table>;
 
 			pinctrl-names = "default", "sleep";
-			pinctrl-0 = <&sdc1_clk_on &sdc1_cmd_on &sdc1_data_on &sdc1_rclk_on>;
-			pinctrl-1 = <&sdc1_clk_off &sdc1_cmd_off &sdc1_data_off &sdc1_rclk_off>;
+			pinctrl-0 = <&sdc1_default>;
+			pinctrl-1 = <&sdc1_sleep>;
 
 			mmc-hs400-1_8v;
 			mmc-hs200-1_8v;
@@ -1666,8 +1674,8 @@ &bimc SLV_EBI RPM_ALWAYS_TAG>,
 			operating-points-v2 = <&sdhc2_opp_table>;
 
 			pinctrl-names = "default", "sleep";
-			pinctrl-0 = <&sdc2_clk_on &sdc2_cmd_on &sdc2_data_on>;
-			pinctrl-1 = <&sdc2_clk_off &sdc2_cmd_off &sdc2_data_off>;
+			pinctrl-0 = <&sdc2_default>;
+			pinctrl-1 = <&sdc2_sleep>;
 
 			bus-width = <4>;
 
diff --git a/arch/arm64/boot/dts/qcom/sdm450-lenovo-tbx605f.dts b/arch/arm64/boot/dts/qcom/sdm450-lenovo-tbx605f.dts
index 735a21df8cc9..7e2a7e7249bb 100644
--- a/arch/arm64/boot/dts/qcom/sdm450-lenovo-tbx605f.dts
+++ b/arch/arm64/boot/dts/qcom/sdm450-lenovo-tbx605f.dts
@@ -295,8 +295,8 @@ &sdhc_2 {
 	cd-gpios = <&tlmm 133 GPIO_ACTIVE_LOW>;
 
 	pinctrl-names = "default", "sleep";
-	pinctrl-0 = <&sdc2_clk_on &sdc2_cmd_on &sdc2_data_on &sdc2_cd_off>;
-	pinctrl-1 = <&sdc2_clk_off &sdc2_cmd_off &sdc2_data_off &sdc2_cd_off>;
+	pinctrl-0 = <&sdc2_default &sdc2_cd_off>;
+	pinctrl-1 = <&sdc2_sleep &sdc2_cd_off>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sdm450-motorola-ali.dts b/arch/arm64/boot/dts/qcom/sdm450-motorola-ali.dts
index a288d52fb6d7..a12177d254a4 100644
--- a/arch/arm64/boot/dts/qcom/sdm450-motorola-ali.dts
+++ b/arch/arm64/boot/dts/qcom/sdm450-motorola-ali.dts
@@ -219,8 +219,8 @@ &sdhc_2 {
 	vqmmc-supply = <&pm8953_l12>;
 
 	pinctrl-names = "default", "sleep";
-	pinctrl-0 = <&sdc2_clk_on &sdc2_cmd_on &sdc2_data_on &sdc2_cd_off>;
-	pinctrl-1 = <&sdc2_clk_off &sdc2_cmd_off &sdc2_data_off &sdc2_cd_off>;
+	pinctrl-0 = <&sdc2_default &sdc2_cd_off>;
+	pinctrl-1 = <&sdc2_sleep &sdc2_cd_off>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sdm632-motorola-ocean.dts b/arch/arm64/boot/dts/qcom/sdm632-motorola-ocean.dts
index 9ea3e5e76bf9..78a2d512e112 100644
--- a/arch/arm64/boot/dts/qcom/sdm632-motorola-ocean.dts
+++ b/arch/arm64/boot/dts/qcom/sdm632-motorola-ocean.dts
@@ -272,8 +272,8 @@ &sdhc_2 {
 	vqmmc-supply = <&pm8953_l12>;
 
 	pinctrl-names = "default", "sleep";
-	pinctrl-0 = <&sdc2_clk_on &sdc2_cmd_on &sdc2_data_on &sdc2_cd_on>;
-	pinctrl-1 = <&sdc2_clk_off &sdc2_cmd_off &sdc2_data_off &sdc2_cd_off>;
+	pinctrl-0 = <&sdc2_default &sdc2_cd_on>;
+	pinctrl-1 = <&sdc2_sleep &sdc2_cd_off>;
 
 	status = "okay";
 };

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-msm8953-pinctrls-f7e95f705a74

Best regards,
--  
Barnabás Czémán <barnabas.czeman@mainlining.org>

