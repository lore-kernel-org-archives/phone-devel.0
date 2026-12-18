Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611999;
	b=4cY5rr5mNp8qkxo767hBk+ObOvGBUhm1jGU9aUgEHpBoZvNiG9oaMD8N/zvbu9E3SrkG
	 F+CZ88SQuQm+mpDnspG6VPKZY+S3n+EmUH7ZuKCcDlQUHITWITxKzmckP6Fyheug/80/7
	 SpsfQ91HTmPqwww364yhg2bguub0AiMsO6lIKG7QClYKikvEK/Xc30u/IXtYoYpUh9h0E
	 ejowt1lMSIZntwx0sFK/EAvnOukD2mz1Xwek0MhHQY3q1OKis4bsknPOukQXTsEr6XxIb
	 SPwXLXVpK15AcOVByu0lkXYgwdht8qVTHP3JnuqJQ8l+hBRoy7nZRTPg9noBqwScusg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=zq9XMu+5qYd/JPchDM27bhhIDr+ElJUKcOQsLJjR4Ho=;
	b=cvAzIzhqwIaNRiqmzVmC+7BFkZkAyEsYlP7Lif2exy58c86rwfmjFkXPYZdZUcc7ERgc
	 8g1qms8254PRxaDlDyTrJ3JARBxtI5/77Sm+PIMZs/sVcFg6xXi7cHYvqW8XAcpN8QQ1N
	 Ql6hmlvYATvndqdDHb4k9/gBOorgyEZ8oLZ1uSTW/w11FfFJw9dL8m6Bv8OGQHSg2UBG8
	 eFSVumFhaIGhcRHQC/3vw35CUFlzcaTMeJ0xH6YY2OREqgDHklMf3m84Oe+h6MTGEYk60
	 dlrUO3/r2n60It/a+xvcuTaegLctQtEEQnhbEAomLHbzAJDEqDswyVk9MbuI8W4IuoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=TSpP5Ozz;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0CBD606A699
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 16:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0CBD606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=TSpP5Ozz
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c566eb60272so366531466b.1
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 08:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611997; x=1798216797; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zq9XMu+5qYd/JPchDM27bhhIDr+ElJUKcOQsLJjR4Ho=;
        b=TSpP5OzzZl1P/fTQ1rTqyO5lGzva7Sos7AVbjkBABgpHcl1IeUWHVUnj84GkOPUfLE
         1P0xQQXaQtIisuwp6xohvM34LLGTWHpLGPFlL2IS/fDyt4hyk4KlFRmgRUPNg9GKpd9f
         X1YAjl9DQrTCEu+xzHJ5HQ/oiL+kAQKHA1Lg42FFjwOWwHZTpr3Q3n8TxNI2H7tlf9gW
         X7ZMdK56J6sOeLD7w+kohKqpgeP8t8hKrFuoXaLi0aTocyOLYPtJyrlvuhNGXbq6Qsp8
         A8Zl76a4m0FR/GEwQM1eLQGQQzCKmyeDCneIU+2UVp2M4AKrBUJhi5Eu+3DSFSu2kVY2
         pwuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611997; x=1798216797;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zq9XMu+5qYd/JPchDM27bhhIDr+ElJUKcOQsLJjR4Ho=;
        b=175MQdSC0bzfNAbQeHlgDDwUSehk5+iQjmlpc5LX2u48K/2qM46Tm6oEGE1byxFMXx
         n9osV2MrelS1mhrvVCJeKhftWcXvQCEYGlg/2XGUuzPVtAAHoqx3SSoFT29ejYCidkvh
         amh2e0Xelz/pQyEuCfSRYU3IiDgOSC0ULcnJD2VX9sKPWby6Us6hkEwm5/zNtV8rq7vb
         nH5OToKz9Yw09qsrwCGNWwNKUN/tALVklxTkVerQc5moDykJvj72zya8SMVHtKl88iQ6
         grhXCiWTh8fs1as3/pyTnIqM/Qk6ivFFDH1rSsovhIFhyAXaYQBRmw7vGWXVOBZ+c8aU
         fPvQ==
X-Forwarded-Encrypted: i=1; AL+hErFGpHiCp6frcBVDQH9VJJhsnv1rMBDOMnE4np+ltFL0gNNC6YzC7qAdJ/W9dM3tXr/FwKyH61ZW0nUEMA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEjLN0l1v5X7tkOiZTvUDyYS4MSjgoRPByuuPRB8fVfeEquNTGI
	wrJoyXptc/eEgWbK5iZShbDnbeglykPabDxf9KUl3X+mBDn0dFIkCjx+gns7pDXqVHM=
X-Gm-Gg: AZFdTZcdUqaX6mTdaz4hEEmdouUxAlVqClcQ2DlzLIZ+amWYh7bj4g2UF5qGeYtneQw
	rFW7DvVRMwcdXHM8Vg0rUz5BijSn6jM5X/cH19Ufkf2HOWmRVASRWYRiFTzx+a+rqyBTFhuEghD
	8BXzjW0c2HwTxzpXGKkeSUmENWvr/fJf2vEIKE9l5GDpQjblMrBegyGztFP5DMaeq6WKe7XzXUn
	CowaZ9POlvH1DmNEfDWdO9BH8HY/GvUQzchQ5Vo8XrS+GD9awnRMIkT6mUihdLv/osieoDbroYt
	dAw5Ck7YDLGiqjxZrZJ+NcND2niuwWsGyBI4ASVllJToAyH4UCwjoEmAT2wBGi8ab+CLQc1doAg
	Rrns2cNIVIJgLMXbo5PwGoOU4JI6K8+fXlGe8k33s4OosGfSPLX8l7js36LAzeo1G1yYDOl4VWZ
	ra/ZvDov1NDwK7eHgnE90NBXUKI4OrfyRYUWr8WFqNf/gbIfx4gff7l1WEmte3CQNTq+qqiFKSE
	tyFJtzGjEqvdjZfLTiSY05UOXZbjtsFaUiEnek7VdI23V4VDyut1ff4f8gvP6Y9oauu7YlBVYa7
	PhlRKMW1VDc0n+h7YFa7BWh7p9HC3MzC1AKkO3u2wnCigsgsSBdgcMPUj9t7rxGLPBzZhBcshh9
	97FmF2XljVx87Y2d9BqpBmbGRsDnQ
X-Received: by 2002:a17:907:3d9f:b0:c56:397a:cbdd with SMTP id a640c23a62f3a-c56a35bce92mr424008366b.23.1797611997136;
        Fri, 18 Dec 2026 08:39:57 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:56 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:45 +0100
Subject: [PATCH 7/8] arm64: dts: qcom: qcm6490-fairphone-fp5: Add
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
Message-Id: <20261218-px8618-v1-7-ec6569ea3b1c@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=3782;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=WsudWWJ+yNuxWbYLthJQJF4mB1PVLPX3Qvx17OwGHkw=;
 b=KtSNYdyMHlS8eReC9jWx6w+zc4vUDuUkS9UFnECfX6BS/FAv5q+IOMNyREkIev/mJFcCN7yQM
 jWMGzc7RDnxDNlxuvyClRyxj5aC2YuBp7iod9XcO+2lwxHNLdjx92+j
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 101 ++++++++++++++++++++-
 1 file changed, 98 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
index 2758f1f57ac0..e2ac546cf26b 100644
--- a/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
+++ b/arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts
@@ -180,6 +180,23 @@ vreg_oled_vci: regulator-oled-vci {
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
@@ -885,7 +902,44 @@ vreg_l7p: ldo7 {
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
@@ -1035,7 +1089,7 @@ panel@0 {
 
 		port {
 			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
+				remote-endpoint = <&px8618_bridge_out>;
 			};
 		};
 	};
@@ -1043,7 +1097,7 @@ panel_in: endpoint {
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
+	remote-endpoint = <&px8618_bridge_in>;
 };
 
 &mdss_dsi_phy {
@@ -1175,6 +1229,24 @@ wide-rfc-therm@4 {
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
@@ -1462,6 +1534,29 @@ qup_uart7_sleep_rx: qup-uart7-sleep-rx-state {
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
2.56.1

