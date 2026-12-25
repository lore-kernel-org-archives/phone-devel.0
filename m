Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798225330;
	b=44Q2ikByAR7qHmMdtZK0tpp4pw8+373pWZFzFhXSMBiMOqpVr8b6ccCY7LjPpJi86YLJ
	 0YZ+3V+2g9Vb2gfHSV5ozOSt/Do67umEa/te4TODt7kbByiPRbIxBYFezXpO+jJ78dITe
	 gJeXXHTc3A4KRoYcwytx8MK1mbsEb9anNqmJX1CPENoOssqsLeVn2hcsQ6XCIoaeIT6h4
	 Q4b7//VKipmi+GN+JBlQYK6aRZc4W8FTce9kmg1ZX/A7tgAcRv/8TUx4fkLF9L3I0sZT+
	 jzrTzKYMN86VAoej7PvCxtMY45245r8JaTbLuisIaffN7gq4f6HYFyLYCauLLoteaMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798225330;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QKFKZSj0ihsPzeRInnTTmkXXaLGrZydUBDAEQ02ENe8=;
	b=qO/CKb60pXTc5GIYDr+/HmFd3/myy0fbUIHqHBKWc3mKbtJuMw1VPpnYzsutryjsCgrM
	 RdEJJgKaSvqux+9xpW0MgAKb4cuJKJgPhsLkmcbRYQ/kOfG8iGMm+BMBbRP4iPZUyGFQ5
	 uGkK0BgU7pTIhr5QzdoTkcnkOhVm8HPC0ngzrwizUn6UnXHE9eH+UcIJQRWiaR+Yxeth1
	 BXMlJorTj6S7p4CJ5rvRKyOo2U4G6ZRZdE5ZzaMjatSrHdICczR2G2LpTtmMh5WiA1FgF
	 495ymdzUcwWBilkGySR63Q0qSGMvEqYcTbYXjJ0CaLRatVGNjij6fmsQX17Rquccaxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b="IpQE31F/";
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=RfSkiVDO;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E14C606A323;
	Fri, 25 Dec 2026 19:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E14C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=IpQE31F/;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=RfSkiVDO
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798225318; bh=QKFKZSj0ihsPzeRInnTTmkX
	XaLGrZydUBDAEQ02ENe8=; b=IpQE31F/9FP8F5bQVWG8dAZlY8cX0tThKcnXsRXbR+4KH53GC0
	MzQZVteOx3E+XB7kCSF3vLVefhC0/YeByHDw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798225318; bh=QKFKZSj0ihsPzeRInnTTmkX
	XaLGrZydUBDAEQ02ENe8=; b=RfSkiVDO7RUEq84n/TXZMGnlndsB7LrIv29aj/5PAyb/lJ/4LL
	lux6W1u16yZpzTkL/qbqAvl6x1zCYahhCVZJTx9Am4RMN9vE8aQfSJI9x3KOl2n82zKmrxPbeWW
	nlLeMiM2np/5YaShgrO6x6pcr/8QBydtLBhQ8eh5fZMZUyrh63z9073Yi/EJnhqdtcYtv6cdonJ
	62X6/PeK7I8zraQ9YpYXdGiyh4Hj15hi3s4VxHLOrR4bw6Higkc62o7yH7s6tsDaDdPMwUo6yyv
	kFys/zGY5DyRFW6whgDneLMxBQr4nO+Jmun2+hjscuVAqqyd0nUCsgHwEBpeIWpuW3w==;
Message-Instance: m=1; h=sha256:4lpd23gercqtgq3eDy3+mF6TZUYZ4T2o0PQgGQnL
	RCE=:Tcchqwh586hjc3vhmMhdVD07ejnXRjsx0RJY37yWPUE=;
DKIM2-Signature: i=1; m=1; t=1798225318; d=mainlining.org; mf=PGJhcm5hYmFz
	LmN6ZW1hbkBtYWlubGluaW5nLm9yZz4=; rt=PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFuZGVy
	c3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtl
	cm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PH5wb3N0
	bWFya2V0b3MvdXBzdHJlYW1pbmdAbGlzdHMuc3IuaHQ+,PGJhcm5hYmFzLmN6ZW1hbkBtYWlu
	bGluaW5nLm9yZz4=,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWFybS1t
	c21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PHBo
	b25lLWRldmVsQHZnZXIua2VybmVsLm9yZz4=; s=v2-ed25519-20261206:ed25519-sha256:
	nub4+nULzmClo0wu7GBYh2QikJzjOJTCieGXnDkuQKYdOVAxDbEDXUuJqsIGzOgfyf9vvyFr
	+5yMMtjqYHd9Bw==|v2-mldsa44-20261206:mldsa44:D+GFEyoORXAo2HoTBicPRM0xdzko
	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
	AAAAAAAAAAAAAAAAAAAAAAAAAAsZKzk=|v2-rsa-20261206:rsa-sha256:lf1D8L2lIx4c
	EPdY9zyI/mamf0k8wVR9iupOQHXsdrObfG5s44/zmnQU05IQtmTHRseu06AXuY9QmyGj5M+x
	zJD+9cj7U8nEHJ8amw5eqKMNgoFsdQu7p/fJM3kz6VQbOtPK5orK/MehUc46U+Sfc623QCzc
	OEyd3MFSiFfUxgZ8+sWTHI2OEsj5oZ4sH8Nov5OFTIPnFBuzotsWo+pjdPamIevVBOzi3MCa
	1PBuBkwEndmFEOold3nn0K3V8udgO3N9XakAGwTJHCnOslnxUj44E38wBzxpficO80sdmhE8
	GpFuSLGVsB+MrWCsKWoEh02tJtBePOu/XodM4IURMQ==;
From: =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
Date: Fri, 25 Dec 2026 20:01:56 +0100
Subject: [PATCH v2 2/2] arm64: dts: qcom: sdm450: Add initial support for
 Samsung Galaxy A20s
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
Message-Id: <20261225-a20s-v2-2-bb6af1d21315@mainlining.org>
References: <20261225-a20s-v2-0-bb6af1d21315@mainlining.org>
In-Reply-To: <20261225-a20s-v2-0-bb6af1d21315@mainlining.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798225317; l=7547;
 i=barnabas.czeman@mainlining.org; s=20240730; h=from:subject:message-id;
 bh=Tcchqwh586hjc3vhmMhdVD07ejnXRjsx0RJY37yWPUE=;
 b=f7a051b/7r6Vb480PJcwa8NUGRgQmqCiq1rXBpvfIh+W+XHlFVb44hGMrzAHU+7QZWm5JKwP/
 e1bhhDp+vaaCnQvMI6X9gJ2eDjZtgeW7Ta5zjBsOqGB4aZ9LyIoH8KO
X-Developer-Key: i=barnabas.czeman@mainlining.org; a=ed25519;
 pk=TWUSIGgwW/Sn4xnX25nw+lszj1AT/A3bzkahn7EhOFc=

Add initial support for SDM450 based Samsung Galaxy A20s.

Signed-off-by: Barnabás Czémán <barnabas.czeman@mainlining.org>
---
 arch/arm64/boot/dts/qcom/Makefile                |   1 +
 arch/arm64/boot/dts/qcom/sdm450-samsung-a20s.dts | 292 +++++++++++++++++++++++
 2 files changed, 293 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615e..ef9beae5823e 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -393,6 +393,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-microsoft-blackrock.dtb sc8280xp-microsoft-b
 dtb-$(CONFIG_ARCH_QCOM)	+= sda660-inforce-ifc6560.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm450-lenovo-tbx605f.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm450-motorola-ali.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= sdm450-samsung-a20s.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm630-sony-xperia-ganges-kirin.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm630-sony-xperia-nile-discovery.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm630-sony-xperia-nile-pioneer.dtb
diff --git a/arch/arm64/boot/dts/qcom/sdm450-samsung-a20s.dts b/arch/arm64/boot/dts/qcom/sdm450-samsung-a20s.dts
new file mode 100644
index 000000000000..98b1c15ddaed
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/sdm450-samsung-a20s.dts
@@ -0,0 +1,292 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Barnabas Czeman
+ */
+
+/dts-v1/;
+
+#include <dt-bindings/arm/qcom,ids.h>
+
+#include "sdm450.dtsi"
+#include "pm8953.dtsi"
+#include "pmi632.dtsi"
+
+/delete-node/ &cont_splash_mem;
+/delete-node/ &qseecom_mem;
+
+/ {
+	model = "Samsung Galaxy A20s";
+	compatible = "samsung,a20s", "qcom,sdm450";
+	chassis-type = "handset";
+
+	qcom,msm-id = <QCOM_ID_SDM450 0>;
+	qcom,board-id = <QCOM_BOARD_ID_MTP 0>;
+
+	chosen {
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		framebuffer {
+			compatible = "simple-framebuffer";
+			memory-region = <&framebuffer_mem>;
+			width = <720>;
+			height = <1560>;
+			stride = <(720 * 3)>;
+			format = "r8g8b8";
+
+			clocks = <&gcc GCC_MDSS_AHB_CLK>,
+				 <&gcc GCC_MDSS_AXI_CLK>,
+				 <&gcc GCC_MDSS_VSYNC_CLK>,
+				 <&gcc GCC_MDSS_MDP_CLK>,
+				 <&gcc GCC_MDSS_BYTE0_CLK>,
+				 <&gcc GCC_MDSS_PCLK0_CLK>,
+				 <&gcc GCC_MDSS_ESC0_CLK>;
+			power-domains = <&gcc MDSS_GDSC>;
+		};
+	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+
+		pinctrl-0 = <&gpio_key_default>;
+		pinctrl-names = "default";
+
+		key-volume-up {
+			label = "volume_up";
+			linux,code = <KEY_VOLUMEUP>;
+			gpios = <&tlmm 85 GPIO_ACTIVE_LOW>;
+			debounce-interval = <15>;
+		};
+	};
+
+	reserved-memory {
+		qseecom_mem: qseecom@83600000 {
+			reg = <0x0 0x83600000 0x0 0x2d00000>;
+			no-map;
+		};
+
+		framebuffer_mem: framebuffer@90001000 {
+			reg = <0x0 0x90001000 0x0 (720 * 1560 * 3)>;
+			no-map;
+		};
+	};
+
+	vph_pwr: regulator-vph-pwr {
+		compatible = "regulator-fixed";
+		regulator-name = "vph_pwr";
+		regulator-min-microvolt = <3700000>;
+		regulator-max-microvolt = <3700000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	__symbols__ {};
+};
+
+&hsusb_phy {
+	vdd-supply = <&pm8953_l3>;
+	vdda-pll-supply = <&pm8953_l7>;
+	vdda-phy-dpdm-supply = <&pm8953_l13>;
+
+	status = "okay";
+};
+
+&pm8953_resin {
+	linux,code = <KEY_VOLUMEDOWN>;
+
+	status = "okay";
+};
+
+&pmi632_typec {
+	status = "okay";
+
+	connector {
+		compatible = "usb-c-connector";
+
+		power-role = "dual";
+		data-role = "dual";
+		self-powered;
+
+		typec-power-opmode = "default";
+		pd-disable;
+
+		vbus-supply = <&pmi632_vbus>;
+
+		port {
+			pmi632_hs_in: endpoint {
+				remote-endpoint = <&usb_dwc3_hs>;
+			};
+		};
+	};
+};
+
+&pmi632_vbus {
+	regulator-min-microamp = <500000>;
+	regulator-max-microamp = <1000000>;
+
+	status = "okay";
+};
+
+&rpm_requests {
+	regulators {
+		compatible = "qcom,rpm-pm8953-regulators";
+
+		vdd_l1-supply = <&pm8953_s3>;
+		vdd_l2_l3-supply = <&pm8953_s3>;
+		vdd_l4_l5_l6_l7_l16_l19-supply = <&pm8953_s4>;
+		vdd_l8_l11_l12_l13_l14_l15-supply = <&vph_pwr>;
+		vdd_l9_l10_l17_l18_l22-supply = <&vph_pwr>;
+		vdd_l23-supply = <&pm8953_s3>;
+
+		pm8953_s3: s3 {
+			regulator-min-microvolt = <1224000>;
+			regulator-max-microvolt = <1224000>;
+		};
+
+		pm8953_s4: s4 {
+			regulator-min-microvolt = <1900000>;
+			regulator-max-microvolt = <2050000>;
+		};
+
+		pm8953_s5: s5 {
+			regulator-min-microvolt = <400000>;
+			regulator-max-microvolt = <1140000>;
+		};
+
+		pm8953_l1: l1 {
+			regulator-min-microvolt = <1000000>;
+			regulator-max-microvolt = <1100000>;
+		};
+
+		pm8953_l2: l2 {
+			regulator-min-microvolt = <975000>;
+			regulator-max-microvolt = <1225000>;
+		};
+
+		pm8953_l3: l3 {
+			regulator-min-microvolt = <925000>;
+			regulator-max-microvolt = <925000>;
+		};
+
+		pm8953_l5: l5 {
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1800000>;
+		};
+
+		pm8953_l6: l6 {
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1800000>;
+		};
+
+		pm8953_l7: l7 {
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1900000>;
+		};
+
+		pm8953_l8: l8 {
+			regulator-min-microvolt = <2900000>;
+			regulator-max-microvolt = <2900000>;
+		};
+
+		pm8953_l9: l9 {
+			regulator-min-microvolt = <3000000>;
+			regulator-max-microvolt = <3300000>;
+		};
+
+		pm8953_l10: l10 {
+			regulator-min-microvolt = <2850000>;
+			regulator-max-microvolt = <2850000>;
+		};
+
+		pm8953_l11: l11 {
+			regulator-min-microvolt = <2950000>;
+			regulator-max-microvolt = <2950000>;
+			regulator-allow-set-load;
+			regulator-system-load = <200000>;
+		};
+
+		pm8953_l12: l12 {
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <2950000>;
+		};
+
+		pm8953_l13: l13 {
+			regulator-min-microvolt = <3125000>;
+			regulator-max-microvolt = <3125000>;
+		};
+
+		pm8953_l16: l16 {
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1800000>;
+		};
+
+		pm8953_l17: l17 {
+			regulator-min-microvolt = <2850000>;
+			regulator-max-microvolt = <2850000>;
+		};
+
+		pm8953_l19: l19 {
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1350000>;
+		};
+
+		pm8953_l22: l22 {
+			regulator-min-microvolt = <2800000>;
+			regulator-max-microvolt = <2850000>;
+		};
+
+		pm8953_l23: l23 {
+			regulator-min-microvolt = <975000>;
+			regulator-max-microvolt = <1225000>;
+		};
+	};
+};
+
+&sdhc_1 {
+	vmmc-supply = <&pm8953_l8>;
+	vqmmc-supply = <&pm8953_l5>;
+
+	status = "okay";
+};
+
+&sdhc_2 {
+	vmmc-supply = <&pm8953_l11>;
+	vqmmc-supply = <&pm8953_l12>;
+
+	cd-gpios = <&tlmm 133 GPIO_ACTIVE_HIGH>;
+
+	pinctrl-0 = <&sdc2_clk_on &sdc2_cmd_on &sdc2_data_on &sdc2_cd_on>;
+	pinctrl-1 = <&sdc2_clk_off &sdc2_cmd_off &sdc2_data_off &sdc2_cd_on>;
+	pinctrl-names = "default", "sleep";
+
+	status = "okay";
+};
+
+&tlmm {
+	gpio-reserved-ranges = <0 4>, <135 4>;
+};
+
+&usb3 {
+	status = "okay";
+};
+
+&usb_dwc3_hs {
+	remote-endpoint = <&pmi632_hs_in>;
+};
+
+&wcnss {
+	firmware-name = "qcom/msm8953/samsung/a20s/wcnss.mbn";
+	vddpx-supply = <&pm8953_l5>;
+
+	status = "okay";
+};
+
+&wcnss_iris {
+	compatible = "qcom,wcn3620";
+
+	vddxo-supply = <&pm8953_l7>;
+	vddrfa-supply = <&pm8953_l19>;
+	vddpa-supply = <&pm8953_l9>;
+	vdddig-supply = <&pm8953_l5>;
+};

-- 
2.98.0

