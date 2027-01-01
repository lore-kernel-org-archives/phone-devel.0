Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798772914;
	b=sKUs77OY84BttpsKjqFx8GNSP0v40CGJ/T+Bh9K5Yo9Gbyc5Vf+6WqVtONiAtKMnNH/s
	 VfRm4rkn1ipBhCmBAoJhESsWpVrfvWNLpmwR316mPjcWRsAXt1tk9FutqIhP5ac5zpBoF
	 wKfAp3NXo1EbJbB6a764406O/+KVpg/yPkdT+c+E7yPDLqkH7SwGKIeiqsYaUAxt3MkST
	 uBrt3bOPJ/o0+/a4ORiuaK01IZUSriZM4DZQRXs9bquSVObb48q4TBDfNZUkWVqu9nFX1
	 yY4Ifb/hZ8rijk7fzzCgFCpeuyvt0D+FpYD9qp/X2UQh8ikv5Lxz6dAcqCC/EyjQYew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798772914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
	b=BTdqEswq1NmWYfXpyqeBsGnB4X0jOFPHZwkdD/fkxB2rS+AYXE338P0zLZRnM9qIiVmD
	 njt8oQBs1DHVDOfx45d3WQGnm8twa1bFIGOr4VGos36U+su81Mq6m/Tt9ftsNoRsf//oR
	 LjNnMfLy7ibyhfEZGgM9X0afDaJruapBvg4PfQcAFO0PECiPSMJxDbo7ms1I23RLJ7xEj
	 Q2dVT2j2jcrIoriL69huw5s1t9GK4UVJL8wDreOyaB/kIAIOVp9x+7HoudAjSfEIZe0H8
	 lOALSR7fvZHSIZ9979yDUSURI9h6kXf2EEJCfNsT2OOQAgWZwJgGDYOwNrpbDG2cVyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jRtkm2Tr;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16EE9606A683
	for <phone-devel@vger.kernel.org>; Fri,  1 Jan 2027 03:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16EE9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jRtkm2Tr
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6e37784cd88so624247a12.1
        for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 19:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798772912; x=1799377712; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
        b=jRtkm2Tr3F3nrhxFYsfcmK+FMy36Es+Tcp1yY8k7bo3UdRIHDWkbBrkorYnW+9p7Ww
         t0yG7T2hs7PUJL8ay2Ya6YSRnfzs9wR2olONTUB267GGOQlk7fCmULO7vnEVesxOpot3
         d6UxDGBHhp+7Y6WQ4x0i5dMISODK7W1bN7nPiWtckTkNNvIyrAptaphsBKEmaXrBmXYj
         pn0cOYSUPCkEm3idZEozxX/YhaLRqnUWDnMbn04UWpxjgsf9aNUAw0Yjuw3e1oxib6Lg
         WthDGDPZFDHm9+wGvM1l9HLliyJirGAxyj3nU2EgdgkbWepqIF29r8QtUDdDfelkMo1e
         413g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798772912; x=1799377712;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XTWE59WOK2ivFhWvtOi3AAvITxQqexYJAQ43z57UXP4=;
        b=ZL6c0QBvPISRTgU8O2Ez7is5Qwp7xTkMSlGX6rS2JDkNQkplSMXejKlRJ5AI/JiX5l
         50ocKkSVUBieDWjCtPzbuuc15pyqAL27UEZFqFrflO42cec2WqCO+8BobtZYeGq4j1vq
         5J9/R7+nnuocxMDP2u/gwzUs6xgToS9tm9BT0SFxMy+ezZ2RR4+YwSJ+K67m+haXsI4R
         DM8gAdbUO/oEgCoi4RHmPYEWmkxCo/ywSzyy4XFrpPY1Sg+p6WCfwU+S3Ob6ZZV2mrpu
         9aGuokNMe4BE4hYYzDf5YrV9Wa3I24EJQjQp9R9kqxj05f+2Etaz6xjDqk5sX27q5dPl
         Lxug==
X-Forwarded-Encrypted: i=1; AL+hErHyHS1DhWXFYjIn78ZrN86qIMAHgyWGQxFSrgrB7lPbFvrVYeWoUY9XxOOrarnpcE9mNnbtk7Gxs+eD+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQRG6Kb4CeRBMxpsXEkoa1yBiRM9DcblnHWtrKiUlbh9kNi3Sj
	Hk7Z1gTqjqXWsMb6i/eVc66TmjOejct5RhqX6dvfB7MhXmCVAht+zsSX
X-Gm-Gg: AZFdTZeVJe1VjvjXdjdBxNL48jlcfIX4ZLR3Ir9nvdiebp8ysrz8PbrUNEtgWydDebg
	sMFzEjzjfKvy02d9NXYFA9pLIBdn8tVWPOa3V1pJ2gPmgeZytRzX6V/NrqnvgaDYILOZ1TclUPC
	UJvEYO50wR/7wFsCdo6C/Ikminy5irkqLTntbGhvZnwIbxP7dCCd4bNgp+cHeopcx3bWVe7uyz+
	UvMzdeXWKG87TpJwxbV5vWNUKV6B7sM12P/gaofZQ+usk7giVYpyRWiabC4FTRwD1W9TtfNAlm2
	vHAUk1S7uOYStq8EkQt3uAcLaidY4ML0AoKSmpd1QCNQRFV49+siKaERSn7M4iBJQ3nqfoOoo1E
	qG3Jb9elERPw9B7Hrn/8hyvIo9ya7+VlN2Ojy4YMAjkN51U1MxEZRWM9D96GIrWHGwUaqlzHkit
	PEYJ8//nEHJIIIjmEXbBN9eGdzI2irnL3QAn0KpmJR7g4heSnYD2KCq9tg2amLU2Re/vbncP+01
	mFlv/YqXiseYM1ZRm9lK/OtBPhOxTZmDmgvm+wsEVjhQTw/sw3w9U8dwSdSKKKycRQW4t0KOsGm
	wEp27/i5slnOvg+gBoO0uvyQ7IiVYlyEp6ZnnYfxA71BA7/wnFJjhP0=
X-Received: by 2002:a05:6402:42c2:b0:6d6:47d9:40fb with SMTP id 4fb4d7f45d1cf-6d647d9435amr12626420a12.38.1798772912447;
        Thu, 31 Dec 2026 19:08:32 -0800 (PST)
Received: from [127.0.1.1] ([195.155.170.199])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36e358512sm8866636a12.13.2026.12.31.19.08.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:08:30 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Fri, 01 Jan 2027 06:08:23 +0300
Subject: [PATCH v6 1/2] dt-bindings: iio: proximity: add Imagis ISG5320A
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
Message-Id: <20270101-isg5320a-v6-1-1b6733222110@gmail.com>
References: <20270101-isg5320a-v6-0-1b6733222110@gmail.com>
In-Reply-To: <20270101-isg5320a-v6-0-1b6733222110@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Joshua Crofts <crofts@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0

Add a binding for the Imagis ISG5320A capacitive SAR/grip proximity
sensor (I2C), as fitted on the Samsung Galaxy XCover5.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
---
v4:
- vdd-supply is now required; the chip does not work unpowered. On the
  XCover5 it is a PMIC LDO.
- Krzysztof's Reviewed-by on v3 is dropped because of this change.
- The example uses IRQ_TYPE_EDGE_FALLING: the chip pulls INT low on an
  event and releases it when IRQSRC is read, and the vendor kernel
  requests the interrupt as a falling edge.
- The example no longer sets wakeup-source. The property stays allowed
  as hardware description (the vendor kernel uses the INT line as a
  wake-up interrupt); the driver has no wakeup support yet.
- Drop the sentence about the phone from the description (Sashiko AI
  on v1).
---
 .../bindings/iio/proximity/imagis,isg5320a.yaml    | 54 ++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/proximity/imagis,isg5320a.yaml b/Documentation/devicetree/bindings/iio/proximity/imagis,isg5320a.yaml
new file mode 100644
index 00000000000..4671557ba58
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/proximity/imagis,isg5320a.yaml
@@ -0,0 +1,54 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/proximity/imagis,isg5320a.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Imagis ISG5320A SAR proximity (grip) sensor
+
+maintainers:
+  - Adil Hüsrev Tepe <tadilhusrev@gmail.com>
+
+description:
+  Imagis ISG5320A capacitive SAR/grip proximity sensor, connected over I2C.
+
+properties:
+  compatible:
+    const: imagis,isg5320a
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+    description: active-low data-ready / proximity interrupt
+
+  vdd-supply: true
+
+  wakeup-source: true
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - vdd-supply
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        proximity@28 {
+            compatible = "imagis,isg5320a";
+            reg = <0x28>;
+            interrupt-parent = <&gpa2>;
+            interrupts = <0 IRQ_TYPE_EDGE_FALLING>;
+            vdd-supply = <&grip_vdd>;
+        };
+    };
+...

-- 
2.53.0

