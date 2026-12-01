Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155833;
	b=hlxg+TCW3M2eGDqc0hCeUCRnTX+QYCbSDXmeG5X7iskcLHHh0Sr9d36pzNjelWpmW/M9
	 j4HMr73BFPiedLam4d5vfNvNgPF8CRo2CoX1OhEUCJAze5KwFWOHMcfaf4NQZKQff2nut
	 cWIwgJiwUSYC0Yn4zlcLn/qpiCKyc3CG4X7ke428JxcFYbvQZx3m7nS+aQlyeorWNnK3F
	 P1KRTPww6/fV0DoLQXMGTqr1wMXTYLcfHJrCkDhHT+75CalSZ0foxYOjurUu1pUVBx4aE
	 YfTtqzhEnscZdIw9S/246K9HzrEHocYVIiwbIKle9ACkihHPHqa4uDSCfzcCXnTQNeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=COg8Xo6GNeFtOD20I+PiuO2oMB07PuQ5m8kKC49qnDg=;
	b=NQ6aebmv2nfdeSjq5GRMCiiH0j1+Fvv/S71ONVKDHNx1vvDb5j2+Z9Eo1P8C/mFw0rdM
	 qMSlZS2kT9/KSwO7fSfTykdj2LoSjZkLPCPH3wAv71AAV2RKwp0kVwTRP6LHcXFLy4V7B
	 u9jvILhcODn0anguex3R5xu/KJYEi7kDHykPuzemUAFDyJjxhxKXtDd1z+Qk5vaA2N10z
	 kh+0qGKeYBkDZS15kIypDQs95H010wTVeeufRUcdjD9SjydW64zsOr5I3B5NeHFsmLXLf
	 l+ulURvSvetTnPyURWsFTDrRRsxQvtnRAFiK7jjJic8PI93+4VgPzQ7qqWJYrhg3vWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1GQXiI4;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FF4606A69E
	for <phone-devel@vger.kernel.org>; Tue,  1 Dec 2026 20:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FF4606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e1GQXiI4
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c51d016c75dso751939766b.1
        for <phone-devel@vger.kernel.org>; Tue, 01 Dec 2026 12:10:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155832; x=1796760632; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=COg8Xo6GNeFtOD20I+PiuO2oMB07PuQ5m8kKC49qnDg=;
        b=e1GQXiI4JsH0pG8yXAAXQsQRc78POgH4p052xmzEdmWeXQQWhoFD5bZVJEobjl6LHK
         FhQSsI875Exv/R7lCJDPpYJON/w1m+dd6MXl/5qC4rNjmGDR9LfoBILubGTJvibE9ccb
         FpQHPuCiSp6zwltFsEHAxhnQIkTLaPg3gJozkV68tEYcG9q4Zdkczw7eZRd1VJoQlQjI
         QNjkgZyehdjMFbN6mmJkPNN+YwhhpA2381GDXYxjekuWselbOGJA25BKqt8JfTNlgO+p
         5trJGwVM79vZBNJCA34tTqXYxQ0MP8w20O7C9m4jmxPDemNyQpnjl47OAF8c0yA39//z
         jjPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155832; x=1796760632;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=COg8Xo6GNeFtOD20I+PiuO2oMB07PuQ5m8kKC49qnDg=;
        b=oceD8VHUeo7x37w7DySCYQArGtRzu3nC/Vf/eUQvRSsQEMRR8I6JnPwb9A1xibxcSo
         0pjkaNKKr3fO+1o6dFLRI3MR2wLjoCP5SbnU6U2X6vswWzDiar53VhrMl3xlt0qcqxp/
         cvIuImF0+fPKOLpYCpBNAjITB8Y1ry+x0tg9o8BoK3jj6ZdkOQEvDyAkNd7V+eGmi5Sj
         rrMNfAuIta/vv4OsC2xICznsZBSjhuUa02Qemvns81GAs8ajX78TSknBpQRauzqO0YMJ
         12ymO2RK0QqhAlGxp76SzFvwdw4bsZ4nVg2IxNlVybJ5TVXfDE5aQM0Vd3Lb0HncoW6t
         FdGg==
X-Forwarded-Encrypted: i=1; AL+hErGlk0TLAZX+iTmGv8hCW9+UPm2gr+50h09wENagwWleUHcgiFc0uzfTJyqsevvwZ0155FXc6hxTdoLbLg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/EmpdLesOonMW/2sOyTQ0xS0iuUbM3fmlMmb/SsDPlVs0SMmv/
	n6ztFrbtHwLW6rmRD8cNHfWNWnSoLYwUwxhxEPjwsADmoVNjGsywn/X8
X-Gm-Gg: AZFdTZeCu1Y3QK0gZijQ7TQOoNJQVd5tio47Eo+wxdnaDvHPofP5s1bczaDv2jGMfbZ
	ajbUxF9T6gItH7XBsfBw0hsT9GjGLcW8fMyXVSGIaQiWlctI8bZ7qo8p94PunNW0xZpfDEzr9Am
	ChC7mV8+ox/jp8g4c1Teg6Urh4CUfkKCJv2+nMA7B4cak0cJoaqjCNS7pIFtMy4xqFfjFgKMYLE
	t+mlC2g6r97hnyttDuJ3gD9gLas/gdlijVAuav//Y4WVfOixadm/cGyvs0GGk7WVw8G3z9K9MBm
	hILNA++VkV1oGJveEo0D6qA3sr/Pzd7QBXiDqACOPMb8S9HwufGOsxxc4a5nxlRJuVD84VDcj4b
	uv/7g8/+LAJ1izeT2cDbcvkv0JTRQ5nF1r2VQEn15+wH4Hh+k9R7Yxt4MPseqfbF2WcJY3raM+Q
	buwELIj09QSqd12RUFizqivLGHTMd8QtzQH50VHmb2QuuKKq/YfAe5+Qf7ogsiySX5hRtCz7n8+
	5Jqsaqqa6up2dSVDr1il1z73I0yDPX9DQsJ5HgybyaUHdQtFM8oBxXVIuQ/LifKPZQ+lm5KFFR/
	1X/x1drP9bI3bvnduYdMwR50BPXDI0035qIX2RMn7nUEx/3wNLKs2qujv+Dmduoqtg==
X-Received: by 2002:a17:906:9542:b0:c46:a607:6922 with SMTP id a640c23a62f3a-c513a99e9e0mr2466601366b.25.1796155831648;
        Tue, 01 Dec 2026 12:10:31 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:31 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 01 Dec 2026 23:10:09 +0300
Subject: [PATCH v4 6/6] arm64: dts: mediatek: Add Xiaomi Poco X4 GT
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
Message-Id: <20261201-initial-mt6895-v4-6-a7079f1d94db@gmail.com>
References: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
In-Reply-To: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-serial@vger.kernel.org, phone-devel@vger.kernel.org
X-Mailer: b4 0.15.2

Add a device tree for the Xiaomi xaga board, which is sold as Xiaomi
Poco X4 GT, Redmi Note 11T Pro/Pro+ and Redmi K50i. It enables a serial
console on UART0 and the volume down key on the SoC keypad. The power
and volume up keys are connected to the MT6363 PMIC, which isn't
supported yet.

The DT only describes the memory that Linux itself uses, which is the
ramoops region. The bootloader updates the /memory node and adds the
firmware carveouts to /reserved-memory, so their addresses are not
hardcoded here. This DT must not be booted with a bootloader that does
not do this, as Linux would then use memory owned by the firmware.

The ramoops zone sizes place the console zone at the offset where the
bootloader expects to find it.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 arch/arm64/boot/dts/mediatek/Makefile              |  1 +
 .../arm64/boot/dts/mediatek/mt6895-xiaomi-xaga.dts | 87 ++++++++++++++++++++++
 2 files changed, 88 insertions(+)

diff --git a/arch/arm64/boot/dts/mediatek/Makefile b/arch/arm64/boot/dts/mediatek/Makefile
index a86fb313b1a9..d73489149ab5 100644
--- a/arch/arm64/boot/dts/mediatek/Makefile
+++ b/arch/arm64/boot/dts/mediatek/Makefile
@@ -6,6 +6,7 @@ dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-sony-xperia-m5.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6797-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6797-x20-dev.dtb
+dtb-$(CONFIG_ARCH_MEDIATEK) += mt6895-xiaomi-xaga.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7622-rfb1.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7622-bananapi-bpi-r64.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7981b-cudy-wr3000-v1.dtb
diff --git a/arch/arm64/boot/dts/mediatek/mt6895-xiaomi-xaga.dts b/arch/arm64/boot/dts/mediatek/mt6895-xiaomi-xaga.dts
new file mode 100644
index 000000000000..66f101a81535
--- /dev/null
+++ b/arch/arm64/boot/dts/mediatek/mt6895-xiaomi-xaga.dts
@@ -0,0 +1,87 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/*
+ * Copyright (C) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+
+/dts-v1/;
+#include <dt-bindings/input/input.h>
+
+#include "mt6895.dtsi"
+
+/ {
+	model = "Xiaomi Poco X4 GT";
+	compatible = "xiaomi,xaga", "mediatek,mt6895";
+	chassis-type = "handset";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:921600n8";
+	};
+
+	memory@40000000 {
+		device_type = "memory";
+		/* The size will be filled in by the bootloader */
+		reg = <0x0 0x40000000 0 0>;
+	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <2>;
+
+		/* The firmware carveouts are added by the bootloader. */
+
+		ramoops@48090000 {
+			compatible = "ramoops";
+			reg = <0 0x48090000 0 0xe0000>;
+			no-map;
+			console-size = <0x40000>;
+			ftrace-size = <0x10000>;
+			pmsg-size = <0x10000>;
+			record-size = <0x10000>;
+		};
+	};
+};
+
+&keypad {
+	debounce-delay-ms = <32>;
+	pinctrl-0 = <&keypad_pins>;
+	pinctrl-names = "default";
+	keypad,num-columns = <1>;
+	keypad,num-rows = <1>;
+	linux,keymap = <MATRIX_KEY(0, 0, KEY_VOLUMEDOWN)>;
+
+	status = "okay";
+};
+
+&pio {
+	keypad_pins: keypad-pins {
+		pins-col {
+			pinmux = <PINMUX_GPIO107__FUNC_KPCOL0>;
+			bias-pull-up = <MTK_PUPD_SET_R1R0_01>;
+			input-enable;
+		};
+	};
+
+	uart0_pins: uart0-pins {
+		pins-rx {
+			pinmux = <PINMUX_GPIO88__FUNC_URXD0>;
+			bias-pull-up;
+			input-enable;
+		};
+
+		pins-tx {
+			pinmux = <PINMUX_GPIO89__FUNC_UTXD0>;
+		};
+	};
+};
+
+&uart0 {
+	pinctrl-0 = <&uart0_pins>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};

-- 
2.56.0

