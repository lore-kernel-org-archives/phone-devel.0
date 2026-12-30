Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640124;
	b=MJaClZz4RmFMxsyL+NmWNFQLpNywnQivjuowQN7B8dNHlg0czdLfqvSIBv8wumlSSGS2
	 ZMLnV0ekvJey0GB5giV+1hH4CfsmAoV6/SPPrxVaoxwybvYChs0WoC/VpMXShBdktSRQH
	 xFSQGYVIA5FMOW1lN2nA6NjjDt+3m3kFq8gPOu8FzIRiRcuLDgwrRccNpz70hVqPJOhst
	 568E/m1SgpxNr3d6QSRjBRjF7hrNJ8gT1dSaJgXs+sDmrt2haf0YYUQBd+5kfwkV8hRkA
	 Xy3W7EJ1LOkv+pf0ywxmTE1uR86mmCcnvJI9UDxWeGQf0dZd4IYZTZgxt1/1fJ6c4xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qSKpIB2B7U6sJOlPmioEzkFSqk+H1rv9tuBK0Wqy7Gc=;
	b=fEw/upZRd0EHiP+pp4OB5/ksv0A7OjOfLJNjwnuP95q3oE9Cwony+Qc6aD+zJbYBfI19
	 FInyyYw2DUrUsbbjhtdzj9Et3c1kDsRL5LbyYFZvoHA7qIQUXf/Zbfh1F7FA01W7k8pV6
	 OYeotcdXXvnoUv8bvk1/Sr+jvLI4auwfxqeoh9PWQu0jfTGZcpzFWwpp0s2e5OQc0Rap9
	 1HiH8ux4J9Mf7oyXgMm85FmREbPDoKyb9SsOZq1XtUHQzzLbT/5ZChJn0IXDu1K+4fPQo
	 +VEoK85U1yT2OtwPtazsQJiVE8E56uXmYc+5UL5aXJOqG2DhhyQ3RpsTP0MdRWjB6SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTYjYz12;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D0A606A31F
	for <phone-devel@vger.kernel.org>; Wed, 30 Dec 2026 14:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D0A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTYjYz12
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38d03109f4cso3242647eec.0
        for <phone-devel@vger.kernel.org>; Wed, 30 Dec 2026 06:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640123; x=1799244923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qSKpIB2B7U6sJOlPmioEzkFSqk+H1rv9tuBK0Wqy7Gc=;
        b=OTYjYz129Q4DOvBfcwdkm4+xUU+ZYU2Qxk5MGLUrOltz65gxk5utxwbc5oPhKA/tER
         dL9pR46lU+una+w7KWGCE4Z0oMPTob6ohLfJAPUQXKdhR8dNI89qmq2XOX/O7c9QPrkD
         piJA1nzIURyJyLVRkWdxBLAn7QMqOFyJ5wIWRsxtVMAlQfKgIOuwjjUQxus/Ju2TxEeH
         M/1ciIDvVceru6OtXG6qE47BFmUFn3BSaOIHNuemjkpMQ3EqJDl/roX3t7Mndz1QvKWr
         EiPoDqMK4fZKgTjIQvl1eSfstHXg2viZBajQNZqPaxVibdExjbxPHxwioFT//vVL8PE+
         ePuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640123; x=1799244923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qSKpIB2B7U6sJOlPmioEzkFSqk+H1rv9tuBK0Wqy7Gc=;
        b=tiIGy/zV6pPB+sdhRx6pb+W3SHaQjOGa57fc5DbAcU+uBWzeXfOLK3mJrxIJ7l41Ft
         /ksfkOcWPPVU7Ad8UNggdZ+/ZxrigiBFRZQHTDSD/jRPan1NeWKc6GX6jUjDpxV7QEpy
         6b/yKCJRhP8GC3VR73o3/JBXKqYH5BjAG/cLqAgMu0Tr5H7icMpijPiB/s/ttDS+YuTK
         vm7/tKfL17fp7khTarxClJ8g6v/yfGFMs0416bW6IQJVHuLNWQGBc3dESJkRyEQLlz4O
         8cRsfHVZEeUJkcQzzrba8rnOxH1gwaO+CARop2nv7WTM71IyqaGtr00n//3wwiLLpidZ
         UnQA==
X-Forwarded-Encrypted: i=1; AL+hErGx9Hg/IL6XNEkk5H1jiUr/bg+NPqEs6bzE2n2ILtbUwnVjs6MrQ19lAWayoZT0TEhppBjTpJNHt3wWIQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEqffuhrZTiC+dFxZS37JacSbPJPJSlahXWsHGkfRTzbnsYqY5o
	DMpg0jH6AynxHfXTbo2NpD4ZyaCjfcC20HEBVJsGwVwxQMHiEDDvTcaiQIYb3362aNc=
X-Gm-Gg: AZFdTZfExu4RIoYc20QoTRo6EG4q7zoaKKy4xVVd1BsOC0a6ZOt/4DV+ssk4gIC1kQc
	PyGXwl8Z+cNEsxFXG7xm0amkmTCDJLIojAxJLv33023wQjXmTykxSspmu0BZI4ktjpQbrlgNs3n
	EpPpQnacp9/PCBdEZXKfjGpdDlq7gctJnF4WcjCpMpjE97lA+Pxaigp1gc5a2uSMKGd7b7lFO8c
	pP2pIWFjbCcZi9pzXN9PczUkG0Jsc1e4Noj+boHXMJ68yzSZWwp051M5P4nFkrtNWW9p8/c0jL8
	c1pR39i0bDN5ly9y4h+dH/VB1eXL874IW/3/bLTz+EZ3AbL7OPSFvwL3Scll8ty5GBt7BMm/t+g
	AZUhAjJGeYmzw79QtNBR7I3hYVmUMFEDeaAfMpe8uI8imJroS5bS7VuIXJTmNeZmN4I09Eqt8h5
	SXFOHsrsclolGAS3myRieNrbvPCu7QwSmkxyNtwlgYgI9xqEQZ9m0+zQObmtKZHyoaDT5BNsb78
	FRsfynVVTSbLBaBm1WdczvXLc4jLVddOX5Y2U5YP8Bu88xKH2kDZC9edmS+kR1GuHhXYeaEUD4J
	LOaHEHK1op1FvPQLM3ad8h3qxRs/2lJ5dwN4ZlYb9h8Zq6/H+qtQ9NVJI5M=
X-Received: by 2002:a05:7300:80d6:b0:386:8d2:929b with SMTP id 5a478bee46e88-38b1fc8a879mr36088363eec.23.1798640123163;
        Wed, 30 Dec 2026 06:15:23 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm87911856eec.15.2026.12.30.06.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:15:22 -0800 (PST)
From: Mathesh Velayudan <123v.mathesh@gmail.com>
To: mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dan.scally@ideasonboard.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: git@apitzsch.eu,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v3 4/5] dt-bindings: media: Add OmniVision OV13855 and OV13358 sensors
Date: Wed, 30 Dec 2026 19:44:02 +0530
Message-ID: <20261230141404.155589-5-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230141404.155589-1-123v.mathesh@gmail.com>
References: <20261230141404.155589-1-123v.mathesh@gmail.com>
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

Add devicetree bindings for the OmniVision OV13855 (color Bayer) and
OV13358 (monochrome) 13-megapixel CMOS image sensors.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
 .../bindings/media/i2c/ovti,ov13855.yaml      | 127 ++++++++++++++++++
 1 file changed, 127 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
new file mode 100644
index 000000000000..796eb3f2ae87
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
@@ -0,0 +1,127 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright (c) 2026, Mathesh Velayudan <123v.mathesh@gmail.com>
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/ovti,ov13855.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: OmniVision OV13855 and OV13358 CMOS Sensors
+
+maintainers:
+  - Mathesh Velayudan <123v.mathesh@gmail.com>
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+description: |
+  The OmniVision OV13855 (color Bayer) and OV13358 (monochrome) are
+  13-megapixel CMOS image sensors providing 10-bit MIPI CSI-2 output
+  (up to 4 data lanes) configured over the Serial Camera Control Bus
+  (SCCB / I2C) interface.
+
+properties:
+  compatible:
+    enum:
+      - ovti,ov13358
+      - ovti,ov13855
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    description:
+      System input clock (XVCLK / MCLK) provided by the SoC.
+    maxItems: 1
+
+  avdd-supply:
+    description:
+      Analog voltage supply, 2.8 volts.
+
+  dvdd-supply:
+    description:
+      Digital core voltage supply, 1.2 volts.
+
+  dovdd-supply:
+    description:
+      Digital I/O voltage supply, 1.8 volts.
+
+  reset-gpios:
+    description:
+      Phandle and specifier for the GPIO controlling sensor reset (XSHUTDN,
+      physically active low).
+    maxItems: 1
+
+  powerdown-gpios:
+    description:
+      Phandle and specifier for the GPIO controlling sensor power-down /
+      standby.
+    maxItems: 1
+
+  port:
+    $ref: /schemas/graph.yaml#/$defs/port-base
+    additionalProperties: false
+
+    properties:
+      endpoint:
+        $ref: /schemas/media/video-interfaces.yaml#
+        unevaluatedProperties: false
+
+        properties:
+          data-lanes:
+            minItems: 1
+            maxItems: 4
+            items:
+              minimum: 1
+              maximum: 4
+
+        required:
+          - data-lanes
+          - link-frequencies
+
+    required:
+      - endpoint
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - avdd-supply
+  - dvdd-supply
+  - dovdd-supply
+  - port
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-msm8953.h>
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        camera-sensor@10 {
+            compatible = "ovti,ov13855";
+            reg = <0x10>;
+
+            clocks = <&gcc GCC_CAMSS_MCLK2_CLK>;
+            assigned-clocks = <&gcc GCC_CAMSS_MCLK2_CLK>;
+            assigned-clock-rates = <24000000>;
+
+            reset-gpios = <&tlmm 129 GPIO_ACTIVE_LOW>;
+
+            avdd-supply = <&avdd_cam_rear>;
+            dvdd-supply = <&pm8953_l2>;
+            dovdd-supply = <&pm8953_l6>;
+
+            port {
+                endpoint {
+                    data-lanes = <1 2 3 4>;
+                    remote-endpoint = <&csiphy1_ep>;
+                    link-frequencies = /bits/ 64 <550000000>;
+                };
+            };
+        };
+    };
+...
-- 
2.56.1

