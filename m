Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269252;
	b=Frg07bakDZmMOKxJR7whEJ0C+oGY6+3DjwWb/jsvUos+zx2Jtt2dQm91iritXlJFuXOs
	 KWlRoRGyjbJXR+PAgH5h9tllGvgTpFPIKU7yj0aRn8+TGxU2C+bY189gh2azjWhab+S77
	 Q49WdQ10LyhLltojfxmyeJfOUuJlD4glQP2/OpV4YJXhjvhaB2xulhKjDnGE7u15VjHUe
	 VED+p1TWChYNSV11y6/LNgnx2aKCNvP+uXPJpyvA08K/xRQ0rn3icBr1DIytH2TAjMTHb
	 tZNGnCeHdcMscUdWEXrGDQ7BFq/++/tPfEq5OBmc7cqJTMwWsEa6o0F0fD5Neng9dZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FtfbRjV1GdGcX1WKtGOlcWvCNWl1O04qLMhGEisw8aw=;
	b=daZXPa7eCTFwui8GQ0pJZLLf32/m6SPUDLb/KLwh8GbnFBTmk/i2beIxOrvlKa6/LRai
	 HdLqQy8BDpFab7MLW1iBetqsETuVPC338Y19fJWYZqHH3P/H5Kaf6yqr2waUc7cYGOsEt
	 Sh+HZmqowZcL2Nb5xWHzFBldVuO4Wvyd8Axq+ATcTSxSsA0sehrrf+eHQRPnkBJ7J1Ke7
	 5kYc4kZ7Pl8WR9CJZ1yI0Vo2FMOs6K6++XoC6uNLVGgPmq34rJSris7orwgbjr9WQ+BUp
	 iflaaoRu65qPoCNHqRrDT4mT/LrAy2Fk1Mnq+5TTe0E9vEHJe0g2ulEGY2k9JVgobPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V64t0n+Y;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8D3606A331
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 17:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E8D3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V64t0n+Y
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c52640e8b95so670619166b.1
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 09:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269251; x=1797874051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FtfbRjV1GdGcX1WKtGOlcWvCNWl1O04qLMhGEisw8aw=;
        b=V64t0n+YDRMFmxzK1BVkN19lW5rhY96o801H/vXV7BgIWR4LKEeuF9fr9VCv2IeeRf
         O0JBpjkXTDdskZFiDqruWsSoqPM8w+WAuPWOw3DVMi+A22GoWXvfYmU5JEqojFXYd4eQ
         pRSp1L/7uXV+q/IAFXs9mjak2x4hQwFbmE5q8ei+Ykm3SAICAhfyLsrloUaVRI2CSq+A
         nricEjRUcHuNMTtIENOKmM2EgxQzwXWbcRG418Ld+wbT4PLypbrejxrw02McDJNv6Rpi
         jYoj88iOpZVvDGDbl9kioXXDuRdM6/LGDr0ktyIBoR6EX8BeOC5DPY0jvOXVbgL2c/a+
         PFjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269251; x=1797874051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FtfbRjV1GdGcX1WKtGOlcWvCNWl1O04qLMhGEisw8aw=;
        b=kAcma9IQVUK0PLMT7o8z6C+Sy+xHHXa3xZlhCmf5x+sI6y5E1fNf1FuJDhnpp74tGe
         h/pLNHjbpLBI3ApnxK5f9HsyeVswudbvQteGJ+dPq0vlQsdeMYaeH2Et3D2S1A+E2gCN
         VY2TO0Kk0SntsHB+avc7E8wV3j/EofwGKPV8tBxjg+MQmWvrtj/r+tzeIcVjXZG9a0dE
         cQvJUopxT6EuyNknuDDUgcnrapmAELLwwtbhbXx7lRF7jSp9q6nYw5QDwl0d+yEcJyKP
         R8WQP9NLp0wm7Y7FmyUsKcSHZSOMl5hfyRuVLeVtYS1OtN8fsGHEvd/zF42oesDe2hMI
         w/NQ==
X-Forwarded-Encrypted: i=1; AL+hErF1Y07iUBBzoHWFqtZG5OtpRFbboAciP0QjjsPNJqyJ6Djt2k9OZjRxz87AORJ8dop0vKpFzhZnLOHU+g==@vger.kernel.org
X-Gm-Message-State: AB4q+uF96SYazn2Z9wNdVY5rA7LkwC/9sf1AL5eCF0vKBWWOup351ndh
	VK01qFOORiqReHCd/oaZ26wHRKaT9l9og+W/Swcx1fUL6ICGbSSHufDW
X-Gm-Gg: AZFdTZety21qVM3wAtuCAXnA2wNKulDP3IhUTqS8GEJcmZpsYOJsiUpxztGh21GeAJD
	zb2tWS9TmS6H54Bex9+0dAcyMAF0KOY1nI/iF79LIgTVuQu0NOnY+d/LPx4Vf6jINlrsxWhpBzl
	YuXI9/y5wZxGhmn+t8P9vg7CEVykM1QLAVy1Mj3Qj89recYOBFTYqPFFIxSrWr6+lFI3EIYLJ/d
	cpoYdQQDCeEyJ+r/7VDwegoGYhxRuiAm04OdEfcgpLVMItWHL7mRmTx5GCok8ulHBKt70r7Un//
	KS3775mne3CzhG0oYQ9sYcRs5sBaiHMZcLyrOLNKJdHNxAYdcfVWl+OG51U/aDLN1FFUb/Yx/yy
	VBBiiAlY3DDxvoM56LMc0h0uKOw6UQh7YEf1dj9kly/pQiLJGgNRJ/cpfklQvCNwU0wcODZnj6y
	2WnXDQmKvti99ctkICMwA5qM9xdG7WdnEaOfvhZVnTS1kysLcMtmMuT16iiSeOl5YDbY6IRQbwl
	lxkhVMmYZWs6DXcH2mvv33MUHCH3Mh/jWNFv3qCQYN4pR8vH+yTK3GNk4DfiGZg8AQQZZSdnPtl
	Ww4mtXdke5Wdp7KWVMmGSf+XksKOveJJM24EobDUymH4++RipCySleKuCjxWbXds9+xCLR5+2Pk
	2MPMBPk1gSdSa1fzjZ7FbJMaOSYNZ1a1oIepfG5Seqwir/zVemONNqhkPiKSP7tbJe1YYaZs=
X-Received: by 2002:a17:907:d25:b0:c55:4409:71b8 with SMTP id a640c23a62f3a-c55f397df86mr448733266b.20.1797269250665;
        Mon, 14 Dec 2026 09:27:30 -0800 (PST)
Received: from workstation.home (44-134-210-87.ftth.glasoperator.nl. [87.210.134.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f96d8sm206798766b.66.2026.12.14.09.27.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:27:30 -0800 (PST)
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
Subject: [PATCH 4/4] arm64: dts: qcom: sm7325-xiaomi-taoyao: Add CSOT and Tianma DT variants
Date: Mon, 14 Dec 2026 18:27:23 +0100
Message-ID: <20261214172723.674944-5-zstaseg@gmail.com>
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

The Xiaomi 12 Lite 5G ships with one of two display panels, made by CSOT
or Tianma. CSOT units use a Goodix touchscreen, while Tianma units use a
FocalTech one.

Prepare for full display support by moving the common parts into
sm7325-xiaomi-taoyao-common.dtsi and adding one DTS per panel, as is
done for the Motorola Edge 30 (dubai). The Goodix touchscreen moves to
the CSOT variant; the Tianma touchscreen will be described later.

This replaces sm7325-xiaomi-taoyao.dtb with
sm7325-xiaomi-taoyao-csot.dtb and sm7325-xiaomi-taoyao-tianma.dtb.

Signed-off-by: Stanislav Zaikin <zstaseg@gmail.com>
---
 arch/arm64/boot/dts/qcom/Makefile             |  3 +-
 ...o.dts => sm7325-xiaomi-taoyao-common.dtsi} | 28 --------------
 .../dts/qcom/sm7325-xiaomi-taoyao-csot.dts    | 37 +++++++++++++++++++
 .../dts/qcom/sm7325-xiaomi-taoyao-tianma.dts  | 13 +++++++
 4 files changed, 52 insertions(+), 29 deletions(-)
 rename arch/arm64/boot/dts/qcom/{sm7325-xiaomi-taoyao.dts => sm7325-xiaomi-taoyao-common.dtsi} (97%)
 create mode 100644 arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-csot.dts
 create mode 100644 arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-tianma.dts

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615e..029da59f3c70 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -463,7 +463,8 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-motorola-dubai-csot.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-motorola-dubai-tianma.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-nothing-spacewar.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-xiaomi-lisa.dtb
-dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-xiaomi-taoyao.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-xiaomi-taoyao-csot.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-xiaomi-taoyao-tianma.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-hdk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-microsoft-surface-duo.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-mtp.dtb
diff --git a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-common.dtsi
similarity index 97%
rename from arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
rename to arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-common.dtsi
index 62282e4f28ff..18ec2266d45a 100644
--- a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
+++ b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-common.dtsi
@@ -3,8 +3,6 @@
  * Copyright (c) 2025, Stanislav Zaikin <zstaseg@gmail.com>
  */
 
-/dts-v1/;
-
 /* PM7250B is configured to use SID8/9 */
 #define PM7250B_SID 8
 #define PM7250B_SID1 9
@@ -31,8 +29,6 @@
 /delete-node/ &rmtfs_mem;
 
 / {
-	model = "Xiaomi 12 Lite 5G";
-	compatible = "xiaomi,taoyao", "qcom,sm7325";
 	chassis-type = "handset";
 
 	aliases {
@@ -952,30 +948,6 @@ &remoteproc_wpss {
 	status = "okay";
 };
 
-&spi13 {
-	status = "okay";
-
-	touchscreen@0 {
-		compatible = "goodix,gt9916";
-		reg = <0>;
-
-		interrupts-extended = <&tlmm 81 IRQ_TYPE_LEVEL_LOW>;
-
-		reset-gpios = <&tlmm 105 GPIO_ACTIVE_LOW>;
-
-		avdd-supply = <&vreg_l7c_3p0>;
-		vddio-supply = <&vreg_l2c_1p8>;
-
-		spi-max-frequency = <5000000>;
-
-		touchscreen-size-x = <10800>;
-		touchscreen-size-y = <24000>;
-
-		pinctrl-0 = <&ts_irq>, <&ts_reset>;
-		pinctrl-names = "default";
-	};
-};
-
 &spi15 {
 	status = "okay";
 
diff --git a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-csot.dts b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-csot.dts
new file mode 100644
index 000000000000..cf9645cc3def
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-csot.dts
@@ -0,0 +1,37 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
+/*
+ * Copyright (c) 2025, Stanislav Zaikin <zstaseg@gmail.com>
+ */
+
+/dts-v1/;
+
+#include "sm7325-xiaomi-taoyao-common.dtsi"
+
+/ {
+	model = "Xiaomi 12 Lite 5G (CSOT)";
+	compatible = "xiaomi,taoyao", "qcom,sm7325";
+};
+
+&spi13 {
+	status = "okay";
+
+	touchscreen@0 {
+		compatible = "goodix,gt9916";
+		reg = <0>;
+
+		interrupts-extended = <&tlmm 81 IRQ_TYPE_LEVEL_LOW>;
+
+		reset-gpios = <&tlmm 105 GPIO_ACTIVE_LOW>;
+
+		avdd-supply = <&vreg_l7c_3p0>;
+		vddio-supply = <&vreg_l2c_1p8>;
+
+		spi-max-frequency = <5000000>;
+
+		touchscreen-size-x = <10800>;
+		touchscreen-size-y = <24000>;
+
+		pinctrl-0 = <&ts_irq>, <&ts_reset>;
+		pinctrl-names = "default";
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-tianma.dts b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-tianma.dts
new file mode 100644
index 000000000000..c3be1a2822e7
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-tianma.dts
@@ -0,0 +1,13 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
+/*
+ * Copyright (c) 2025, Stanislav Zaikin <zstaseg@gmail.com>
+ */
+
+/dts-v1/;
+
+#include "sm7325-xiaomi-taoyao-common.dtsi"
+
+/ {
+	model = "Xiaomi 12 Lite 5G (Tianma)";
+	compatible = "xiaomi,taoyao", "qcom,sm7325";
+};
-- 
2.55.0

