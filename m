Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234213;
	b=uVh9tFIjXLKMBXNZHqoBMa2kSt5u1RK0RDiT6unER2IqYKCUrxCaPl06d99vEKZmTYAe
	 Ug8mmuiiorwfM3GjOTGkmk+MOfs7SLxwCE+thSUXECzuvMEOEDcKQUfXDdlP+EWirTgg+
	 07S/J5ahYmRaO62CNTwKhofEZzkFkGZL9H9axRlYsYuacWXEVrBk2f+lmQo8YIF3ZaEro
	 mHMWAgUsWtfJl5npMxKh0V1rDB8nUr27Ygs+goVk4hDjOYx/sEr9Ie3mb9t6j2lt8xFMc
	 vErA7v9mE5QqayDVN2toGltFsQIXPCZd1yvR0hMOASWt+VXB7qklBkn5l6osiyhTEpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=a+9NtUzcNgz5bP4rewu+U4U8S19Yz2gff/r7Jv4EpOA=;
	b=xYIzr8KGl+KfChcwS0rLRrrh8987qlB/2xD6ztxZ5Coch9VbzqLDpDpFQRXKDOIqczKs
	 pzWAUBA50zwowuOI6dlflAxauG6xDdLw13TXYTaAZapNpch7BUQFaL9GLKSmOlRRpRo8k
	 pRnGkbpWoir+vbY7GNxHKbrre1cfoFyYnrhc06ePS9s75z+03Znh7nZ55uBQfocjrqlfQ
	 ycjMz5OERYLYZA41AT6+snO8IDWLNP04CLfrXCDV0e/+yyRIICps+q3+moUboz1V5bcuS
	 uz6eWteqjDNBo1YuAMIHelqMvcCAVQ+62GoMYnT5YB5jCMezXA0G8SoI4Em0hp3HUmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MoSFQ6U1;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11649606A32C
	for <phone-devel@vger.kernel.org>; Wed,  2 Dec 2026 17:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11649606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MoSFQ6U1
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so2349461966b.2
        for <phone-devel@vger.kernel.org>; Wed, 02 Dec 2026 09:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234210; x=1796839010; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=a+9NtUzcNgz5bP4rewu+U4U8S19Yz2gff/r7Jv4EpOA=;
        b=MoSFQ6U1JtiT9m8qcl1sujwiBPfCHVRO4cJNlLCnpvfY3dw5c4PLtKfZ71x8bGgD6J
         YZJKFp0i1wDaMLvsgyTAme+ge7KgQDFnP1lT/i7jcLpEfpLBebl9g4H6UVMUGduQd4vL
         CtgtLpxg9VGj9/5g7WtpJCEGEevK0mvODjiPOj9VKkF/4gOJon7PGJcIqDRQAwPODf52
         y5lpudQ2KFN5a3oYVC0ih1h8cD++JqPad316zriT7iFzeboy28djuHVL1ZYYmt6Zsy8Y
         0DYm9kys2oPb/GTkqxKaELLz6nXSRWmAZFjxD9uY9jnKm8AV8tEKBL1oyvKrqD6EXkGc
         mhtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234210; x=1796839010;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=a+9NtUzcNgz5bP4rewu+U4U8S19Yz2gff/r7Jv4EpOA=;
        b=jl7KrNLeKYZHxChgrWp9qaNrGGvllefjXHkhmDbOGBorbDx3JItaTENXfsQTLK5xez
         41tB3AnV23WmunIgjnUIVTQ5YCVioGse5fngA6bDQwHCtJu++7YfkUtcYLQxNA/QsDvd
         0pdbDOCXzxhMVY1ZJAwQBmV/jnLMd6DlON4Tko79YI8wlR3FTiNiC4XjJaPzVNvM1UK+
         hbnnQJfQHlHRwZBlrL2QEGiqOj1v3670wLzdi6O0fkDJOZvBzPBfPmRGSV7F35jdvSd/
         hpJ9LbrrSaxv0VqXMSGkCuGwgq7KNRGDzcOFnvI1ScVa5ER9ELQKFRG1gilGgM1wcgRD
         Roxw==
X-Forwarded-Encrypted: i=1; AL+hErGi4qrjLomarkfxF8l0k5/f/H57ZXjbdvoMf5oGDpSnqaXipksj2AgRmrYrOnaKLpMUgpW4LVkkABhiTw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+kwOV69fvlcWrQjpi1hnEPsk///ZcLMBDc9qf4Aq378XnQGIK1
	cp07TqMg0Es9/XmM/4IDmlO95jK326HbDCexOJYgeVM+HpzXRHyNcxpq
X-Gm-Gg: AZFdTZcwHUKYOMTTezW4ZcD0IgpVmQAqljrHu0SS7khQ0V6lGLVu+sKSeSex4XIJ3aA
	/dChnC3j/VgTCTpDEGiite/xZeoVXpdzUhvopTpBzbLujRYc2mBGJPcoM34KxCW7fJKTBkMaJeZ
	tswMkH1q9GTUdTdVajpHsojW8SzvIBsGgcH/1RjEnZ/ZN8hWWvFnhJcTaZTJNX08J7dCYH3suZ9
	qZjq8nOYTRcR/cecFDE4/T/uCMR/gCOh7NNISFsaVWXPJqXWAzzDzRcCjvSAlerVfj3vUAVYjRw
	1agNbSEez4/CxqrXQ1GvbLiWaj2lC7Rj3bMQuYRtuK/IlfVgFCnxikmGuuIKZCeGg2PJiszHlE4
	6kBuH/IXDrg5GYI3O5OhCni/QRTn/k0belXMvJ5XGg8asKZk0MBnfRQphGZKDsbU1kwqAVL3Oz2
	fYGUpOKzeIrB+IYYtJ04mpClslWsKRLTU/l1yhjI5weeiV6TePH45aoR2NNjH6lgjS5FOM4UshA
	YxMIjQlv6XTyCwCIap8S+33Kz/SO1kRiaInWwWY95gF2f1SVmePJOWBoqKNpScFnftrLW1qM9rs
	ZTBeNCKxDfYvju9wEiCK7RUmlETkF+hKLbY0RfjeyuBm
X-Received: by 2002:a17:906:694f:b0:c50:ff1c:22be with SMTP id a640c23a62f3a-c513aace676mr2532567766b.16.1796234210430;
        Wed, 02 Dec 2026 09:56:50 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea6e29sm1349184966b.43.2026.12.02.09.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:56:50 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Wed, 02 Dec 2026 19:56:15 +0200
Subject: [PATCH v2] arm64: dts: qcom: sm7125-samsung: add fuel gauge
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
Message-Id: <20261202-sm7125-samsung-fuelgauge-v2-1-4a8f2977d50f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WPzWrDMBCEX8XonC1ahci1T3mPkoMirRWFyE71Y
 1KC371rJ9BTLwsDM/PtPEWmFCiLvnmKRHPIYRpZqF0j7MWMniA41kJJpREVQo4tqgNkE3MdPQy
 Vbt5U9plDa7WRtkNtBcfviYbw2Kq/Ti+d6/lKtqx9b0ei78rM8rL9IfmDDYgMtC1+SvD3AC4aM
 G3b6b3rCK3tZ1x7ziYT2CnGUPpmpEeBLcxHrOBLyGVKP9tEDqyc95r9/2tmBARy1tEgpdE0HH0
 04fbBGHFaluUXzUN6zzkBAAA=
X-Change-ID: 20261121-sm7125-samsung-fuelgauge-a57c6a0c916c
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>
X-Mailer: b4 0.15.2

Samsung Galaxy A52 and A72 use Silicon Mitus SM5714 interface PMIC,
which includes a fuel gauge as one of its features. Enable GPI DMA and
I2C controllers, add battery bindings and enable the interface PMIC fuel
gauge.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
Samsung Galaxy A52 and A72 use Silicon Mitus SM5714 interface PMIC which
includes a fuel gauge to measure battery state of charge. Add device
tree bindings for their lithium-ion 4,500 and 5,000 mAh batteries
respectfully, enable GPI DMA and I2C controllers and enable the SM5714
fuel gauge.

Tested on Samsung Galaxy A72. The driver reports the same SoC and energy
as on Android.

This patch depends on a currently unmerged series for SC7180 GPI DMA:
https://lore.kernel.org/all/20261112-sc7180-gpi-dma-v1-0-2a8eceb49563@gmail.com/
---
Changes in v2:
- Included additional properties for batteries. The values were taken
  from vendor code (https://github.com/LineageOS/android_kernel_samsung_sm7125/blob/lineage-24.0/arch/arm64/boot/dts/samsung/drivers/)
  as follows:
  - battery,low_temp_topoff -> trickle-charge-current-microamp
  - fuelgauge,sw_v_empty_voltage -> voltage-min-design-microvolt
  - battery,full_condition_vcell -> voltage-max-design-microvolt
  - battery,recharge_condition_vcell -> re-charge-voltage-microvolt
  - battery,max_charging_current -> constant-charge-current-max-microamp
- Link to v1: https://patch.msgid.link/20261123-sm7125-samsung-fuelgauge-v1-1-edcdef00a6ef@gmail.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
---
 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   |  6 ++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   |  6 ++++
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi | 41 ++++++++++++++++++++++
 3 files changed, 53 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
index ecba5be8164e..33ce9e454017 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
@@ -15,6 +15,12 @@ / {
 	qcom,board-id = <0x22 0x6>;
 };
 
+&battery {
+	charge-full-design-microamp-hours = <4500000>;
+	trickle-charge-current-microamp = <225000>;
+	constant-charge-current-max-microamp = <2800000>;
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf4f00000 0x0 0x202000>;
 };
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
index f18d03de1585..fef0db054e1f 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
@@ -15,6 +15,12 @@ / {
 	qcom,board-id = <0x22 0x5>;
 };
 
+&battery {
+	charge-full-design-microamp-hours = <5000000>;
+	trickle-charge-current-microamp = <250000>;
+	constant-charge-current-max-microamp = <2700000>;
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf3700000 0x0 0x202000>;
 };
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
index 59ef4921f31e..a90e3b3184cd 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
@@ -22,6 +22,14 @@ / {
 
 	qcom,msm-id = <QCOM_ID_SM7125 0x0>;
 
+	battery: battery {
+		compatible = "simple-battery";
+		device-chemistry = "lithium-ion";
+		voltage-min-design-microvolt = <3200000>;
+		voltage-max-design-microvolt = <4330000>;
+		re-charge-voltage-microvolt = <4310000>;
+	};
+
 	chosen {
 		#address-cells = <2>;
 		#size-cells = <2>;
@@ -379,6 +387,25 @@ &dispcc {
 	status = "disabled";
 };
 
+&gpi_dma0 {
+	status = "okay";
+};
+
+&gpi_dma1 {
+	status = "okay";
+};
+
+&i2c4 {
+	status = "okay";
+
+	fuel-gauge@71 {
+		compatible = "siliconmitus,sm5714-fuel-gauge";
+		reg = <0x71>;
+
+		monitored-battery = <&battery>;
+	};
+};
+
 &pm6150l_gpios {
 	key_vol_up_default: key-vol-up-default-state {
 		pins = "gpio8";
@@ -421,6 +448,20 @@ &qfprom {
 	vcc-supply = <&vreg_l11a_1p8>;
 };
 
+/* External pull-up */
+&qup_i2c4_default {
+	drive-strength = <2>;
+	bias-disable;
+};
+
+&qupv3_id_0 {
+	status = "okay";
+};
+
+&qupv3_id_1 {
+	status = "okay";
+};
+
 &sdhc_2 {
 	vmmc-supply = <&vreg_l9c_2p95>;
 	vqmmc-supply = <&vreg_l6c_3p0>;

---
base-commit: 368dbf53b0d21903f0b6d13a223c0a40ac7c2da8
change-id: 20261121-sm7125-samsung-fuelgauge-a57c6a0c916c
prerequisite-change-id: 20261111-sc7180-gpi-dma-a77963d9e1cc:v1
prerequisite-patch-id: 70dc64e33232cae6744eeb11e8f53e099eb49c1f
prerequisite-patch-id: 1ba00e1d0ffd80fa49f64e8b627ab07ce9478e74

Best regards,
--  
Erikas Bitovtas <erikas99876@gmail.com>

