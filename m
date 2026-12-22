Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949948;
	b=ZTXRkXBuXEqHHWDchb8vyhO7ITBgfffqpQ9eOoSWxRn9fFMxK8DP5giyPkAhjvmsnVoe
	 odw/AI7xZAccRwiFYQ6fuxIj4XA0ddsylPPpjU4br3aEQdGWUPDaWOzYSsL6kwbrpVB/z
	 yGW82nna8lcnVEu36eYqhbZoWm2RHpTBp87AnYQjvzMM2Bc7+xqja5gynZvkLaqAiF0SW
	 KoyNG65sY/0+fwGFKbCTQDNPh3wYHTT6xoS1PfusF6iL/td5mmXuRh6YgLOCWUVMiPBpM
	 P/EiMofdgtkU4ipHlo3FdobJq+a0ZLPlJgjXRL/P5Ey+SWNmj8+ex1yifmYldyQhKoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TkQ+LmM/KtXPnm+uiy8Y/p1G01YqIRGvRQGoUD2ehhE=;
	b=EfoPTcWjpaIBh8Jh4C0qd0FR2Vb0rK5sX+PLIg34r7cVkSij4wyEH3UtZcstGgJE9tv0
	 4MHjzBe7bG1RhEcsReaYgMwYIzvTsg2PCXIMt7wtue2dMPU/d2WrL/fSbk0MrUzUJvEpp
	 aDfpzMS3C/J63uUeLlkLj+G6qvo6B/RMqtiW3lFcn+WPthf9PNoUCf07/FUwtKGQGfdvg
	 pSATMIW6q3VWATtUNb6wNQCflPhlTDg0NcRz8uinwL6e2dUn1pxHjr9C4CmRgNdpIo7zT
	 QMe/D00VgN1+T2RLuyGM0fRe5TCJqFv4uNj2uh0CmwWXeVqaNY0umaxMVpxoEARPoaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="gJY+tdg/";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936A5606A6BC
	for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 14:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 936A5606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=gJY+tdg/
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5690bc00e9so150997866b.3
        for <phone-devel@vger.kernel.org>; Tue, 22 Dec 2026 06:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949947; x=1798554747; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TkQ+LmM/KtXPnm+uiy8Y/p1G01YqIRGvRQGoUD2ehhE=;
        b=gJY+tdg/2FBn2N/obwxnwvWGKEbnKdwuO9PJ/eYFzNxX7sC0J+JVemG8fp5wKfveiX
         V7VZr6b1itNJ89C4uLrpiVu+ZwjIImMpxchnrauBNNIPXYZpfK/450OyiUG+PYqqDEkv
         NNst0TYEoXEUjgs9trHJ5d08l6Tdyq/lw80jdKDxmevUYj/Zg8ENrvQhZxc6e1WbdcaG
         WdPh7GoR7hbD64NVFQuKhcblJFbs7GG2KcqRLrMkve6znaLzh4gd8dy4AgOcyuoxDIcx
         XiIUWs6s3/npWuMifDDEUcaCA0d+3YAde+zmiLm5YPo9BODSbwtCuhhkhG0UKrkvAIGF
         KW8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949947; x=1798554747;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TkQ+LmM/KtXPnm+uiy8Y/p1G01YqIRGvRQGoUD2ehhE=;
        b=LoM+u6xkTyC7I7QbTqX49pINSyJc/TqCE94iB1/c2voHYRDFEs8pxTDMP2P7qHpKCW
         fAUavVePLUdmM1jNYzWXhiuO1P2WxiSg4+sRrSO/VdERYHft8JH3ZXHfiZMG9h7qP9vJ
         dgY2RqHUF4fLrTOxayeP+pDyx6N1Dydj3J2kDk08cxvlSbjxNeJyXK4UWPTaIj0PPFOD
         GpntJOwWFGJwVfw7hUxCnDDc6HLrc7oLtdkiyZm0awBmrRoEu52YnnGdpV+kq9L/Lzqe
         OUPNVbz2B0wyl0YSINtG86GFFYMgSAqgGuKFA3D3lGpzcf9m5mD0xSeb0CevlbuLQFAK
         QW3g==
X-Forwarded-Encrypted: i=1; AL+hErG830GjbVVyh9Tybug/rn+Q778k6UHWJUk/i30QkHz+T62Kn3KBYeYEkW0GeN7bPWhmg+4NoZYRaB3STw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH2K+n0Wjcwz2AWuZnWloHPhWAnpqT55RPN4uo29H5LFBDw20Nk
	en0lUrwhKFwBeCNQH9pi912D0Bv46HrSKxtcNHJrIjHZYCf4g62lSH4ryFGHxYKS2OI=
X-Gm-Gg: AZFdTZcAuHDJtSShS25JgEQw91w7YZ+NKIqKAkKzzcMuJQXSgmFsZZxrvd1XGQzZUd9
	Q+LKXPOQ55bY453U4XPoL+kAaxlLipNpjYA0bNg1n9XHAPs4R+/TgwdqfVPEb5eAJXdWDFO6XMk
	6EnLoJQM5G/G8vDGXaHhbHIIFh0aJk8ftlPxlmp6CX/WL6imPNrOhFATOVKk0yP7Fd2+HGiTYWc
	J6ryfVfIpcg95d3mYgQloixmhYeNsCZ9rxVcqccEO9ApQTC3U31J7XhTz99BYgs5csEv9wI+JN7
	BqhjABfgdH27Uk6+SH42kE5FIgLXruAwQPXmABhw9HpJedc7Ho7UuhuTuOZpNUkGS4W1ijfoGHy
	3531CqLvxcQIFYlQ/EjuQd4xBOzSt79b8757abv5eE6BXdEYsOTmhZkmGAtxXMvi/6HlT8Gymti
	WUQvGeBzjdexVL0GdgIYDsWpz2eSqImH3QKh0NSvNPC4W8big82sxBgs1Uj3cYsRM/JfBIzq5Pi
	9UA+T4d5T2PgynBPw156pqufT/Ahfu/MPKEJv7DHEHLNZeoKQTpK9yMB7NyfHfVuToqHpUJrcbS
	wdcpXoQJwwy8KvPFqZpIO278Sqt3rZusMRD9MPIfddgwf7Dnog5WttINhz05oOaK0zmxj6xkAWh
	lSajl+xeDJu/l1ahG4bvujEbk3sTd/fU611cKrhtL8DykNxBl8Q==
X-Received: by 2002:a17:907:928b:b0:c56:2fb7:7d50 with SMTP id a640c23a62f3a-c59ea82731amr157733266b.45.1797949947164;
        Tue, 22 Dec 2026 06:32:27 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:26 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:21 +0100
Subject: [PATCH v2 6/8] arm64: dts: qcom: sm7225-fairphone-fp4: Add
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
Message-Id: <20261222-px8618-v2-6-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=3866;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=+ihtO74UK3F3Fako2M/aiSvPIWsv0aBl9uiQOpPgC1c=;
 b=AWubHsV45GSOxawMWImhGx4rGXu7Nm0GWBaAatNaurfnyfhA9/tOJ9N/dOAUGQh2Vlv7HPO6n
 +iGhLrfswtTCv62EyaCkNxSfEPBMQhZfeF15cpMqlnD98oKywd7vVqt
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
and hook up the Pixelworks PX8618 bridge, which sits between the SoC
and the display panel.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts | 104 +++++++++++++++++++++-
 1 file changed, 101 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
index 49b67f6ab889..96312586379a 100644
--- a/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
+++ b/arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts
@@ -58,6 +58,7 @@ framebuffer0: framebuffer@a0000000 {
 			height = <2340>;
 			stride = <(1080 * 4)>;
 			format = "a8r8g8b8";
+			bridge-supply = <&vreg_px8618_1p8>;
 		};
 	};
 
@@ -81,6 +82,23 @@ lcdb_dummy: regulator-lcdb-dummy {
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
 
@@ -816,7 +834,45 @@ vreg_l7p: ldo7 {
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
@@ -848,7 +904,7 @@ panel@0 {
 
 		port {
 			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
+				remote-endpoint = <&px8618_bridge_out>;
 			};
 		};
 	};
@@ -856,7 +912,7 @@ panel_in: endpoint {
 
 &mdss_dsi0_out {
 	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
+	remote-endpoint = <&px8618_bridge_in>;
 };
 
 &mdss_dsi0_phy {
@@ -1103,6 +1159,25 @@ xo-therm@0 {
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
@@ -1231,6 +1306,29 @@ platform {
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

