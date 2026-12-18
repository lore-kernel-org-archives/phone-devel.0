Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611998;
	b=knB8Y4P8dhDc3ytvHCaFYO4F5VucVlEFTjxok4uLUBUvGqcomd+7sGMVy85J3J8FQJo2
	 eQgOI1E5q1FgrvmI0WgJUbUHJkMChU+fuROOi4yGhIlwLbOwGHT84QSrRMebmxxxzgKly
	 KbAbiR9siPFHUoH0N19U7XSrq+SCqfyYGKfHcHAacv02wHhkh+ZYc1rvHAyDGAzm1VI/P
	 2yOPv6VCED+8uExJt7EoumMscIZir1GWrlIy6doctbyf5/vtxLt00zM22aEQsA405jj38
	 ODyuEkoFgY9TLR2FTSYnfQu2uHiSgIKMYjypjS9W/3ZHnMhwTSB4VhHgDrP8Ma950DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=M6zyLc3Xje7ebKfMV6anvBT+ki9m5G2PdVwckgwgV10=;
	b=hc2sC6i3FntcfNdNWHXKZen7fQx32jMm2UT8zR1oRCqRL++B3HTUOhlzzTbL88EIacsu
	 r9kLfTsYBIWqwpp+s7k1lAa7+epKNXMwc0nD+fkZ1CVLaWuse2GgIYqXgfm3PIuHvlW+W
	 SF16ZvQnNAys95et8qhOLmsXFXncEl589VkoE9BXdJAHCfaE4Hm4uVXKlRUUaY65emSNC
	 VdInELFg9rXT1+EXIhtMfzr3XUncnF36Z4B02DcL7ojTNcOKJBwtr+ZrdML2slYUdHIWB
	 O/eXUY82E4/MQTs/NUg77ybVnA8kyzMbWfhdto0o/jtAUUhLAz+vP79ZOru06EYv7sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=nwN2Wbu4;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844B3606A699
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 16:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 844B3606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=nwN2Wbu4
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso28427766b.3
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 08:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611996; x=1798216796; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M6zyLc3Xje7ebKfMV6anvBT+ki9m5G2PdVwckgwgV10=;
        b=nwN2Wbu48mBPDbe0yQjVyxmwoWHzn0ts8C4naclfjUBDqFBordmRmU4I+vN8FDbwh1
         1WsktfkW4XoaQz4LsJCrZQ+pCX+sHyrSat2KwFjRY9Hz3GELTkU9gEfndL9cHcMK7k7J
         cW7vXia27j2IOYPkor1JPFFPtA6KtJBnXdcMBuvCm6gylN9dSFPUJasFFVqftdE9rNYd
         0MTGm1qSqdrRGO6snaDRMevzZyjLwUxqOkC/egGJ+i00lz3o0N+sTkPrFNopX+A8IINv
         cxJKmA2M2uq+eMPsAmIfNiA6vEQb7uQZP6Ch3Cv277K/fuTG1KeWjpNKMh91UcqeXnmU
         iUng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611996; x=1798216796;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M6zyLc3Xje7ebKfMV6anvBT+ki9m5G2PdVwckgwgV10=;
        b=DJvwk8RXDynhSEc6R5gPYOKBXt65XiH0eJbEsBDsSze1VYONFMF07KzDY7tTH5fj/y
         tvwP5vpSD2AGKkcJj6ozD8zK+dznHGR757ARr+TEwKTKo4NrSY7p8tjOz7L4UMD9yclB
         OgxU3LBK1osRHfgRBJVn5r31PsZGCQjpT0J3W5zKsG/a5Ve9v87IYa5e45Dg/X7NCjfP
         Mj5PxkpXbQaH+c63I0ri0CvYfbxuWPTN8hcfAl/3Iz3lriEhpC1xeTynqcTa7wmC5SVl
         kuuIy7N9B2gJe7idelnHAVpPW5W13rg9je6gUMdZm+FVg3pt1fjL5C2szGFIfLgUbS2x
         3O2Q==
X-Forwarded-Encrypted: i=1; AL+hErF+to9k0VOo8D/3IijviM0qgJYqnaV8P7NmthyUGQ7eVmp5JEHOX8jUiR5xQhaxZoomEiL8CJO/D1LJgg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGlBWjo2vYG14PMUmYk2Pd02H0SU+iOendbJVKyA1jMqutql1K9
	LF2/TERvFmROBVzi0dKxgmSpFOrlW5DOSfvYqx9MTPpjhV8dBX5KWNmB03Ca/dJ1eQBZ9eR0nEl
	61M/fZTSZzA==
X-Gm-Gg: AZFdTZeoCPHka17Q2K1zL0WdruKmxsnW5nBmvrJxJEkQuUItjXPKW8l2xvDW6c3PMFw
	2zs3kO6L9PkbC3Kr3on8y/p+a3R4kMDKD+4j3FkeUf20JPlqoe+2a/CMXhl0eG2s9iFnKBgVHKT
	mtwG5WU9W1Ho9vBCzRY9MT6zy4eOcSYHQDLPhCLhINAb0j7GXRpve7koIE8OeyM5QsgGk2TCB3J
	FHQHszS7ckKFt91uVswUU2KHiNVSX4daxb1qRRl2zJCrhWQrzpOTn/4vMZAmE1dskvICU4HAfBB
	8p/DstjFJLo0jYvx80TlPkZR1xl8lmbM7bd4pdmEwcPVRxxRMYDBPx4VcuLs6+2fkIOWc9mnUuB
	Brl9gtyWeB/s8Sr+NSj2KgcRFR8GujHkUh+Q4xiQeDRVEKKXbXwJjdWBttVgXUCIYYAAkq5gaZi
	I8Uph8z+sXXqWrGFZnS3aANgwipOAajgo+XYtGcV0p3/Ux42ipZT0GxUfbMGbrmKQcsiwhHupz8
	oDpYI+Ys8S7gpPRJRB5gXW1zj7RgUXRu3ALYY0NvHcpKgbgcvBAlS6cjEmFxuusvppheS5oVbx7
	y8t5BISirHO6vHZOeat6aSWNU1uIEfu/5CoQGWLAcUd8ZIdTm6ZdH0eaBugRC7NlRGVaHv14kTZ
	zmMoGFEy3nPvN2IcCf87+5sniGvWk
X-Received: by 2002:a17:906:9c8d:b0:c54:a70a:a718 with SMTP id a640c23a62f3a-c56a3788fc0mr415661266b.46.1797611996037;
        Fri, 18 Dec 2026 08:39:56 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:55 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:44 +0100
Subject: [PATCH 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks
 PX8618 bridge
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-px8618-v1-6-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=3653;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=QUX62MN2Ge9d+vTHuKrTh1f6C6vYaGB34rRyNqRyeHo=;
 b=NdcP1lxwy8c6HTD0XYUQGbXYG5neifplwipIEtJlbjf3f6pXj3qa19MJZAl9xNMM+vL3fXbMi
 Rj9EgFyVAIWBBxlxceUAUR6Ff4pnS1nlLw5K3zM70WB2Q4tkrQXTzp7
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts | 102 +++++++++++++++++++++-
 1 file changed, 99 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
index 49b67f6ab889..c5484a806295 100644
--- a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
+++ b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
@@ -81,6 +81,23 @@ lcdb_dummy: regulator-lcdb-dummy {
 		regulator-max-microvolt = <5500000>;
 	};
 
+	vreg_px8618_1p8: regulator-px8618-1p8 {
+		compatible = "regulator-fixed";
+		regulator-name = "VDD_PX8618_1P8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+
+		gpio = <&tlmm 10 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		vin-supply = <&vreg_bob>;
+
+		regulator-boot-on;
+
+		pinctrl-0 = <&px8618_1p8_en_default>;
+		pinctrl-names = "default";
+	};
+
 	vph_pwr: regulator-vph-pwr {
 		compatible = "regulator-fixed";
 
@@ -816,7 +833,45 @@ vreg_l7p: ldo7 {
 		};
 	};
 
-	/* PX8618 @ 26 */
+	bridge@26 {
+		compatible = "pixelworks,px8618";
+		reg = <0x26>;
+
+		clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clock-rates = <19200000>;
+
+		reset-gpios = <&tlmm 28 GPIO_ACTIVE_LOW>;
+		wakeup-gpios = <&tlmm 49 GPIO_ACTIVE_HIGH>;
+		ready-gpios = <&tlmm 8 GPIO_ACTIVE_HIGH>;
+
+		vdd-supply = <&vreg_px8618_1p8>;
+
+		pinctrl-0 = <&px8618_default>, <&px8618_xin_default>;
+		pinctrl-names = "default";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				px8618_bridge_in: endpoint {
+					remote-endpoint = <&mdss_dsi0_out>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				px8618_bridge_out: endpoint {
+					remote-endpoint = <&panel_in>;
+				};
+			};
+		};
+	};
+
 	/* SMB1395 PMIC @ 34 */
 	/* awinic,aw8695 @ 5a */
 };
@@ -848,7 +903,7 @@ panel@0 {
 
 		port {
 			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
+				remote-endpoint = <&px8618_bridge_out>;
 			};
 		};
 	};
@@ -856,7 +911,7 @@ panel_in: endpoint {
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
+	remote-endpoint = <&px8618_bridge_in>;
 };
 
 &mdss_dsi0_phy {
@@ -1103,6 +1158,24 @@ xo-therm@0 {
 	};
 };
 
+&pmk8350_clkdiv1 {
+	clocks = <&rpmhcc RPMH_CXO_CLK>;
+
+	status = "okay";
+};
+
+&pmk8350_gpios {
+	px8618_xin_default: px8618-xin-default-state {
+		pins = "gpio1";
+		function = PMIC_GPIO_FUNC_FUNC1;
+		power-source = <0>;
+		drive-push-pull;
+		bias-disable;
+		output-low;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_HIGH>;
+	};
+};
+
 &pmk8350_pon {
 	status = "disabled";
 };
@@ -1231,6 +1304,29 @@ platform {
 &tlmm {
 	gpio-reserved-ranges = <13 4>, <56 2>;
 
+	px8618_default: px8618-default-state {
+		ready-wakeup-pins {
+			pins = "gpio8", "gpio49";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+
+		reset-pins {
+			pins = "gpio28";
+			function = "gpio";
+			drive-strength = <8>;
+			bias-disable;
+		};
+	};
+
+	px8618_1p8_en_default: px8618-1p8-en-default-state {
+		pins = "gpio10";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
 	qup_uart1_sleep_cts: qup-uart1-sleep-cts-state {
 		pins = "gpio61";
 		function = "gpio";

-- 
2.56.1

