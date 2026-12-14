Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269250;
	b=D7gRUHGfx0Nmu355tuEXiRW8JlhoO82Oe9Ibx7KoWIdTvxbtvV5kKRAZdHhhab3fuPpB
	 Ph1Xvwog6AiHMuvbJKUqzTomDTdCyuJ2/Gkz9HV+XHqCpwLmusMBqxZ1zfc8udk8g8Y/Z
	 XfvRhRuNfcDNWPUQdX4ss9wV9FT6cCWQW8JclllPzZoN81JLPfzGBBvqzsxLqrPDijfAb
	 5BOS3cMfb8QUJVKBXMZINAOKcfGk9XFq6Vea6yYi5C7oytMVqpJwKWXeJg1a+kLidsZ8d
	 LbihKmiOousGnXx+PCfCc9I+4Wqb1bEhxValS2EagV2/Y7p9veReCG5wAWAtvE6YUOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=72Xf2YglPkejIexD1O9cdH3zu73f+2lvsd/rCtkLucw=;
	b=ZHMi34e7t16chEgIrNhnugIqpRWpH68qJNoe8BxZ7bzfvLV5GDyGdLOmxV6l1ckmHxSY
	 rQNwNyROE1eiw0x2udSluX0M1LSwMQ6xCNabGDX/CZE+vIPMjoEtxfGYyU5rYVhe1+CcX
	 4Z2yaf728v1F/MMYc4aJJgjByZbc9KzHeSySpR3mUS5v4VBgZl7CSaveQJeWK+23cI2Zc
	 3xKteHpyRBMXuXECaYMNoP1QYMl7NCX8WOLGcXjc4Z439heeqCX9muBYvzbIkCDAPZwb6
	 GHrTLP7i5Ez+pLvUL734d8/YvssHzpIXEOFUjzjyMmznBMKF1BFTfnhxqPBVdyhQRPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbDLZgrL;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259E6606A334
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 259E6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbDLZgrL
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c525b413cceso553753966b.1
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 09:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269248; x=1797874048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=72Xf2YglPkejIexD1O9cdH3zu73f+2lvsd/rCtkLucw=;
        b=MbDLZgrLjX36Ld0I+Iqq2A6pRhJMNmuu4bomWqQxaLS8KZtAdCsNQvL0OQjpglqxZ5
         BHFw82fA5b/FxILihAFbj4Z3TremlQgoHVYidLddOyndOgAGhUaZLm9BcSvVU8/EnZQI
         mjNq7XkiLaBhHsR8GslUM/yKfl128RhhMeIBNDRSKHlCjcLkHVQveTQ/W2wDqApsZJxI
         ivOUiaBK6QE67Z6sITAdvwY4XebzYilxW5FJ3nEECymEGcLQ534/QXlPdyX2Gq1py09b
         hW9FmPbRUEbksvGjOk4ZLe5A9cuyX0YDXtXiJJHB4t0Mqepbk/+2khy+NSul4p6sb197
         B9NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269248; x=1797874048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=72Xf2YglPkejIexD1O9cdH3zu73f+2lvsd/rCtkLucw=;
        b=qxkrg/xs6PmPlGDP7doXX5VZqnYvt/TuI+4tP2lNxje1HAi0MlwgZs/GBHSx+nCOHn
         EOBirY8zMNZqcYU8rxUoZ1JURYtMOjpAfnm7IbXyOJSEv7pUxWnR8xoGPy272oIK05rJ
         IJ6zEVN/HVmNHXzft0riWzQb53+88hBdsIgP9KJkM8VSLpsyL/dLeaitwP6DNsJJwFHM
         MqWllD40Aaubw90ZSz2S8bWPmLK4XWk34bvA5S2GZYAFdeMtEJSpq7ImaRMzCWZpO3gA
         u266VDlcQeyGD2Kj1elYap3D+zvFCOtcCPfcfHqTzrZpVNWX5fCgfuDENQbebiVaLAuy
         4mpQ==
X-Forwarded-Encrypted: i=1; AL+hErGq/1Vvioc5IRC6IET3g4Fgw1Su66KjEnXxpKqPx4thek5prM5vH657TVNZ+p0cwnqj7A+x8oJG4jKlPg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtisG9Y3UmmB/QjCt5FCeRXRA2YcKcfOWGdpCUirVBZCU6xJus
	GUHH3BiZYV2bvch8NN2aLfKAtURfJSqAwOT+oRp0OZesdLvufKBgI0Ih
X-Gm-Gg: AZFdTZedYDqhDceRbJEPibA0HMD9b/WGoaa9iB3Ivh61tkr+9tL6fdhu0dBy4wBFWqe
	8fZ5trrEUmkVm/r24ChqcgY5v4nYQr3cL3CGmazeRke6viBzT2SQGP91YpqfGmxO+ehhFHWJGZM
	oFUTRh3hoKnvPR2wKUtTx/bBrSgL65rr21pM98J/X7H6kUetgEM3lwLVuDo8F/D2vB0ZQzoOmQG
	0PClSPbqyR30KEBh6Zzi/4s56P+CBCSXt0dCpKxiFC7je5qhme2e6w/3utbHZ+5NWRr0EnIf3BY
	199vxKIh52ratPIY00vSb3f4qx8LDfdyok2FlIKi5TrCdPZitHyNtpCUGaFbtNsJMLCY8bdRqkP
	eNHUigmEQkc/w/hGZfG+DKfA06XD7u1zLTxzWb17Y3vqb3Pzk2NyNtfV5UiSg5cD32VtYASQPes
	9+b6t3pKY/vGfk3BoUgRuHoP3X6oeHpx3QuEkiYiPyCnWV/gM1UX6o/ipIKRsq77j+uYLVMoBYp
	EC0CKcVzPuL71QeY5o7s0MFt5+V36aRcntZXDA7Uq9v38nOcV26jcIfpY7IOVvuNxN+pS/Gt2yP
	q37+z5ynr2Y/HYBNqYPT9sXicCGnznsvXoX/nm36cPC3Tce8xCqNPgZ1LGZNsmfUdBQQNVgpaNn
	GFTNZlW/WZ5hiu+6ZrgJitCwWYhh2KM8gL0r9Na1nrnPJ3dHzYQ==
X-Received: by 2002:a17:907:3d93:b0:c55:677c:aa17 with SMTP id a640c23a62f3a-c55edb4dd29mr491074566b.32.1797269248283;
        Mon, 14 Dec 2026 09:27:28 -0800 (PST)
Received: from workstation.home (44-134-210-87.ftth.glasoperator.nl. [87.210.134.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f96d8sm206798766b.66.2026.12.14.09.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:27:27 -0800 (PST)
From: Stanislav Zaikin <zstaseg@gmail.com>
To: devicetree@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	phone-devel@vger.kernel.org,
	Stanislav Zaikin <zstaseg@gmail.com>
Subject: [PATCH 1/4] arm64: dts: qcom: sm7325-xiaomi-taoyao: Add SPMI ADC channels and thermal nodes
Date: Mon, 14 Dec 2026 18:27:20 +0100
Message-ID: <20261214172723.674944-2-zstaseg@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214172723.674944-1-zstaseg@gmail.com>
References: <20261214172723.674944-1-zstaseg@gmail.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the SPMI ADC channels for the PMK8350 and PM7325 PMICs and
describe the corresponding thermal nodes.

Signed-off-by: Stanislav Zaikin <zstaseg@gmail.com>
---
 .../boot/dts/qcom/sm7325-xiaomi-taoyao.dts    | 213 ++++++++++++++++++
 1 file changed, 213 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
index 2d19101f3a51..b47d3cfcb0f1 100644
--- a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
+++ b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
@@ -218,6 +218,106 @@ rmtfs_mem: rmtfs@e7d00000 {
 		};
 	};
 
+	thermal-zones {
+		cam-flash-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pmk8350_adc_tm 2>;
+
+			trips {
+				active-config0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		pa-2g-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pmk8350_adc_tm 6>;
+
+			trips {
+				active-config0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		pa-4g-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pmk8350_adc_tm 5>;
+
+			trips {
+				active-config0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		quiet-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pmk8350_adc_tm 1>;
+
+			trips {
+				active-config0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		sdm-skin-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pmk8350_adc_tm 3>;
+
+			trips {
+				active-config0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		wide-rfc-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pmk8350_adc_tm 4>;
+
+			trips {
+				active-config0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		xo-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pmk8350_adc_tm 0>;
+
+			trips {
+				active-config0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+	};
+
 	wcn6750-pmu {
 		compatible = "qcom,wcn6750-pmu";
 		pinctrl-0 = <&hst_bt_en>,
@@ -659,10 +759,123 @@ key_vol_up: key-vol-up-n-state {
 	};
 };
 
+&pmk8350_adc_tm {
+	status = "okay";
+
+	xo-therm@0 {
+		reg = <0>;
+		io-channels = <&pmk8350_vadc PMK8350_ADC7_AMUX_THM1_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	quiet-therm@1 {
+		reg = <1>;
+		io-channels = <&pmk8350_vadc PM7325_ADC7_AMUX_THM1_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	cam-flash-therm@2 {
+		reg = <2>;
+		io-channels = <&pmk8350_vadc PM7325_ADC7_AMUX_THM2_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	sdm-skin-therm@3 {
+		reg = <3>;
+		io-channels = <&pmk8350_vadc PM7325_ADC7_AMUX_THM3_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	wide-rfc-therm@4 {
+		reg = <4>;
+		io-channels = <&pmk8350_vadc PM7325_ADC7_AMUX_THM4_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	pa-4g-therm@5 {
+		reg = <5>;
+		io-channels = <&pmk8350_vadc PM7325_ADC7_AMUX_THM5_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	pa-2g-therm@6 {
+		reg = <6>;
+		io-channels = <&pmk8350_vadc PM7325_ADC7_GPIO3_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+};
+
 &pmk8350_rtc {
 	status = "okay";
 };
 
+&pmk8350_vadc {
+	status = "okay";
+
+	channel@44 {
+		reg = <PMK8350_ADC7_AMUX_THM1_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "pmk8350_xo_therm";
+	};
+
+	channel@144 {
+		reg = <PM7325_ADC7_AMUX_THM1_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "pm7325_quiet_therm";
+	};
+
+	channel@145 {
+		reg = <PM7325_ADC7_AMUX_THM2_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "pm7325_cam_flash_therm";
+	};
+
+	channel@146 {
+		reg = <PM7325_ADC7_AMUX_THM3_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "pm7325_sdm_skin_therm";
+	};
+
+	channel@147 {
+		reg = <PM7325_ADC7_AMUX_THM4_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "pm7325_wide_rfc_therm";
+	};
+
+	channel@148 {
+		reg = <PM7325_ADC7_AMUX_THM5_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "pm7325_pa_4g_therm";
+	};
+
+	channel@14c {
+		reg = <PM7325_ADC7_GPIO3_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "pm7325_pa_2g_therm";
+	};
+};
+
 &pon_pwrkey {
 	status = "okay";
 };
-- 
2.55.0

