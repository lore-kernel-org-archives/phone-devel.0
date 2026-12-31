Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704858;
	b=kvvxZRjXgOImY4Nf4dLduOiSVvUehhOdVNNprYQ9RCx9P5E0b3RRf38qL4KrjmtvY6tv
	 A+IboCQBW/W4A+Sz9hYdpKed1S1z/dFHzj0p7z2jCT1scA8J24qi1VNtJDxpY3HppEcv0
	 Sk8QQI90pE1wbQ1sylI6AwSEUqV5vHYx7XWHTCqlZ9aBAK9aaxVseYQ9MhxkuoTvT7mVd
	 ATy4cnLORzCBKHsc0778nWJzSvpOzwyVUEZ4tk6JmT4Pl56+EL+a4XX8hkgD5P47Y5UWr
	 Y85623i1Jfh6A6xve5kJkSKo0tkIYhJSm/nY4GMtH72oMoWn7C7QQPGhjcPiK3sH0EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0EN9a/HE9vYH8NH8t3nklZOOyKMntHJ8TWuTghcisVs=;
	b=n2ckojCs+WGgH9oqpXKCBmxJSZNGTEtupYV+sEmy3RvnobbvtW14B2LhPoN3i3+BKdsU
	 GuiDftAI8bbQuTaM0BWK2npaUhk1SI3iUabtJ1BEZ+oLtqaqpolqb9c1FdBxkCFRYa/Nn
	 jlBT2/ohjs4km8sRns0Lnxq1rqgyeJhKF0eupRHNOazZbGMSFauyTBrQECar0teIttQ7O
	 ZRwVwmh642zQpwVdCSKAv2x4Rp7/ZttDOBI6aevfBHh//951isk2A65ZvjidpvW9rlrr7
	 r1q9aJ4u5o2cqorq2U6rZp8GjTNoOeua4e4Dz0Yp0dqyOoj0kFONkbJb0XwukOqwADA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=zWbiws20;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E9360A2606
	for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 08:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E9360A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=zWbiws20
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6de557d8bbcso4225506a12.2
        for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 00:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704856; x=1799309656; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0EN9a/HE9vYH8NH8t3nklZOOyKMntHJ8TWuTghcisVs=;
        b=zWbiws208bUhniO2wf5+43VL+x2IrDxhIgkLE3N5qqd1SDSqIqjqyVjfA4fidkaXaN
         zn0EfEvhJFWXAnvubf/b6/8RWwcyTut6hh4+N3S47EVetJwRsaAx4+lkqNQjDPaq9Vxb
         zEAUthQ+8ga7xDItaTk+Qn+QThvhS+w4ES0pSFAniw+Wd6mCqvUm99FtpARIEVBs/uTC
         pTucyOuWqkik/RCEMZ8Sb2UMFdAo7gfZi827sf3888HUOG+Vzz/ybkLi6NArWc/2Tema
         7xiBjrQtuTKowHujbaqAmek1AbZVzTIBoa//PLoQ0loU1rrK0i0rI0TylfDQ/K4PYhaQ
         dptA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704856; x=1799309656;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0EN9a/HE9vYH8NH8t3nklZOOyKMntHJ8TWuTghcisVs=;
        b=HOuPIuYitHqTQCurSEt4IKRh6WEXa69FCzzjKIymLF0DOwQQnV2e3bmZFrWAlgyA4z
         lpk4iuuBu6PGxnbTpcvArMnkHbbAYU9AHWgGtEEW2VtGuSjh0/pMmVjaoAMWdlHhdH37
         mi6KnU75Tz+U5wXqHOcG90npQFpIc8JAlCvjG6Tp2oVG8+eDvaSIHm9fY44LzU9sSwo7
         uNBLy4PyYBHTND1r1U4vE6NOc0C+KqVtJ4r94uEDnyhfg8tFZSQX8WLwn9hUO2+JWkh8
         /0Dbx2/7nTlK1iY+Zfp4D5C7GBamuFwxKjHmfFeBxoBK+BfHouLZeF5Um8Cwf5tG7C2L
         vyMw==
X-Forwarded-Encrypted: i=1; AL+hErEdYK0Hx2XovwmlAv+ducq4fxkNjb3dOpznY/MsAo55CCbDUP+032+xWalytCEzNji84gwZdMAZgaCmjQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uETjxygzzbqmlIT+SSwSeOmgC79UxXyoAjpuiPEILkeulASeXoM
	JWKbYPxbBXVCEIz/L1Cl6M1KOxe7S4DCWix+7B33pEv4NCLmdr8ph9ZPxUGv3Frhxa8=
X-Gm-Gg: AZFdTZcoEyTCnhL0AL8HPo2DgRqB8aELoSBYsr0iW5jJJxlI3jo5/r2ZdN0hGbUgMJG
	yul1io4c+pbMiv0FnkaQ1MSYzeLXlcjCicOoInKLB2VTV71K8p5kbkh9t9XV/ssQHerrRjj8NyG
	/H4u84mPPMaQ6rKTcvcM2vQl5bw7SFXBmXZxC2vyrApdrQD2QAU5mCTpPkhRbSpMQ5pq1ylWjaB
	8E8rQfxyRfdTTUKgS///kJRYjsavfEMb8Depu/0mqNg2p0Xv0bsJtk8KW/TqUI++uh4ti0Tm0Bq
	KuH6ekI1XS5uAOK0r1y9r5JV99BbtI7XpD/YYh+p0HKyK7Vr6w+mJzODeTuG0tjYgem+u62dS2D
	9cuBNYx8HU5pOR4UXP8Bmt6FEy6YTG5A8b0T0Gwhu3mYP0F1ZPgfZoeHj0qaaIv2pa8TcEdGxEZ
	EA09DR+V9Tmb8mpLEaVXvct+YxV02Xgp3g1KBILrYTu/OaRqiAN6jTqPQsu6PnnUWm8BbqVR6zK
	kUgfaWp3A4io4QfISqt3kUS7B0S9XB6fnmYzNGR/Z00LLPULyu+i/WZ/YhznFirDhyubOUzgNru
	gjQkwiR8lEMjqNjHyV5PZkywCCPd0r85vrog5fxttKPAn8lFwxUlGBzJY0bXL+hLIjc/357NQ2p
	PaD0OAiAoxikLD84ahJB0oYDpH7W2T+Zbt1q3WOmid9IaY7fqqunGT/iQqhDWaAdD62eVerk=
X-Received: by 2002:a05:6402:1952:b0:6bc:a904:b397 with SMTP id 4fb4d7f45d1cf-6d2fce4bc05mr14898305a12.1.1798704856578;
        Thu, 31 Dec 2026 00:14:16 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:16 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:05 +0100
Subject: [PATCH v3 7/8] arm64: dts: qcom: qcm6490-fairphone-fp5: Add
 Pixelworks PX8618 bridge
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
Message-Id: <20261231-px8618-v3-7-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=4079;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=deygcbgXuGIwKu4TcnGXEg4MULjxmuBhsDvF+nEaAZc=;
 b=zxTkgctcmka1Pu9UYhHQp3mp6mmiyIoD8I+u/1wweU5islF2bTy8V+nsdMEk/VpnGd6CgGWd/
 nOiVbg74H25D69x94xgxIDNNlVkrdEkcvcYm2eqAres6XiH6W7U0imd
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 ++++++++++++++++++++-
 1 file changed, 100 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
index 2758f1f57ac0..dfc6081cf0b9 100644
--- a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
+++ b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
@@ -51,6 +51,7 @@ framebuffer {
 			clocks = <&gcc GCC_DISP_HF_AXI_CLK>;
 			vci-supply = <&vreg_oled_vci>;
 			dvdd-supply = <&vreg_oled_dvdd>;
+			bridge-supply = <&vreg_px8618_1p8>;
 		};
 	};
 
@@ -180,6 +181,23 @@ vreg_oled_vci: regulator-oled-vci {
 		regulator-boot-on;
 	};
 
+	vreg_px8618_1p8: regulator-px8618-1p8 {
+		compatible = "regulator-fixed";
+		regulator-name = "VDD_PX8618_1P8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+
+		gpio = <&tlmm 42 GPIO_ACTIVE_HIGH>;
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
 	vreg_usb_redrive_1v8: regulator-usb-redrive-1v8 {
 		compatible = "regulator-fixed";
 		regulator-name = "USB_REDRIVE_1V8";
@@ -885,7 +903,44 @@ vreg_l7p: ldo7 {
 		};
 	};
 
-	/* Pixelworks @ 26 */
+	bridge@26 {
+		compatible = "pixelworks,px8618";
+		reg = <0x26>;
+
+		clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clocks = <&pmk8350_clkdiv1 1>;
+		assigned-clock-rates = <19200000>;
+
+		reset-gpios = <&tlmm 40 GPIO_ACTIVE_LOW>;
+		wakeup-gpios = <&tlmm 43 GPIO_ACTIVE_HIGH>;
+		ready-gpios = <&tlmm 47 GPIO_ACTIVE_HIGH>;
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
 
 	typec-mux@42 {
 		compatible = "ocs,ocp96011", "fcs,fsa4480";
@@ -1035,7 +1090,7 @@ panel@0 {
 
 		port {
 			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
+				remote-endpoint = <&px8618_bridge_out>;
 			};
 		};
 	};
@@ -1043,7 +1098,7 @@ panel_in: endpoint {
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
+	remote-endpoint = <&px8618_bridge_in>;
 };
 
 &mdss_dsi_phy {
@@ -1175,6 +1230,25 @@ wide-rfc-therm@4 {
 	};
 };
 
+&pmk8350_clkdiv1 {
+	clocks = <&rpmhcc RPMH_CXO_CLK>;
+	clock-names = "xo";
+
+	status = "okay";
+};
+
+&pmk8350_gpios {
+	px8618_xin_default: px8618-xin-default-state {
+		pins = "gpio3";
+		function = PMIC_GPIO_FUNC_FUNC2;
+		power-source = <0>;
+		drive-push-pull;
+		bias-pull-down;
+		output-low;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_HIGH>;
+	};
+};
+
 &pm8350c_gpios {
 	pm8008_reset_n_default: pm8008-reset-n-default-state {
 		pins = "gpio3";
@@ -1462,6 +1536,29 @@ qup_uart7_sleep_rx: qup-uart7-sleep-rx-state {
 		bias-pull-up;
 	};
 
+	px8618_default: px8618-default-state {
+		reset-pins {
+			pins = "gpio40";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+
+		wakeup-ready-pins {
+			pins = "gpio43", "gpio47";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-down;
+		};
+	};
+
+	px8618_1p8_en_default: px8618-1p8-en-default-state {
+		pins = "gpio42";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
 	disp_reset_n_active: disp-reset-n-active-state {
 		pins = "gpio44";
 		function = "gpio";

-- 
2.98.0

