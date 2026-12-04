Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387309;
	b=JmCTkSGx0DyOVUAsgBMgdL3Zac1yBRW4gBv4akngH3HcKfKY35WEf5I1agRVeFMD5OJz
	 bNBp1cvKKBJDuYY2dIzGsUNmduGHeKrIaQqB/FR7uSBJA1NrM650NxeZR/mMosnWrHUpa
	 1HuwsXv7X4Lhpd6fFfaY/avba9Be1pW1rXQ93doTUGrZx5cbqvLBu4OPwVYXKMk3G0j0l
	 Vpr1la/CdOdJces2gJMpJ07CUZR9vuFI8IAFU9rVf+GseAwp/7w98f/b8T8csNAiTRCa6
	 5uxZOZbbilKE0ei9MJE+XJqU2IFwldLdLSAlpvDDs3anZB7oi1C6AAAlPhCezTPgrjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=3z77cflC75tH3V0GGBjQ3GBzAqM5ObkLfSeM5fyzF7E=;
	b=FWjsYMEG7qVdsf9cyASBaZSaZPVhhJ/vgeu8H3L1APdN3EQvQ1oM3B6SMd3x765KHcuZ
	 HirBLrfVjOzEcpL2pN/acOoTj2t8kQvo/U8yqFosHc1FdUOGfgfzmyPSc4scXtV0c9E7K
	 uoZGTr01iYI3oOFOVQvxVWozhJR/MuET/14DygxP0C1NpX5OKG8aJRixKLlGVQXPlmUKY
	 oD2QcCb8XvnSafwRexRZa4N9Ay+pG5R0oSthT/b8Pj6Ep9VQfKkaJ2U43DrfttYVwtzt3
	 038B105WVnbh6fWYKxw3a7f8/vuWY0LG1Pvd1YMjTK1NPPNfb0r84m+VP/UvIRFEPAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9k1nXqG;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C5F606A336
	for <phone-devel@vger.kernel.org>; Fri,  4 Dec 2026 12:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C5F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9k1nXqG
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c50933bdf4bso178796066b.1
        for <phone-devel@vger.kernel.org>; Fri, 04 Dec 2026 04:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796387307; x=1796992107; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3z77cflC75tH3V0GGBjQ3GBzAqM5ObkLfSeM5fyzF7E=;
        b=t9k1nXqGo/D9qoWIeHDagdZtBwGKZVvZlIn+nVAxP6D0k3D3TmVgLpPPsyfdOSKqR+
         eYcofkWNCPYb0FfJ53ptRca2YIpQRdGCRFwdilPEJDIKIZKSsWyx0Sdg7eWMpnYgAzz8
         liFATSn6FAldxcmovm7ndq0rl1oTA+3IVwq5sarBLkdlVrkO4C0F+nZfl2mtxPJf6AU4
         jzI5++PyONviqPtbP3aOwYf5WBjVXHrLBPY4djk80da3gM2unLeDIgsjClHnlQ0uKoYI
         HjZyLt0qbCnmT7/fJ2KxENDglN7RCGYsh5+dLaIg2+tYJQOetHwq6KQvW1kPgBxijQ7V
         qfxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796387307; x=1796992107;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3z77cflC75tH3V0GGBjQ3GBzAqM5ObkLfSeM5fyzF7E=;
        b=LrnKOZO+yfItxSOyLDjugZ+RBElPt/HmrDWWo4piMboEKiLStvlLG1WHSXJKbyUOzU
         Z5gQW1TW6pFIP5hCNJMnwP1pbY/J74FZAB2obZPGajPEvnXpe/6T7VH6gsO0YmU57xP1
         5VQL494mqSalwNy+CYgnd6WuGURwtZ8Ih/2r96QmA81yrYBoXG62Qs7ilwT+s8/YqQif
         3nJe+HrF9x2I7gecEXMbTrEbfyRJNzSJOiF2VnHBvbPfYBsWB4fCzlC4phZMuKcrR7bS
         OpbqIHP3+tRAwkWRDmwHTzstxhSWjm6Q1A+J9LVf5hzsFBZdl0fA29HIEA5jfGp+IRvp
         BQjQ==
X-Forwarded-Encrypted: i=1; AL+hErGdtp2gxu6fUqazczUAUE41rW776xaItKavoYJbKg38sWJTuW5i2T06bTGugvv1dGXsu6RlSw2lWOR7ZA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+vDHbjtdRi9jO5ujCCMG89yOAwBfaAspSHXudqZgqgWEiiRgkX
	Jp25VAlbGsMV3Hu2HmTt32bZweyqY1X1cwGZ2EOWg0UKSlU07DY4Gvoz
X-Gm-Gg: AZFdTZeApVO7CzL7PIbSmIFRNNc3YpSYlf5wXE2V4s0H8kUbh+bx0hWYDYy6JSReCoW
	sg7StezC6bXzoCx5JJJRsRiPzS8a9YCx+QJP8xRuC8rjOlKH9ZaLf1wAJDDwJ/UjHAQnBjRrNN6
	UEX+W6TFWUzhYhlD59EjPc0sSNrVPnxv2pQHcCR5QQhzm6/NpP+A/1woTTqRNuLoekqlo4GNmJu
	as6bY+Un5cMCvPoNevUQHF6JTPWeWZFbhyAJd3W3TquESOykNgRChYupVTPJajszJfji3OH2v9R
	VkqF9+deEJk42Xbnlf8vTX94XIq+/1p8QJeM77NGq/qLxz39Nj+0rGQ3WH7G4cQLPiZVyUyTgb/
	FnlCLbhg766nvals5D+dqYRxc3/UFt2JnDR2+yfgKuXzphv0GMxh2lswWl+c5V4B9k1/G5UvIc6
	oK2enXfAiB7mq80sthHJlEYhJh3VsuhgDNtkdl2EEPaia5e23H1+ZfZzPFsKHULuT6lKJxgBo9Z
	gSzm3MFmOvIh2w2VBjU1v2BXJhGJO59YRJivJXIpGcbqy+caXkJBtFNPXUy5snTGuWFJ/Jpwau7
	k5eHNLijAfKF7ajN/YwQ6pECahYO8bjNqhPTfvysUsA=
X-Received: by 2002:a17:907:553:b0:c52:75aa:9bc0 with SMTP id a640c23a62f3a-c5275aa9d43mr7648566b.11.1796387307125;
        Fri, 04 Dec 2026 04:28:27 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm110905666b.59.2026.12.04.04.28.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:28:26 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 04 Dec 2026 14:28:25 +0200
Subject: [PATCH] arm64: dts: qcom: sm7125-samsung: add thermistors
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
Message-Id: <20261204-sm7125-samsung-thermistors-v1-1-df7032c1aed2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqDMBAA0KvIrDuQxE/FqxQX0U51CokyE0UQ7
 960Xb7NO0FJmBS64gShnZWXmGFvBYyzjxMhP7PBGddYZyrUcLeuRvVBtzhhmkkCa1pEsayrlpq
 hLcl4yMEq9OLjlz/6v3Ub3jSm7wjX9QGAawhVfgAAAA==
X-Change-ID: 20261204-sm7125-samsung-thermistors-3548e6b83e0a
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>
X-Mailer: b4 0.15.2

Add board thermistors from pm6150 and their respective thermal zones to
Samsung Galaxy A52 and A72.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
Add PM6150 ADC thermistors used in Samsung Galaxy A52 and A72. The
conn_therm and chg_skin_therm labeled thermistors are used by the fuel
gauge to determine the temperature of the battery.
---
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi | 124 +++++++++++++++++++++
 1 file changed, 124 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
index 59ef4921f31e..be8ab2fd8602 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
@@ -149,6 +149,64 @@ rmtfs_mem: memory {
 		};
 	};
 
+	thermal-zones {
+		xo-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pm6150_adc_tm 0>;
+
+			trips {
+				trip-point0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		chg-skin-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pm6150_adc_tm 1>;
+
+			trips {
+				trip-point0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+
+		conn-thermal {
+			polling-delay-passive = <0>;
+
+			thermal-sensors = <&pm6150_adc_tm 2>;
+
+			trips {
+				trip-point0 {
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
+			thermal-sensors = <&pm6150_adc_tm 3>;
+
+			trips {
+				trip-point0 {
+					temperature = <125000>;
+					hysteresis = <1000>;
+					type = "passive";
+				};
+			};
+		};
+	};
+
 	vibrator {
 		compatible = "gpio-vibrator";
 		enable-gpios = <&tlmm 57 GPIO_ACTIVE_HIGH>;
@@ -379,6 +437,72 @@ &dispcc {
 	status = "disabled";
 };
 
+&pm6150_adc {
+	channel@4c {
+		reg = <ADC5_XO_THERM_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "xo_therm";
+	};
+
+	channel@4d {
+		reg = <ADC5_AMUX_THM1_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "chg_skin_therm";
+	};
+
+	channel@4f {
+		reg = <ADC5_AMUX_THM3_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "conn_therm";
+	};
+
+	channel@53 {
+		reg = <ADC5_GPIO2_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time = <200>;
+		qcom,pre-scaling = <1 1>;
+		label = "sdm_skin_therm";
+	};
+};
+
+&pm6150_adc_tm {
+	status = "okay";
+
+	xo-therm@0 {
+		reg = <0>;
+		io-channels = <&pm6150_adc ADC5_XO_THERM_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	chg-skin-therm@1 {
+		reg = <1>;
+		io-channels = <&pm6150_adc ADC5_AMUX_THM1_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	conn-therm@2 {
+		reg = <2>;
+		io-channels = <&pm6150_adc ADC5_AMUX_THM3_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+
+	sdm-skin-therm@3 {
+		reg = <3>;
+		io-channels = <&pm6150_adc ADC5_GPIO2_100K_PU>;
+		qcom,ratiometric;
+		qcom,hw-settle-time-us = <200>;
+	};
+};
+
 &pm6150l_gpios {
 	key_vol_up_default: key-vol-up-default-state {
 		pins = "gpio8";

---
base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
change-id: 20261204-sm7125-samsung-thermistors-3548e6b83e0a

Best regards,
--  
Erikas Bitovtas <erikas99876@gmail.com>

